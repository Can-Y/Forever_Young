/* Board-only Linux menu/load/local-return integration. Non-battery cartridge profiles only;
 * the UI event below is injected in software and does not test the physical
 * OK key. This program never writes the SD or reconfigures PL. */
#define GB_LIVE_DISPLAY_NO_MAIN
#include "gb_live_display_diag.c"
#include "console_runtime.h"
#include "input13_candidate.h"
#include "menu.h"
#include "menu_sd.h"
#include "video_pixels.h"
#include <linux/fb.h>
#include <strings.h>
#include <sys/ioctl.h>

struct screen {unsigned char *fb;uint32_t stride;};
struct app {struct board board;struct live_env live_env;gb_live_coordinator_exp live;};
static int present(void *ctx,const uint32_t *pixels,uint32_t w,uint32_t h,uint32_t stride){
 struct screen *s=ctx;int r=video_pack_rgb24(s->fb,s->stride,pixels,stride,w,h);barrier();return r;
}
static int ready(void *p,unsigned core){(void)p;return core==2;}
static int switch_core(void *p,unsigned old,unsigned next){(void)p;(void)old;(void)next;return -1;}
#ifdef AX7020_CORE_PACKAGES
#include "core_packages.h"
#endif
static int load(void *p,unsigned core,const char *name){
 struct app *a=p;struct board *b=&a->board;struct live_env *l=&a->live_env;
 struct gb_stage_mbc1_ops ops={b,begin,copy_rom,word,finish,start};gb_smoke_frame_poll first={0};uint32_t t;int rc;
 const char *directory="/mnt/sd/games/GB";
 if(!name)return -1;
#ifdef AX7020_GBC_IMAGE
 if(core==7)directory="/mnt/sd/games/GBC";
 else
#endif
 if(core!=2)return -1;
#ifdef AX7020_CORE_PACKAGES
 directory=package_rom_dir(core,directory);
#endif
 rc=gb_frontend_load(directory,name,(uint8_t *)b->stage,0x200000,&ops,NULL,NULL);
 if(rc)return rc;
 t=us();do {rc=gb_smoke_frame_step(&first,&b->io,CAP,S2MM);
  if(rc!=GB_CAPTURE_PENDING&&rc!=GB_CAPTURE_OK)return -2;
 }while(rc!=GB_CAPTURE_OK&&(uint32_t)(us()-t)<5000000u);
 if(rc!=GB_CAPTURE_OK||stop_display(l)||display_start(l,(unsigned)menu_scale_enabled()))return -2;
 memset(&a->live,0,sizeof(a->live));a->live.front=FRAME;a->live.back=FRAME1;
 a->live.begin=FRAME;a->live.end=FRAME1+0x11000u;a->live.initial=1;a->live.ctx=l;a->live.swap=swap_frame;
 return 0;
}
static int save(void *p,unsigned core){struct app *a=p;struct return_env e={&a->board,&a->live_env};
 return core==2 && local_no_save(&e)==1 ? 0 : -1;}
static int stop(void *p,unsigned core){
 struct app *a=p;struct return_env e={&a->board,&a->live_env};gb_local_return state;
 gb_local_ops o={&e,local_no_save,local_stop_display,local_fence,local_exit,local_release,local_stop_core,local_restore,local_quarantine};
 uint32_t t=us();int rc;if(core!=2)return -2;gb_local_return_init(&state,100);
 do {rc=gb_local_return_step(&state,&o);if(rc<0||(uint32_t)(us()-t)>10000000u)return -2;}while(!rc);
 return 0;
}
#ifndef GB_CANDIDATE_ENTRY
#define GB_CANDIDATE_ENTRY main
#endif
int GB_CANDIDATE_ENTRY(void){
 const struct console_frontend_ops fops={ready,switch_core,load,save,stop};
 struct app a={0};struct board *b=&a.board;struct live_env *l=&a.live_env;struct screen screen;
 struct console_frontend f;struct console_runtime ui;struct fb_var_screeninfo v;struct fb_fix_screeninfo info;
 uint32_t *pixels,t,levels=0,frame_count=0,previous;int fd,fb,lock,rc;struct input13 input;
 if(reserved_ddr_check("/proc/device-tree/reserved-memory"))return 1;
 lock=open("/run/fc-pl-owner.lock",O_CREAT|O_RDWR|O_CLOEXEC,0600);if(lock<0||flock(lock,LOCK_EX|LOCK_NB))return 1;
 fd=open("/dev/mem",O_RDWR|O_SYNC|O_CLOEXEC);if(fd<0)return 1;
 b->gb=map(fd,GB,0x10000);b->cap=map(fd,CAP,0x10000);b->dma=map(fd,S2MM,0x10000);
 b->rom=map(fd,ROM,0x200000);b->stage=map(fd,STAGE,0x200000);b->frame=map(fd,FRAME,0x11000);
 l->mm2s=map(fd,0x43000000u,0x10000);l->scale=map(fd,0x43c50000u,0x10000);l->mb=map(fd,0x43c40000u,0x10000);
 if(b->gb==MAP_FAILED||b->cap==MAP_FAILED||b->dma==MAP_FAILED||b->rom==MAP_FAILED||b->stage==MAP_FAILED||b->frame==MAP_FAILED||l->mm2s==MAP_FAILED||l->scale==MAP_FAILED||l->mb==MAP_FAILED)return 1;
 if(!healthy(b)||read32(b,GB+0x30)&15u||read32(b,CAP+4)!=0||read32(b,CAP+8)!=1||
    (read32(b,S2MM+0x34)&0xff1u)!=1u||lr(l,0x5c)!=0x38000000u||lr(l,0x60)!=0x38000000u)return 1;
 b->io.ctx=b;b->io.read32=read32;b->io.write32=write32;dfx_cmd_init(&b->mailbox,b,mr,mw);
 dfx_cmd_init(&l->d,l,lmr,lmw);if(gb_mm2s_mailbox_init(&l->mailbox,&l->d,FRAME,FRAME1))return 1;l->pending=-1;
 fb=open("/dev/fb0",O_RDWR|O_CLOEXEC);if(fb<0||ioctl(fb,FBIOGET_VSCREENINFO,&v)||ioctl(fb,FBIOGET_FSCREENINFO,&info))return 1;
 if(v.xres!=1920||v.yres!=1080||v.bits_per_pixel!=24||v.red.offset!=16||v.green.offset!=8||v.blue.offset!=0||
    v.xoffset||v.yoffset||info.line_length<5760||info.smem_len<(uint64_t)info.line_length*1080)return 1;
 screen.fb=mmap(NULL,info.smem_len,PROT_READ|PROT_WRITE,MAP_SHARED,fb,0);screen.stride=info.line_length;
 pixels=calloc(1920u*1080u,sizeof(*pixels));if(screen.fb==MAP_FAILED||!pixels)return 1;
 if(input13_open(&input)||input13_bind_core(&input,2u)||input13_read(&input,&levels))return 1;
 menu_reset();if(console_frontend_init(&f,&fops,&a,2)||console_runtime_init(&ui,&f,pixels,1920,1080,1920,present,&screen,levels)||console_runtime_step(&ui,levels,0))return 1;
 puts("GB_USB_MENU_EXPERIMENT_READY");fflush(stdout);
 t=us();
 for(;;){
  if(input13_read(&input,&levels)){puts("GB_USB_INPUT_FAILED");return 2;}
  previous=f.state;
  rc=console_runtime_step(&ui,levels,(uint64_t)us()/1000u);
  if(rc<0){printf("GB_USB_UI_QUARANTINED %d\n",rc);return 2;}
  if(f.state==CONSOLE_GAME&&previous!=CONSOLE_GAME)t=us();
  if(f.state==CONSOLE_GAME){
   rc=gb_live_coordinator_step_exp(&a.live,&b->io,CAP,S2MM);
   if(rc==GB_CAPTURE_OK){frame_count++;t=us();}
   else if(rc!=GB_CAPTURE_PENDING||(uint32_t)(us()-t)>5000000u){puts("GB_USB_FRAME_QUARANTINED");return 2;}
  }else t=us();
 }
}

