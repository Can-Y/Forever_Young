#include "snes_video_v2.h"
#include "snes_capture_poll_v2.h"
#include <stdint.h>
enum { FRAME_BYTES=256*224*3, RESET=0, WAIT_RESET=1, PREP=2, ARM=3, CAPTURE=4, SWAP=5, FAILED=6 };
static int can_reset(snes_video_backend *b) {
 uint32_t s,v;
 if(b->regs>UINT32_MAX-8u||b->vdma>UINT32_MAX-0x34u)return -1;
 uint32_t abi=b->io.read32(b->io.ctx,b->regs+8u);
 if(abi!=0x534e4302u&&abi!=0x534e4303u)return -1;
 s=b->io.read32(b->io.ctx,b->regs+4u);v=b->io.read32(b->io.ctx,b->vdma+0x34u);
 if((s&0xdfu)||!(s&0x100u)||(v&0xff0u)||(b->io.read32(b->io.ctx,b->regs)&0x20u))return -1;
 return (s&0x20u)&&(v&1u)?0:1;
}
int snes_video_step_v2(snes_video_backend *b) {
 int r;uint32_t old;
 if(!b||!b->io.read32||!b->io.write32||b->phase==FAILED)return SNES_CAPTURE_INVALID;
 switch(b->phase) {
 case RESET:
  r=can_reset(b);if(r>0)return SNES_CAPTURE_PENDING;if(r<0)break;
  if(snes_capture_reset_begin(&b->io,b->vdma)!=SNES_CAPTURE_OK)break;
  b->phase=WAIT_RESET;return SNES_CAPTURE_PENDING;
 case WAIT_RESET:
  r=snes_capture_reset_poll(&b->io,b->vdma);if(r==SNES_CAPTURE_PENDING)return r;if(r!=SNES_CAPTURE_OK)break;
  b->phase=PREP;return SNES_CAPTURE_PENDING;
 case PREP:
  if(can_reset(b)!=0)break;
  if(b->ops.cache_before_capture(b->ops.ctx,b->back,FRAME_BYTES))break;
  r=snes_capture_prepare(&b->io,b->vdma,b->back,b->begin,b->end);if(r!=SNES_CAPTURE_OK)break;
  b->phase=ARM;return SNES_CAPTURE_PENDING;
 case ARM:
  r=snes_capture_arm_v2(&b->poll,&b->io,b->regs);if(r==SNES_CAPTURE_PENDING)return r;if(r!=SNES_CAPTURE_OK)break;
  b->phase=CAPTURE;return SNES_CAPTURE_PENDING;
 case CAPTURE:
  r=snes_capture_step_v2(&b->poll,&b->io,b->regs,b->vdma);if(r==SNES_CAPTURE_PENDING)return r;
  if(r!=SNES_CAPTURE_OK||b->ops.cache_after_capture(b->ops.ctx,b->back,FRAME_BYTES))break;
  b->phase=SWAP;return SNES_CAPTURE_PENDING;
 case SWAP:
  r=b->ops.swap(b->ops.ctx,b->back,b->front);if(r>0)return SNES_CAPTURE_PENDING;if(r<0)break;
  old=b->front;b->front=b->back;b->back=old;b->phase=RESET;return SNES_CAPTURE_OK;
 default:break;
 }
 b->phase=FAILED;return SNES_CAPTURE_FAULT;
}
