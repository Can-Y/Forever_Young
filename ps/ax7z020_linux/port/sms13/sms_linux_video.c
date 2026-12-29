#include "sms_linux_video.h"
#include <string.h>
#ifdef AX7020_CORE_PACKAGES
#include "../core_packages.h"
#endif
enum { FIRST=0xe800000 };
#ifdef AX7020_CPS_TV11
static unsigned char cps_capture_copy[640*480*3] __attribute__((aligned(64)));
#include "psx_present.h"
#include "tv_full.h"
#include "menu.h"
#include <stdio.h>
#define IS_CPS(b) ((b)->cps!=0||(b)->psx)
#else
#define IS_CPS(b) 0
#endif
#define SLOT_GAP(b) (IS_CPS(b)?0x100000u:0x40000u)
static int owned(sms_linux_video *v){
 uint32_t e=0;
 return v&&!v->failed&&v->epoch&&v->owner(v->ctx,&e)==1&&e==v->epoch
        &&v->backend.frame==v->slot;
}
static int fail(sms_linux_video *v){if(v)v->failed=1;return -1;}
static int ready(sms_linux_video *v,int aborting){
 sms_capture_backend *b=&v->backend;
 sms_vdma_io *io=&b->io;
 uint32_t c=b->capture_regs;
 if(!owned(v)||(io->read32(io->ctx,b->mailbox_regs+0x38)&11)!=8||
    (io->read32(io->ctx,c+8)&10))return 0;
 uint32_t st=io->read32(io->ctx,c+4);
 if(aborting)return (st&(SMS_CAP_ABORT_PENDING|SMS_CAP_FAULT))==SMS_CAP_ABORT_PENDING &&
    io->read32(io->ctx,c+16)==7 && (io->read32(io->ctx,c+12)&63)==21;
 return !(st&31)&&!io->read32(io->ctx,c+16)&&sms_vdma_frame_done(io)==1;
}
#ifdef AX7020_CPS_TV11
/* Rotate only the validated vertical games. The captured 640x480 RGB image
 * becomes a centered 720x960 portrait. Pairwise 3:2 scaling is integral. */
static void cps_vertical(sms_linux_video *v,const unsigned char *src){
 unsigned char row[720*3];
 unsigned yout=60;
 const int cw=v->portrait==2;
 for(unsigned y=0;y<640;y++){
  const unsigned char *column=src+3*(cw?y:639-y);
  for(unsigned x=0;x<240;x++){
   const unsigned char *a=column+(cw?479-2*x:2*x)*1920;
   memcpy(row+x*9,a,3);
   memcpy(row+x*9+3,a,3);
   memcpy(row+x*9+6,cw?a-1920:a+1920,3);
  }
  memcpy(v->screen+(yout++)*v->stride+600*3,row,sizeof row);
  if(!(y&1))memcpy(v->screen+(yout++)*v->stride+600*3,row,sizeof row);
 }
}
#endif
static int publish(void *ctx,uint32_t frame){
 sms_linux_video *v=ctx;
 if(v->stopping||frame!=v->slot||!ready(v,0)||!owned(v))return fail(v);
 if(v->backend.psx){
  __sync_synchronize();
  if(!owned(v))return fail(v);
  v->published++;
  v->backend.frame=v->slot=frame==FIRST?FIRST+SLOT_GAP(&v->backend):FIRST;
  return 1;
 }
 const unsigned char *src=v->frames+(frame-FIRST);
#ifdef AX7020_CPS_TV11
 if(IS_CPS(&v->backend)){
  memcpy(cps_capture_copy,src,sizeof cps_capture_copy);
  src=cps_capture_copy;
 }
#endif
 const unsigned pitch=IS_CPS(&v->backend)?640:v->backend.mega_drive?320:256;
 const unsigned rows=IS_CPS(&v->backend)?480:v->backend.mega_drive?224:192;
 const unsigned width=v->game_gear?160:pitch,height=v->game_gear?144:rows;
 /* The native Sega VDP fills DDR in RGB byte order. TV11 expects BGR.
  * Slot 5 alone owns this format. MD, PCE and CPS share the backend,
  * but already supply display-order samples. */
#ifdef AX7020_CORE_PACKAGES
 const int swap_rb=package_active()==5u;
#else
 const int swap_rb=0;
#endif
 const unsigned zoom=IS_CPS(&v->backend)?2:v->game_gear?7:v->backend.mega_drive?4:5;
 const unsigned left=(1920-width*zoom)/2,top=(1080-height*zoom)/2;
 unsigned char line[256*5*3];
 src+=((rows-height)/2*pitch+(pitch-width)/2)*3;
 __sync_synchronize();
#ifdef AX7020_CPS_TV11
 if(menu_scale_enabled()){
  unsigned w=width,h=height;
  const struct core_package *pkg=package_get(package_active());
  static int portrait;
  if(!v->published)portrait=0;
  int ws=pkg&&!strcmp(pkg->id,"WS"),lynx=pkg&&!strcmp(pkg->id,"LYNX");
  if((ws||lynx)&&pitch==256&&rows==192&&width==256&&height==192)
   tv23_handheld(&src,&w,&h,ws,&portrait);
  if(!v->published)printf("TV23_FULL slot=%u src=%ux%u dst=1920x1080\n",package_active(),w,h);
  tv23_expand(v->screen,v->stride,1920,1080,src,pitch,w,h,swap_rb,IS_CPS(&v->backend)?v->portrait:0);
 }
 else if(IS_CPS(&v->backend) && v->portrait)cps_vertical(v,src);
 else
#endif
 for(unsigned y=0;y<height;y++){
  const unsigned char *pixel=src+y*pitch*3;
  for(unsigned x=0;x<width;x++,pixel+=3){
   const unsigned char px[3]={pixel[swap_rb?2:0],pixel[1],pixel[swap_rb?0:2]};
   for(unsigned i=0;i<zoom;i++)memcpy(line+(x*zoom+i)*3,px,3);
  }
  for(unsigned i=0;i<zoom;i++)
   memcpy(v->screen+(top+zoom*y+i)*v->stride+left*3,line,width*zoom*3);
 }
 __sync_synchronize();
 if(!owned(v))return fail(v);
 v->published++;
 v->backend.frame=v->slot=frame==FIRST?FIRST+SLOT_GAP(&v->backend):FIRST;
 return 1;
}
static int discard(void *ctx,uint32_t frame){
 sms_linux_video *v=ctx;
 if(!v->stopping||v->discarded||frame!=v->slot||!ready(v,1)||!owned(v))return fail(v);
 /* The capture mapping is never scanned out. Keep the old screen and
  * quarantine this slot until the outer platform completes its stop. */
 v->discarded=1;
 return 1;
}
int sms_video_init(sms_linux_video *v,const sms_capture_backend *b,
 int (*owner)(void *,uint32_t *),void *ctx,const void *frames,size_t len,
 void *screen,size_t size,size_t stride,unsigned budget){
 sms_capture_ops ops;
 if(!v||v->epoch||v->failed||!owner||!b||!frames||!screen||!budget||
    stride<5760||size/stride<1080||len<SLOT_GAP(b)+(IS_CPS(b)?640*480:b->mega_drive?320*224:256*192)*3||
    (IS_CPS(b)&&(b->mega_drive||v->game_gear))||
    b->mega_drive>1||(b->mega_drive&&v->game_gear)||
    b->window_begin!=FIRST||b->window_end!=FIRST+2*SLOT_GAP(b)||
    ((uintptr_t)frames<=(uintptr_t)screen?(uintptr_t)screen-(uintptr_t)frames<len:
      (uintptr_t)frames-(uintptr_t)screen<size))return fail(v);
 v->backend=*b;v->owner=owner;v->ctx=ctx;v->frames=frames;v->screen=screen;v->stride=stride;
 v->backend.publish_ctx=v;v->backend.publish=publish;v->backend.discard=discard;
 v->backend.frame=v->slot=FIRST;
 if(owner(ctx,&v->epoch)!=1||!owned(v)||sms_capture_backend_ops(&v->backend,&ops))return fail(v);
 uint32_t st;
 if(ops.status(ops.ctx,&st)||(st&31)||b->io.read32(b->io.ctx,b->capture_regs+16)||
    sms_capture_init(&v->run,&ops,budget))return fail(v);
 return 0;
}
int sms_video_tick(sms_linux_video *v){
 if(!owned(v)||v->stopping)return fail(v);
 uint32_t previous=v->slot;
 int r=sms_capture_step(&v->run);
 if(r==1&&v->backend.psx){
  if(!owned(v)||v->slot==previous)return fail(v);
  extern int tv24_field_read(unsigned *);
  unsigned tag;
  if(tv24_field_read(&tag)||!owned(v))return fail(v);
  if(sms_capture_step(&v->run)!=0||!owned(v))return fail(v);
  psx_submit_frame(v->frames+(previous-FIRST),tag);
 }
 return r<0||!owned(v)?fail(v):r;
}
int sms_video_stop(sms_linux_video *v){
 sms_capture_stop_ops o;
 if(!owned(v))return fail(v);
 if(!v->stopping){
  v->stopping=1;
  if(v->backend.io.read32(v->backend.io.ctx,v->backend.capture_regs+16)||
     sms_capture_backend_stop_ops(&v->backend,&o)||
     sms_capture_stop_init(&v->stop,&o,v->run.limit))return fail(v);
 }
 int r=sms_capture_stop_step(&v->stop);
 return r<0||!owned(v)||(r&&!v->discarded)?fail(v):r;
}
