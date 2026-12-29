/* Linux GB live-display experiment, restricted to the no-RAM MBC1TST ROM.
 * Reuses the previously tested capture/mailbox state machines. Unknown AXI
 * state is quarantined; no resets or SD writes are performed here. */
#define main gb_continuous_unused_main
#include "gb_continuous_smoke.c"
#undef main
#include "gb_live_coordinator_exp.h"
#include "gb_mm2s_mailbox.h"
#include "gb_frontend_loader.h"
#include "gb_local_return.h"

#define FRAME1 0x0e840000u
struct live_env {volatile uint8_t *mm2s,*scale,*mb;struct dfx_cmd_device d;gb_mm2s_mailbox mailbox;int pending;};
static int lmr(void *ctx,unsigned o,unsigned *v){struct live_env *l=ctx;
 if(!v||o>0xfc||(o&3u)||(*(volatile uint32_t *)(l->mb+0x38)&3u)!=2u)return -1;
 barrier();*v=*(volatile uint32_t *)(l->mb+o);barrier();
 return (*(volatile uint32_t *)(l->mb+0x38)&3u)==2u?0:-1;
}
static int lmw(void *ctx,unsigned o,unsigned v){struct live_env *l=ctx;
 if(o>0xfc||(o&3u)||(*(volatile uint32_t *)(l->mb+0x38)&3u)!=2u)return -1;
 *(volatile uint32_t *)(l->mb+o)=v;barrier();
 return (*(volatile uint32_t *)(l->mb+0x38)&3u)==2u?0:-1;
}
static uint32_t lr(struct live_env *l,unsigned o){barrier();return *(volatile uint32_t *)(l->mm2s+o);}
static void lw(struct live_env *l,unsigned o,uint32_t v){*(volatile uint32_t *)(l->mm2s+o)=v;barrier();}
static int mailbox_op(struct live_env *l,int which,uint32_t frame){uint32_t start=us();int r;
 do {
  if(which==0)r=gb_mm2s_mailbox_enter(&l->mailbox);
  else if(which==1)r=gb_mm2s_mailbox_exit(&l->mailbox);
  else if(which==2)r=gb_mm2s_mailbox_prepare(&l->mailbox,frame);
  else r=gb_mm2s_mailbox_retire(&l->mailbox,frame);
  if(r<0 || (uint32_t)(us()-start)>2000000u)return -1;
 }while(!r);return 0;
}
static int stop_display(struct live_env *l){uint32_t start=us(),s;
 lw(l,0,lr(l,0)&~1u);
 do {s=lr(l,4);if(s&0xff0u)return -1;if(s&1u)return 0;}while((uint32_t)(us()-start)<2000000u);
 return -1;
}
static int swap_frame(void *ctx,uint32_t target,uint32_t old){struct live_env *l=ctx;unsigned idx;int r;
 if(target!=FRAME && target!=FRAME1)return -1;
 idx=target==FRAME1;
 if(l->pending<0){
  r=gb_mm2s_mailbox_prepare(&l->mailbox,target);if(r<0)return -1;if(!r)return 1;
  lw(l,0x28,(lr(l,0x28)&~31u)|idx);l->pending=(int)idx;
 } else if(l->pending!=(int)idx)return -1;
 if(((lr(l,0x28)>>16)&31u)!=idx)return 1;
 r=gb_mm2s_mailbox_retire(&l->mailbox,old);if(r<0)return -1;if(!r)return 1;
 l->pending=-1;return 0;
}
static int display_start(struct live_env *l,unsigned full){uint32_t start=us(),s;
 if(mailbox_op(l,0,0))return -1;
 *(volatile uint32_t *)(l->scale+4)=0;
 *(volatile uint32_t *)(l->scale)=0x40000000u|(full?0x20000000u:0);barrier();
 lw(l,0x5c,FRAME);lw(l,0x60,FRAME1);lw(l,0x64,FRAME);
 lw(l,0x28,lr(l,0x28)&~31u);
 lw(l,0,(lr(l,0)&~6u)|1u);
 lw(l,0x58,480u);lw(l,0x54,480u);lw(l,0x50,144u);
 do {s=lr(l,4);if(s&0xff0u)return -1;if(!(s&1u))return 0;}while((uint32_t)(us()-start)<2000000u);
 return -1;
}
/* Reuse the same no-save local-return state machine as the bare-metal GB
 * frontend. These callbacks run only while the caller holds the PL lease. */
struct return_env {struct board *board;struct live_env *live;};
#include "../../../ax7z020_gameboy/ps/mbc1_exp/gb_cart_profile.h"
static int local_no_save(void *p){
 struct return_env *e=p;
 return gb_cart_family(e->board->stage[0x147],e->board->stage[0x149])>=0;
}
static int local_stop_display(void *p){struct return_env *e=p;return stop_display(e->live)?-1:1;}
static int local_fence(void *p,unsigned word){struct return_env *e=p;int which;uint32_t frame;
 if(word==1){which=2;frame=FRAME;}else if(word==3){which=3;frame=FRAME;}
 else if(word==7){which=3;frame=FRAME1;}else return -1;
 return mailbox_op(e->live,which,frame)?-1:1;}
static int local_exit(void *p){struct return_env *e=p;return mailbox_op(e->live,1,0)?-1:1;}
static int local_release(void *p){struct return_env *e=p;return release_frame(e->board)?-1:1;}
static int local_stop_core(void *p){struct return_env *e=p;return stop_core(e->board)?-1:1;}
static int local_restore(void *p){struct return_env *e=p;struct live_env *l=e->live;uint32_t start;
 *(volatile uint32_t *)(l->scale)=0;barrier();
 if(system("/tmp/linux_display_init")!=0 || (lr(l,4)&0xff1u)!=0)return -1;
 lw(l,4,0x1000u);start=us();
 do {if(lr(l,4)&0x1000u)return 1;}while((uint32_t)(us()-start)<2000000u);
 return -1;
}
static void local_quarantine(void *p){(void)p;puts("GB_LOCAL_RETURN_QUARANTINED");}
#ifndef GB_LIVE_DISPLAY_NO_MAIN
int main(int argc,char **argv){
 struct board b={0};struct live_env l={0};struct gb_stage_mbc1_ops ops;gb_smoke_frame_poll first={0};gb_live_coordinator_exp live={0};
 volatile uint8_t *frame1;uint32_t start_us,last_hash=0;unsigned frames=0,changed=0,bad_pixels=0,missing=0;int fd,lock,rc,full;
 if(argc!=2||((full=atoi(argv[1]))!=0&&full!=1))return 1;
 if(reserved_ddr_check("/proc/device-tree/reserved-memory"))return 1;
 lock=open("/run/fc-pl-owner.lock",O_CREAT|O_RDWR|O_CLOEXEC,0600);if(lock<0||flock(lock,LOCK_EX|LOCK_NB))return 1;
 fd=open("/dev/mem",O_RDWR|O_SYNC|O_CLOEXEC);if(fd<0)return 1;
 b.gb=map(fd,GB,0x10000);b.cap=map(fd,CAP,0x10000);b.dma=map(fd,S2MM,0x10000);
 b.rom=map(fd,ROM,0x200000);b.stage=map(fd,STAGE,0x200000);b.frame=map(fd,FRAME,0x11000);frame1=map(fd,FRAME1,0x11000);
 l.mm2s=map(fd,0x43000000u,0x10000);l.scale=map(fd,0x43c50000u,0x10000);l.mb=map(fd,0x43c40000u,0x10000);
 if(b.gb==MAP_FAILED||b.cap==MAP_FAILED||b.dma==MAP_FAILED||b.rom==MAP_FAILED||b.stage==MAP_FAILED||b.frame==MAP_FAILED||frame1==MAP_FAILED||l.mm2s==MAP_FAILED||l.scale==MAP_FAILED||l.mb==MAP_FAILED)return 1;
 if(!healthy(&b)||read32(&b,GB+0x30)&15u||read32(&b,CAP+4)!=0||read32(&b,CAP+8)!=1||(read32(&b,S2MM+0x34)&0xff1u)!=1u||
    lr(&l,0x5c)!=0x38000000u||lr(&l,0x60)!=0x38000000u)return 1;
 b.io.ctx=&b;b.io.read32=read32;b.io.write32=write32;dfx_cmd_init(&b.mailbox,&b,mr,mw);
 dfx_cmd_init(&l.d,&l,lmr,lmw);if(gb_mm2s_mailbox_init(&l.mailbox,&l.d,FRAME,FRAME1))return 1;l.pending=-1;
 ops.context=&b;ops.begin=begin;ops.copy_rom=copy_rom;ops.word=word;ops.finish=finish;ops.start=start;
 memset((void *)b.frame,0xa5,FRAME_BYTES);memset((void *)frame1,0xa5,FRAME_BYTES);barrier();
 rc=gb_frontend_load("/mnt/sd/games/GB","MBC1TST.GB",(uint8_t *)b.stage,0x200000,&ops,NULL,NULL);
 if(rc)goto quarantine;
 start_us=us();do {rc=gb_smoke_frame_step(&first,&b.io,CAP,S2MM);if(rc!=GB_CAPTURE_PENDING&&rc!=GB_CAPTURE_OK)goto quarantine;
 }while(rc!=GB_CAPTURE_OK&&(uint32_t)(us()-start_us)<5000000u);
 if(rc!=GB_CAPTURE_OK)goto quarantine;
 {uint32_t h=2166136261u;unsigned i;barrier();for(i=0;i<FRAME_BYTES;i++){uint8_t x=b.frame[i];h=(h^x)*16777619u;if(x==0xa5u)missing++;}
  printf("GB_LIVE_FIRST_HASH %08x missing=%u\n",h,missing);}
 if(stop_display(&l)||display_start(&l,(unsigned)full))goto quarantine;
 live.front=FRAME;live.back=FRAME1;live.begin=FRAME;live.end=FRAME1+0x11000u;live.initial=1;live.ctx=&l;live.swap=swap_frame;
 start_us=us();while(frames<30u){
  rc=gb_live_coordinator_step_exp(&live,&b.io,CAP,S2MM);
  if(rc==GB_CAPTURE_OK){
   volatile uint8_t *pixels=live.front==FRAME?b.frame:frame1;uint32_t h=2166136261u;unsigned i;
   barrier();for(i=0;i<FRAME_BYTES;i++){uint8_t x=pixels[i];h=(h^x)*16777619u;if(x==0xa5u)missing++;}
   for(i=0;i<FRAME_BYTES;i+=3u)if(pixels[i]!=pixels[i+1u]||pixels[i]!=pixels[i+2u])bad_pixels++;
   if(frames&&h!=last_hash)changed++;
   last_hash=h;frames++;
   printf("GB_LIVE_FRAME %u %08x\n",frames,h);fflush(stdout);start_us=us();
   /* swap has acknowledged that MM2S has retired the old back buffer. */
   memset((void *)(live.back==FRAME?b.frame:frame1),0xa5,FRAME_BYTES);barrier();
  }
  else if(rc!=GB_CAPTURE_PENDING||(uint32_t)(us()-start_us)>5000000u)goto quarantine;
 }
 {gb_local_return state;struct return_env e={&b,&l};
  gb_local_ops o={&e,local_no_save,local_stop_display,local_fence,local_exit,local_release,local_stop_core,local_restore,local_quarantine};
  gb_local_return_init(&state,100);start_us=us();
  do {rc=gb_local_return_step(&state,&o);if(rc<0 || (uint32_t)(us()-start_us)>10000000u)goto quarantine;}while(!rc);
  puts("GB_LIVE_LOCAL_RETURN_OK");
 }
 printf("GB_LIVE_CHANGED_FRAMES %u BAD_PIXELS %u MISSING_BYTES %u\n",changed,bad_pixels,missing);
 if(!changed||bad_pixels||missing){puts("GB_LIVE_CONTENT_CHECK_FAILED");return 1;}
 puts("GB_LIVE_30_FRAMES_QUIESCED");return 0;
quarantine:puts("GB_LIVE_QUARANTINED");return 2;
}
#endif
