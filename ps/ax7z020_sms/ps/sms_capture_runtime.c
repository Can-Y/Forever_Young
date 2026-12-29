#include "sms_capture_runtime.h"
enum { PREPARE, WAIT_ARM, WAIT_FRAME, WAIT_FRAME_ACK, ABORT_WAIT, WAIT_ABORT_ACK, FAILED };
static int fail(sms_capture_runtime *r){(void)r->ops.control(r->ops.ctx,0);r->phase=FAILED;r->error=1;return -1;}
static int next(sms_capture_runtime *r,unsigned phase){r->phase=phase;r->ticks=0;return 0;}
int sms_capture_init(sms_capture_runtime *r,const sms_capture_ops *o,unsigned limit){
 if(!r||!o||!limit||!o->status||!o->control||!o->prepare||!o->frame_done||!o->abort_safe||!o->publish)return -1;
 r->ops=*o;r->phase=PREPARE;r->ticks=0;r->limit=limit;r->error=0;
 if(o->control(o->ctx,0)<0){r->phase=FAILED;r->error=1;return -1;}return 0;
}
int sms_capture_step(sms_capture_runtime *r){
 uint32_t s;int x;
 if(!r||r->phase==FAILED)return -1;
 if(r->ops.status(r->ops.ctx,&s)<0||(s&SMS_CAP_FAULT))return fail(r);
 if(++r->ticks>r->limit)return fail(r);
 if((s&SMS_CAP_ABORT_PENDING)&&r->phase!=ABORT_WAIT&&r->phase!=WAIT_ABORT_ACK){
  if(r->ops.control(r->ops.ctx,0)<0)return fail(r);
  next(r,ABORT_WAIT);
 }
 switch(r->phase){
 case PREPARE:
  if(s&(SMS_CAP_ARM_SEEN|SMS_CAP_FRAME_PENDING|SMS_CAP_ACTIVE))return 0;
  x=r->ops.prepare(r->ops.ctx);if(x<0)return fail(r);if(!x)return 0;
  if(r->ops.control(r->ops.ctx,1)<0)return fail(r);
  return next(r,WAIT_ARM);
 case WAIT_ARM:
  if(!(s&SMS_CAP_ARM_SEEN))return 0;
  if(r->ops.control(r->ops.ctx,0)<0)return fail(r);
  return next(r,WAIT_FRAME);
 case WAIT_FRAME:
  if(!(s&SMS_CAP_FRAME_PENDING))return 0;
  x=r->ops.frame_done(r->ops.ctx);if(x<0)return fail(r);if(!x)return 0;
  /* Attest VDMA completion together with the release request.  The RTL
     separately requires observed DDR write responses to have drained. */
  if(r->ops.control(r->ops.ctx,0x0a)<0)return fail(r);
  return next(r,WAIT_FRAME_ACK);
 case WAIT_FRAME_ACK:
  if(s&SMS_CAP_FRAME_PENDING)return 0;
  if(r->ops.control(r->ops.ctx,0)<0)return fail(r);
  if(r->ops.publish(r->ops.ctx)!=1)return fail(r);
  next(r,PREPARE);return 1;
 case ABORT_WAIT:
  x=r->ops.abort_safe(r->ops.ctx);if(x<0)return fail(r);if(!x)return 0;
  /* abort_safe attests reset, stopped and discarded before release. */
  if(r->ops.control(r->ops.ctx,0x74)<0)return fail(r);
  return next(r,WAIT_ABORT_ACK);
 case WAIT_ABORT_ACK:
  if(s&SMS_CAP_ABORT_PENDING)return 0;
  if(r->ops.control(r->ops.ctx,0)<0)return fail(r);
  return next(r,PREPARE);
 default:return fail(r);
 }
}
