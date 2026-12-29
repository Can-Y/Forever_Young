#include "sms_capture_backend.h"
#ifdef AX7020_CPS_TV11
#include "cps_session.h"
#endif
static int status(void *v,uint32_t *s){
 sms_capture_backend *b=v;uint32_t global;
 global=b->io.read32(b->io.ctx,b->mailbox_regs+0x38u);
 if((global&3u)||!(global&8u))return -1;
 if(b->io.read32(b->io.ctx,b->capture_regs+8u)&0xau)return -1;
 *s=b->io.read32(b->io.ctx,b->capture_regs+4u);return 0;
}
static int control(void *v,uint32_t c){sms_capture_backend *b=v;
 uint32_t global=b->io.read32(b->io.ctx,b->mailbox_regs+0x38u);
 if(c && ((global&3u)||!(global&8u)))return -1;
 b->io.write32(b->io.ctx,b->capture_regs,c);
 /* Keep access isolated until the hardware confirms abort completion. */
 if(!c && !(b->io.read32(b->io.ctx,b->capture_regs+4u)&SMS_CAP_ABORT_PENDING)){
  if(b->io.read32(b->io.ctx,b->capture_regs+0x10u)!=0){
   if((global&3u)||!(global&8u)||
      (b->io.read32(b->io.ctx,b->capture_regs+0x0cu)&0x2au))return -1;
   b->io.write32(b->io.ctx,b->capture_regs+0x10u,0);
   if(b->io.read32(b->io.ctx,b->capture_regs+0x10u)!=0)return -1;
  }
 }
 return 0;}
static int prepare(void *v){sms_capture_backend *b=v;
#ifdef AX7020_CPS_TV11
 if(b->cps||b->psx){
  if(b->window_begin!=0xe800000 || b->window_end!=0xea00000 ||
     (b->frame!=0xe800000 && b->frame!=0xe900000))return -1;
  return cps_prepare_frame(&b->io,(b->frame-b->window_begin)>>20);
 }
#endif
 return sms_vdma_prepare_format(&b->io,b->frame,b->window_begin,b->window_end,b->mega_drive);}
static int frame_done(void *v){sms_capture_backend *b=v;return sms_vdma_frame_done(&b->io);}
static int abort_safe(void *v){(void)v;return -1;}
static int publish(void *v){sms_capture_backend *b=v;
 {uint32_t global=b->io.read32(b->io.ctx,b->mailbox_regs+0x38u);
 if((global&3u)||!(global&8u))return -1;}
 return b->publish(b->publish_ctx,b->frame);}
int sms_capture_backend_ops(sms_capture_backend *b,sms_capture_ops *o){
 if(!b||!o||!b->io.read32||!b->io.write32||!b->publish||
    (b->capture_regs&3)||(b->mailbox_regs&3)||(b->io.base&3))return -1;
 o->ctx=b;o->status=status;o->control=control;o->prepare=prepare;
 o->frame_done=frame_done;o->abort_safe=abort_safe;o->publish=publish;return 0;
}
static int reset_begin(void *v){sms_capture_backend *b=v;uint32_t st;if(status(b,&st)<0)return -1;b->io.write32(b->io.ctx,b->io.base+0x30u,4u);return 0;}
static int reset_stopped(void *v){sms_capture_backend *b=v;uint32_t st;
 uint32_t fence,diag;
 if(status(b,&st)<0)return -1;
 fence=b->io.read32(b->io.ctx,b->capture_regs+0x10u);
 if(fence&~7u)return -1;
 if((fence&3u)!=3u){
  if(fence&2u)return -1; /* Reads are isolated; do not access VDMA. */
  if(b->io.read32(b->io.ctx,b->io.base+0x30u)&4u)return 0;
  st=b->io.read32(b->io.ctx,b->io.base+0x34u);
  if(st&0xff0u)return -1;
  if(!(st&1u))return 0;
  b->io.write32(b->io.ctx,b->capture_regs+0x10u,3u);
  return b->io.read32(b->io.ctx,b->capture_regs+0x10u)==3u?0:-1;
 }
 diag=b->io.read32(b->io.ctx,b->capture_regs+0x0cu);
 if(diag&0x2au)return -1;
 if((diag&5u)!=5u)return 0;
 if(!(fence&4u)){
  b->io.write32(b->io.ctx,b->capture_regs+0x10u,7u);
  return b->io.read32(b->io.ctx,b->capture_regs+0x10u)==7u?0:-1;
 }
 return (diag&0x10u)?1:0;
}
static int discard(void *v){sms_capture_backend *b=v;return b->discard(b->publish_ctx,b->frame);}
int sms_capture_backend_stop_ops(sms_capture_backend *b,sms_capture_stop_ops *o){
 if(!b||!o||!b->io.read32||!b->io.write32||!b->discard||(b->capture_regs&3)||(b->mailbox_regs&3)||(b->io.base&3))return -1;
 o->ctx=b;o->status=status;o->control=control;o->reset_begin=reset_begin;o->reset_stopped=reset_stopped;o->discard=discard;return 0;
}
