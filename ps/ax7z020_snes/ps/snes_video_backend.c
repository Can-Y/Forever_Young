#include "snes_video_backend.h"
#include <string.h>
enum { FRAME_BYTES=256*224*3, RESET=0, WAIT_RESET=1, PREP=2, ARM=3, CAPTURE=4, SWAP=5, FAILED=6 };
static int span(uint32_t a,uint32_t begin,uint32_t end) {
 return !(a&63u) && begin<end && a>=begin && a<=end && end-a>=FRAME_BYTES;
}
int snes_video_init(snes_video_backend *b,const snes_capture_io *io,const snes_video_ops *ops,
 uint32_t regs,uint32_t vdma,uint32_t front,uint32_t back,uint32_t begin,uint32_t end) {
 if(!b || !io || !io->read32 || !io->write32 || !ops || !ops->cache_before_capture || !ops->cache_after_capture || !ops->swap ||
    !span(front,begin,end) || !span(back,begin,end) || (front<back ? back-front<FRAME_BYTES : front-back<FRAME_BYTES))return SNES_CAPTURE_INVALID;
 memset(b,0,sizeof(*b));b->io=*io;b->ops=*ops;b->regs=regs;b->vdma=vdma;b->front=front;b->back=back;b->begin=begin;b->end=end;return SNES_CAPTURE_OK;
}
int snes_video_step(snes_video_backend *b) {
 int r;uint32_t old;
 if(!b || !b->io.read32 || b->phase==FAILED)return SNES_CAPTURE_INVALID;
 switch(b->phase) {
 case RESET:
  if(snes_capture_reset_begin(&b->io,b->vdma)!=SNES_CAPTURE_OK)break;
  b->phase=WAIT_RESET;return SNES_CAPTURE_PENDING;
 case WAIT_RESET:
  r=snes_capture_reset_poll(&b->io,b->vdma);if(r==SNES_CAPTURE_PENDING)return r;if(r!=SNES_CAPTURE_OK)break;
  b->phase=PREP;return SNES_CAPTURE_PENDING;
 case PREP:
  if(b->ops.cache_before_capture(b->ops.ctx,b->back,FRAME_BYTES))break;
  r=snes_capture_prepare(&b->io,b->vdma,b->back,b->begin,b->end);if(r!=SNES_CAPTURE_OK)break;
  b->phase=ARM;return SNES_CAPTURE_PENDING;
 case ARM:
  r=snes_capture_arm(&b->poll,&b->io,b->regs);if(r!=SNES_CAPTURE_OK)break;
  b->phase=CAPTURE;return SNES_CAPTURE_PENDING;
 case CAPTURE:
  r=snes_capture_step(&b->poll,&b->io,b->regs,b->vdma);if(r==SNES_CAPTURE_PENDING)return r;
  if(r!=SNES_CAPTURE_OK || b->ops.cache_after_capture(b->ops.ctx,b->back,FRAME_BYTES))break;
  b->phase=SWAP;return SNES_CAPTURE_PENDING;
 case SWAP:
  r=b->ops.swap(b->ops.ctx,b->back,b->front);if(r>0)return SNES_CAPTURE_PENDING;if(r<0)break;
  old=b->front;b->front=b->back;b->back=old;b->phase=RESET;return SNES_CAPTURE_OK;
 default:break;
 }
 b->phase=FAILED;return SNES_CAPTURE_FAULT;
}
