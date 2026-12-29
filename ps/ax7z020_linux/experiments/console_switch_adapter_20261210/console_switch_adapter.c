#include "console_switch_adapter.h"
int console_switch_adapter_run(struct console_switch_adapter *a,unsigned old,unsigned next){
 struct console_switch s; uint64_t now,start,last; unsigned stalled=0; int r;
 if(!a||!a->now_ms||!a->wait_tick||!a->phase_timeout_ms||!a->total_timeout_ms)return -1;
 if(a->busy||a->quarantined)return -2;
 if(a->now_ms(a->clock_ctx,&now))return -1;
 start=last=now;
 if(console_switch_init(&s,&a->ops,old,next,now,a->phase_timeout_ms))return -1;
 a->busy=1;
 for(;;){
  r=console_switch_step(&s,now);
  if(r==1){a->busy=0;return 0;}
  if(r<0){a->busy=0;if(r==-2)a->quarantined=1;return r;}
  if(a->wait_tick(a->clock_ctx)||a->now_ms(a->clock_ctx,&now)||now<last||now-start>a->total_timeout_ms){a->busy=0;a->quarantined=1;return -2;}
  if(now==last){if(++stalled>1024){a->busy=0;a->quarantined=1;return -2;}}else stalled=0;
  last=now;
 }
}
