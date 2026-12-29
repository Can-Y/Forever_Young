#include "console_switch.h"
#include <string.h>
enum { VERIFY,STOP,DRAIN,UNBIND,PROGRAM,IDENTITY,RESET,BIND,DISPLAY,DONE,REFUSED,QUARANTINE };
int console_switch_init(struct console_switch *s,const struct console_switch_ops *o,unsigned a,unsigned b,uint64_t now,uint64_t timeout){
 if(!s||!o||!o->verify||!o->stop||!o->drain||!o->unbind||!o->program||!o->identity||!o->reset||!o->bind||!o->display||!a||!b||a==b||!timeout)return -1;
 memset(s,0,sizeof(*s));s->ops=*o;s->old_core=a;s->new_core=b;s->phase_start=now;s->timeout=timeout;return 0;
}
int console_switch_step(struct console_switch *s,uint64_t now){
 console_switch_op fn;int rc;
 if(!s)return -1;
 if(s->phase==DONE)return 1;
 if(s->phase==REFUSED)return -1;
 if(s->phase==QUARANTINE)return -2;
 if(s->phase>DISPLAY||now<s->phase_start||now-s->phase_start>s->timeout){s->phase=QUARANTINE;return -2;}
 switch(s->phase){
 case VERIFY:fn=s->ops.verify;break;case STOP:fn=s->ops.stop;break;case DRAIN:fn=s->ops.drain;break;
 case UNBIND:fn=s->ops.unbind;break;case PROGRAM:fn=s->ops.program;break;case IDENTITY:fn=s->ops.identity;break;
 case RESET:fn=s->ops.reset;break;case BIND:fn=s->ops.bind;break;case DISPLAY:fn=s->ops.display;break;
 default:s->phase=QUARANTINE;return -2;
 }
 rc=fn(s->ops.ctx,s->old_core,s->new_core);
 if(rc==1)return 0;
 if(rc!=0){
  if(rc==-1&&!s->changed&&s->phase<=STOP){s->phase=REFUSED;return -1;}
  s->phase=QUARANTINE;return -2;
 }
 if(s->phase==STOP)s->changed=1;
 s->phase++;s->phase_start=now;return 0;
}
