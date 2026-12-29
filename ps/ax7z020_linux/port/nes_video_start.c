#include "nes_video_start.h"
#include <stdint.h>
enum {WAIT_RELEASE=1,SETTLING,RUNNING,UNCERTAIN};
int nes_video_start_begin(struct nes_video_start *s,const struct nes_video_start_ops *o,uint64_t now){
 if(!s||!o||!o->release||!o->held||!o->arm||!o->enable||now>UINT64_MAX-1000u)return -1;
 s->ops=*o;s->state=WAIT_RELEASE;s->deadline=now+1000u;
 if(o->release(o->ctx)){s->state=UNCERTAIN;return -2;}return 0;
}
int nes_video_start_step(struct nes_video_start *s,uint64_t now){
 int held;if(!s)return -1;if(s->state==RUNNING)return 1;if(s->state==UNCERTAIN)return -2;
 if(s->state==WAIT_RELEASE){
  held=s->ops.held(s->ops.ctx);if(held<0||now>=s->deadline){s->state=UNCERTAIN;return -2;}
  if(held)return 0;
  if(now>UINT64_MAX-500u){s->state=UNCERTAIN;return -2;}
  s->deadline=now+500u;s->state=SETTLING;return 0;
 }
 if(s->state==SETTLING){
  held=s->ops.held(s->ops.ctx);
  if(held!=0){s->state=UNCERTAIN;return -2;}
  if(now<s->deadline)return 0;
  if(s->ops.arm(s->ops.ctx)||s->ops.enable(s->ops.ctx)){s->state=UNCERTAIN;return -2;}
  s->state=RUNNING;return 1;
 }
 return -1;
}
