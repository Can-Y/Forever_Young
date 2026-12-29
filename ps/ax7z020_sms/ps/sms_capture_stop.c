#include "sms_capture_stop.h"
#include "sms_capture_runtime.h"
enum {WAIT_ABORT,WAIT_RESET,WAIT_CLEAR,DONE};
static int fail(sms_capture_stop *s){s->failed=1;(void)s->ops.control(s->ops.ctx,0);return -1;}
int sms_capture_stop_init(sms_capture_stop *s,const sms_capture_stop_ops *o,unsigned limit){
 if(!s||!o||!limit||!o->status||!o->control||!o->reset_begin||!o->reset_stopped||!o->discard)return -1;
 s->ops=*o;s->phase=WAIT_ABORT;s->ticks=0;s->limit=limit;s->failed=0;
 return o->control(o->ctx,0)<0?fail(s):0;
}
int sms_capture_stop_step(sms_capture_stop *s){uint32_t st;int r;
 if(!s||s->failed)return -1;
 if(s->phase==DONE){
  if(s->ops.status(s->ops.ctx,&st)<0 ||
     (st&(SMS_CAP_FAULT|SMS_CAP_ACTIVE|SMS_CAP_FRAME_PENDING|SMS_CAP_ABORT_PENDING|SMS_CAP_ARM_SEEN)))return fail(s);
  return 1;
 }
 if(s->ops.status(s->ops.ctx,&st)<0||(st&SMS_CAP_FAULT)||++s->ticks>s->limit)return fail(s);
 switch(s->phase){
 case WAIT_ABORT:
  if(!(st&SMS_CAP_ABORT_PENDING))return 0;
  if(s->ops.reset_begin(s->ops.ctx)<0)return fail(s);
  s->phase=WAIT_RESET;return 0;
 case WAIT_RESET:
  if(!(st&SMS_CAP_ABORT_PENDING))return fail(s);
  r=s->ops.reset_stopped(s->ops.ctx);if(r<0)return fail(s);if(!r)return 0;
  r=s->ops.discard(s->ops.ctx);if(r<0)return fail(s);if(!r)return 0;
  if(s->ops.control(s->ops.ctx,0x74)<0)return fail(s);
  s->phase=WAIT_CLEAR;return 0;
 case WAIT_CLEAR:
  if(st&SMS_CAP_ABORT_PENDING)return 0;
  if(st&(SMS_CAP_ACTIVE|SMS_CAP_FRAME_PENDING|SMS_CAP_ARM_SEEN))return fail(s);
  if(s->ops.control(s->ops.ctx,0)<0)return fail(s);
  s->phase=DONE;return 1;
 default:return fail(s);
 }
}
int sms_capture_stop_service(void *p){return sms_capture_stop_step((sms_capture_stop *)p);}
