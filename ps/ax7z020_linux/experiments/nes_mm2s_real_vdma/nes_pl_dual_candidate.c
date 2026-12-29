#define _POSIX_C_SOURCE 200809L
#define _FILE_OFFSET_BITS 64
#include "console_frontend.h"
#include "console_loop.h"
#include "console_runtime.h"
#include "core_picker.h"
#include "input13_candidate.h"
#include "menu.h"
#include "menu_sd.h"
#include "reserved_ddr.h"
#include "video_pixels.h"
#include "cart_gpio.h"
#include "nes_frontend_load.h"
#include "nes_hw_backend.h"
#include "nes_save_prepare.h"
#include "nes_cart_linux.h"
#include "nes_video_start.h"
#include "video_capture_once.h"
#include "video_game.h"
#include "nes_frame_pipeline.h"
#include "nes_pl_mm2s.h"
#include "gb_mm2s_mailbox.h"
#include "dfx_cmd_driver.h"
#include <fcntl.h>
#include <linux/fb.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/file.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

/* Isolated candidate: no battery games or core switching, never write SD. */
struct ctx {struct input13 input;unsigned char *fb;uint32_t line;unsigned frames;
 volatile uint32_t *cart,*dma,*hp0,*hp1,*mm2s,*mb;volatile unsigned char *ddr,*capture;
 cart_gpio gpio;struct nes_hw_backend backend;struct nes_rom_commit_ops commit;
 struct nes_frontend_loader loader;struct nes_video_start startup;video_capture_io video;
 struct nes_cart_linux save_cart;struct nes_linux_save save_state;struct nes_save_directory save_dir;
 uint64_t capture_deadline,pl_deadline;int starting,capturing,allow_save,battery,pl_requested,pl_active;
 struct nes_frame_pipeline pl;struct nes_pl_mm2s pl_dma;struct dfx_cmd_device pl_command;gb_mm2s_mailbox pl_mailbox;};
static volatile sig_atomic_t quit;
static void on_signal(int sig){(void)sig;quit=1;}
static uint64_t now_ms(void){struct timespec t;if(clock_gettime(CLOCK_MONOTONIC,&t))return 0;return (uint64_t)t.tv_sec*1000+(uint64_t)t.tv_nsec/1000000;}
static void nap(void){struct timespec t={0,1000000};nanosleep(&t,0);}
static uint32_t pl_read(void *p,unsigned o){struct ctx *c=p;__sync_synchronize();return c->mm2s[o/4];}
static int pl_write(void *p,unsigned o,uint32_t v){struct ctx *c=p;c->mm2s[o/4]=v;__sync_synchronize();return 0;}
static int pl_mail_read(void *p,unsigned o,unsigned *v){struct ctx *c=p;
 if(!v||o>0xfc||(o&3u)||(c->mb[0x38/4]&3u)!=2u)return -1;
 __sync_synchronize();*v=c->mb[o/4];__sync_synchronize();return (c->mb[0x38/4]&3u)==2u?0:-1;}
static int pl_mail_write(void *p,unsigned o,unsigned v){struct ctx *c=p;
 if(o>0xfc||(o&3u)||(c->mb[0x38/4]&3u)!=2u)return -1;
 c->mb[o/4]=v;__sync_synchronize();return (c->mb[0x38/4]&3u)==2u?0:-1;}
static int pl_fence(void *p,unsigned op,uint32_t frame){struct ctx *c=p;int r;
 if(op==NES_FENCE_ENTER)r=gb_mm2s_mailbox_enter(&c->pl_mailbox);
 else if(op==NES_FENCE_PREPARE)r=gb_mm2s_mailbox_prepare(&c->pl_mailbox,frame);
 else if(op==NES_FENCE_RETIRE)r=gb_mm2s_mailbox_retire(&c->pl_mailbox,frame);
 else if(op==NES_FENCE_EXIT)r=gb_mm2s_mailbox_exit(&c->pl_mailbox);else return -1;
 return r<0?-1:(r==0?1:0);}
static int pl_scaler(void *p,int enabled){struct ctx *c=p;cart_gpio_set_scaler(&c->gpio,(unsigned)enabled);nap();return 0;}
static int pl_restore(void *p){struct ctx *c=p;uint64_t end;
 if(system("/tmp/linux_display_init")!=0||(pl_read(c,4)&0xff1u))return -1;
 if(pl_write(c,4,0x1000u))return -1;
 end=now_ms()+2000;
 while(now_ms()<end)if(pl_read(c,4)&0x1000u)return 0;
 return -1;}
static int pl_capture_arm(void *p,uint32_t target){struct ctx *c=p;
 if(video_capture_once_start(&c->video,target))return -1;
 c->capturing=1;c->capture_deadline=now_ms()+2500;cart_gpio_set_display(&c->gpio,0,1);return 0;}
static int pl_capture_poll(void *p){struct ctx *c=p;int r=video_capture_once_poll(&c->video);
 if(r<0||(!r&&now_ms()>=c->capture_deadline))return -1;
 return r;}
static int pl_capture_release(void *p){struct ctx *c=p;c->capturing=0;cart_gpio_set_display(&c->gpio,0,0);return 0;}
static int pl_display_start(void *p,uint32_t a){return nes_pl_mm2s_start(&((struct ctx *)p)->pl_dma,a);}
static int pl_display_swap(void *p,uint32_t a,uint32_t b){return nes_pl_mm2s_swap(&((struct ctx *)p)->pl_dma,a,b);}
static int pl_display_stop(void *p,uint32_t a,uint32_t b){return nes_pl_mm2s_stop(&((struct ctx *)p)->pl_dma,a,b);}
static int pl_begin(struct ctx *c){struct nes_pl_mm2s_ops o={c,pl_read,pl_write,pl_fence,pl_scaler,pl_restore};
 struct nes_frame_ops f={c,pl_display_start,pl_capture_arm,pl_capture_poll,pl_capture_release,pl_display_swap,pl_display_stop};
 dfx_cmd_init(&c->pl_command,c,pl_mail_read,pl_mail_write);
 if(gb_mm2s_mailbox_init(&c->pl_mailbox,&c->pl_command,0x0e800000u,0x0e840000u)||
    nes_pl_mm2s_init(&c->pl_dma,&o,0x0e800000u,0x0e840000u)||
    nes_frame_pipeline_init(&c->pl,&f,0x0e800000u,0x0e840000u))return -1;
 c->pl_active=1;c->pl_deadline=now_ms()+3000;return 0;}
static int ready(void *p,unsigned c){(void)p;return c==1;}
static int sw(void *p,unsigned a,unsigned b){(void)p;(void)a;(void)b;return -1;}
static uint32_t cart_rd(void *p){return ((struct ctx*)p)->cart[2];}
static void cart_wr(void *p,uint32_t v){((struct ctx*)p)->cart[0]=v;__sync_synchronize();}
static int owner(void *p){return p?0:-1;}
static int cart_read32(void *p,unsigned off,unsigned *v){struct ctx *c=p;if(!v||off>12||(off&3))return -1;*v=c->cart[off/4];return 0;}
static int cart_write32(void *p,unsigned off,unsigned v){struct ctx *c=p;if(off)return -1;c->cart[0]=v;__sync_synchronize();return 0;}
static unsigned dma_rd(void *p,unsigned off){return ((struct ctx*)p)->dma[off/4];}
static void dma_wr(void *p,unsigned off,unsigned v){((struct ctx*)p)->dma[off/4]=v;__sync_synchronize();}
static int permitted(void *p){struct ctx *c=p;return (cart_rd(c)&0xc00u)==0x400u&&(dma_rd(c,0x34)&0xff1u)==1u?0:-1;}
static int start_release(void *p){struct ctx *c=p;cart_gpio_release_reset(&c->gpio);return 0;}
static int start_held(void *p){return !!(cart_rd(p)&0x400u);}
static int start_arm(void *p){struct ctx *c=p;if(video_capture_once_start(&c->video,0x0e800000u))return -1;c->capturing=1;c->capture_deadline=now_ms()+2500;return 0;}
static int start_enable(void *p){struct ctx *c=p;cart_gpio_set_display(&c->gpio,0,1);return 0;}
static int start_game(void *p){struct ctx *c=p;struct nes_video_start_ops o={c,start_release,start_held,start_arm,start_enable};c->starting=1;return nes_video_start_begin(&c->startup,&o,now_ms());}
static int load(void *p,unsigned core,const char *name){struct ctx *c=p;struct nes_rom_image meta={0};struct nes_save_ops ops;uint32_t ignored_levels;int rc;
 if(core!=1||nes_rom_stage(c->loader.rom_directory,name,&meta))return -1;
 c->pl_requested=!!menu_scale_enabled();if(input13_full(&c->input,(unsigned)c->pl_requested)||input13_read(&c->input,&ignored_levels)){nes_rom_release(&meta);return -1;}c->battery=!!(meta.flags&2u);
 if(c->battery&&!c->allow_save){nes_rom_release(&meta);puts("BATTERY_SAVE_NOT_ENABLED");return -1;}
 if(nes_cart_linux_attach_mode(&c->save_cart,c,owner,cart_read32,cart_write32,meta.chr_ram,meta.flags&1u,1000000,NES_CART_GPIO_FIXED_OUTPUT_VERIFIED)){nes_rom_release(&meta);return -1;}
 nes_cart_linux_save_ops(&c->save_cart,&ops);
 if(nes_linux_save_init(&c->save_state,&ops,c->save_dir.directory,name,c->battery)){nes_rom_release(&meta);return -1;}
 nes_rom_release(&meta);rc=nes_frontend_load(&c->loader,core,name);if(!rc){
#ifdef NES_BEFORE_CLEAR
 NES_BEFORE_CLEAR();
#endif
 memset(c->fb,0,c->line*1080u);
 }printf("NES_LOAD rc=%d name=%s\n",rc,name);return rc;}
static int save(void *p,unsigned core){struct ctx *c=p;int r;(void)core;
 if(c->starting)return -1;
 if(c->pl_active){uint64_t end=now_ms()+5000;nes_frame_pipeline_stop(&c->pl);
  do {r=nes_frame_pipeline_step(&c->pl);if(r<0)return -2;if(nes_frame_pipeline_stopped(&c->pl))break;nap();}while(now_ms()<end);
  if(!nes_frame_pipeline_stopped(&c->pl))return -2;
  c->pl_active=0;}
 if(c->capturing){uint64_t end=now_ms()+2500;do{r=video_capture_once_poll(&c->video);if(r)break;nap();}while(now_ms()<end);if(r!=1)return -2;c->capturing=0;cart_gpio_set_display(&c->gpio,1,0);}
 if(c->battery){c->save_cart.control=c->cart[0];r=nes_linux_save_commit(&c->save_state);c->gpio.control=c->cart[0];if(r){printf("NES_SAVE_FAIL %d\n",r);return r;}}
 return 0;}
static int hp_empty(volatile uint32_t *h){return !h[0x0c/4]&&!(h[0x10/4]&31u)&&!h[0x20/4]&&!(h[0x24/4]&31u);}
static int stop(void *p,unsigned core){struct ctx *c=p;uint64_t end;(void)core;
 if(cart_gpio_pause(&c->gpio,1000000))return -2;
 end=now_ms()+1000;while(now_ms()<end){uint32_t s=cart_rd(c);if(!(s&0x13000000u)&&hp_empty(c->hp0)&&hp_empty(c->hp1))break;nap();}
 if(now_ms()>=end)return -2;
 if(cart_gpio_hold_reset(&c->gpio,1000000))return -2;
 cart_gpio_resume(&c->gpio);
 cart_gpio_set_display(&c->gpio,1,0);return 0;}
static int present(void *p,const uint32_t *buf,uint32_t w,uint32_t h,uint32_t stride){
 struct ctx *c=p;if(video_pack_rgb24(c->fb,c->line,buf,stride,w,h))return -1;__sync_synchronize();c->frames++;return 0;
}
static int read_levels(void *p,uint32_t *v){return input13_read(&((struct ctx *)p)->input,v);}
static uint64_t time_now(void *p){(void)p;return now_ms();}
static int tick(void *p){struct ctx *c=p;int r;
 if(c->starting){r=nes_video_start_step(&c->startup,now_ms());if(r<0)return -1;if(!r)return 0;c->starting=0;}
 if(c->pl_active){r=nes_frame_pipeline_step(&c->pl);if(r<0||now_ms()>=c->pl_deadline)return -1;
  if(r==1){c->frames++;c->pl_deadline=now_ms()+3000;}return 0;}
 if(c->capturing){r=video_capture_once_poll(&c->video);if(r<0||(!r&&now_ms()>=c->capture_deadline))return -1;if(!r)return 0;
  c->capturing=0;cart_gpio_set_display(&c->gpio,0,0);
  if(c->input.active_bits){if(pl_begin(c))return -1;return 0;}
  if(video_game_blit(c->fb,c->line,1920,1080,(const uint8_t*)c->capture,768,256,240,4))return -1;
  __sync_synchronize();c->frames++;}
 if(video_capture_once_start(&c->video,0x0e800000u))return -1;
 c->capturing=1;c->capture_deadline=now_ms()+2500;cart_gpio_set_display(&c->gpio,0,1);return 0;}
static int shutdown_requested(void *p){(void)p;return !!quit;}
int main(int argc,char **argv){
 struct ctx c={0};struct console_frontend f;struct console_runtime r;struct fb_var_screeninfo v;struct fb_fix_screeninfo fix;
 const struct console_frontend_ops fops={ready,sw,load,save,stop};
 const struct console_loop_ops ops={&c,read_levels,time_now,tick,shutdown_requested};
 /* Poll the finite capture and input state at 1 ms; the former 20 ms sleep
  * limited capture to at most 25 frames/s even before software blitting. */
 uint64_t fps_start=0;unsigned fps_frames=0;
 struct timespec delay={0,1000000};uint32_t *pixels=NULL,levels,old_state=~0u,old_selected=~0u,old_core=~0u;int fd=-1,memfd=-1,rc=1,auto_test=0;
 int pl_lock;
 setvbuf(stdout,NULL,_IOLBF,0);
 pl_lock=open("/run/fc-pl-owner.lock",O_CREAT|O_RDWR|O_CLOEXEC,0600);
 if(pl_lock<0||flock(pl_lock,LOCK_EX|LOCK_NB)){puts("PL_OWNER_BUSY");return 1;}
 if((argc!=2&&argc!=3)||strcmp(argv[1],"--verified-nes-experiment")||(argc==3&&strcmp(argv[2],"--auto-mario")&&strcmp(argv[2],"--auto-save-test"))){puts("EXPERIMENT_IDENTITY_REQUIRED");return 1;}
 c.allow_save=(argc==3&&!strcmp(argv[2],"--auto-save-test"));c.save_dir.directory=c.allow_save?"/tmp/nes-save-test":"/mnt/sd";
 if(reserved_ddr_check("/proc/device-tree/reserved-memory")){puts("RESERVED_DDR_FAIL");return 1;}
 memfd=open("/dev/mem",O_RDWR|O_SYNC|O_CLOEXEC);if(memfd<0)return 1;
 c.cart=mmap(0,65536,PROT_READ|PROT_WRITE,MAP_SHARED,memfd,0x41210000u);
 c.dma=mmap(0,65536,PROT_READ|PROT_WRITE,MAP_SHARED,memfd,0x43010000u);
 c.mm2s=mmap(0,65536,PROT_READ|PROT_WRITE,MAP_SHARED,memfd,0x43000000u);
 c.mb=mmap(0,65536,PROT_READ|PROT_WRITE,MAP_SHARED,memfd,0x43c40000u);
 c.hp0=mmap(0,4096,PROT_READ|PROT_WRITE,MAP_SHARED,memfd,0xf8008000u);
 c.hp1=mmap(0,4096,PROT_READ|PROT_WRITE,MAP_SHARED,memfd,0xf8009000u);
 c.ddr=mmap(0,0x140000,PROT_READ|PROT_WRITE,MAP_SHARED,memfd,0x08000000u);
 c.capture=mmap(0,0x40000,PROT_READ|PROT_WRITE,MAP_SHARED,memfd,0x0e800000u);
 if(c.mm2s==MAP_FAILED||c.mb==MAP_FAILED||c.cart==MAP_FAILED||c.dma==MAP_FAILED||c.hp0==MAP_FAILED||c.hp1==MAP_FAILED||c.ddr==MAP_FAILED||c.capture==MAP_FAILED){puts("EXPERIMENT_MAP_FAIL");return 1;}
 c.gpio=(cart_gpio){&c,cart_rd,cart_wr,c.cart[0]};c.video=(video_capture_io){&c,dma_rd,dma_wr};
 if(nes_hw_backend_init(&c.backend,&c.gpio,c.ddr,0x140000,permitted,&c,start_game,&c))return 1;
 nes_hw_backend_ops(&c.backend,&c.commit);c.loader=(struct nes_frontend_loader){"/mnt/sd",&c.commit,nes_save_prepare,&c.save_dir};
 fd=open("/dev/fb0",O_RDWR|O_CLOEXEC);if(fd<0){perror("fb0");return 1;}
 if(ioctl(fd,FBIOGET_VSCREENINFO,&v)||ioctl(fd,FBIOGET_FSCREENINFO,&fix))goto done;
 if(v.xres!=1920||v.yres!=1080||v.bits_per_pixel!=24||v.red.offset!=16||v.green.offset!=8||v.blue.offset!=0||v.xoffset||v.yoffset||fix.line_length<5760||fix.smem_len<(uint64_t)fix.line_length*1080){puts("FB_LAYOUT_FAIL");goto done;}
 c.fb=mmap(NULL,fix.smem_len,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);if(c.fb==MAP_FAILED){c.fb=NULL;perror("fb mmap");goto done;}c.line=fix.line_length;
 pixels=calloc(1920u*1080u,sizeof(*pixels));if(!pixels)goto done;
 if(input13_open(&c.input)){perror("input");goto done;}
 if(!c.input.physical_open||input13_bind_core(&c.input,1u)){perror("usb output");goto close_input;}
 if(input13_read(&c.input,&levels)){perror("initial input");goto close_input;}
 menu_reset();if(console_frontend_init(&f,&fops,&c,1)||console_runtime_init(&r,&f,pixels,1920,1080,1920,present,&c,levels))goto close_input;
 signal(SIGTERM,on_signal);signal(SIGINT,on_signal);puts("USB_VISIBLE_MENU_READY");
 if(argc==3&&!c.allow_save){unsigned i;const char *name;
  if(console_frontend_select(&f,1))goto close_input;
  for(i=0;i<menu_count();i++){name=menu_index_name(i);if(name&&!strcmp(name,"Super Mario Bros World_3D6C.nes"))break;}
  if(i==menu_count()){puts("AUTO_MARIO_NOT_INDEXED");goto close_input;}
  while(menu_selected()<i){menu_input(MENU_RIGHT);menu_input(0);}
  if(console_frontend_load(&f)){puts("AUTO_MARIO_LOAD_FAIL");goto close_input;}
  puts("AUTO_MARIO_STARTED");auto_test=1;
 }
 if(c.allow_save){if(console_frontend_select(&f,1)||load(&c,1,"SAVETEST.NES"))goto close_input;f.state=CONSOLE_GAME;puts("AUTO_SAVE_STARTED");auto_test=1;}
 while(!quit){
  int step=console_loop_step(&r,&ops);unsigned core=core_picker_selected(&r.input.picker);uint32_t selected=menu_selected();
  if(f.state!=old_state||core!=old_core||selected!=old_selected){const char *name=f.state==CONSOLE_GAME_LIST?menu_index_name(selected):NULL;
   printf("MENU state=%u core=%u selected=%u count=%u name=%s frames=%u rc=%d\n",f.state,core+1,selected,menu_count(),name?name:"-",c.frames,step);
   old_state=f.state;old_core=core;old_selected=selected;}
  if(f.state!=CONSOLE_GAME){fps_start=0;}
  else if(!fps_start){fps_start=now_ms();fps_frames=c.frames;}
  else if(now_ms()-fps_start>=5000){uint64_t elapsed=now_ms()-fps_start;
   printf("NES_FPS frames=%u elapsed_ms=%llu\n",c.frames-fps_frames,(unsigned long long)elapsed);
   fps_start=now_ms();fps_frames=c.frames;}
  if(step<0){printf("MENU_ERROR %d\n",step);goto close_input;}if(step==2)break;
  if(auto_test&&c.frames>=30&&f.state==CONSOLE_GAME){int result=console_frontend_return(&f);printf("AUTO_RETURN rc=%d frames=%u battery=%d\n",result,c.frames,c.battery);if(result)goto close_input;auto_test=0;}
  nanosleep(&delay,NULL);
 }
 puts("USB_VISIBLE_MENU_STOPPED");rc=0;
close_input:input13_close(&c.input);
done:free(pixels);if(c.fb)munmap(c.fb,fix.smem_len);if(fd>=0)close(fd);if(memfd>=0)close(memfd);return rc;
}


