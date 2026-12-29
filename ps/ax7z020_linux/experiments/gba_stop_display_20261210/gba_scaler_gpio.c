#include "gba_scaler_gpio.h"
#include <string.h>
enum {FULL=0x20000000u,VIDEO=0x40000000u};
static int bad(struct gba_scaler_gpio*s){if(s)s->fault=1;return -1;}
static int live(struct gba_scaler_gpio*s){return s&&!s->fault&&s->ops.guard&&s->ops.guard(s->ops.ctx)==1;}
int gba_scaler_gpio_init(struct gba_scaler_gpio*s,const struct gba_scaler_gpio_ops*o,unsigned full,uint64_t timeout){
 if(!s||!o||!o->guard||!o->read||!o->write||!o->ack||!o->now||!o->wait||full>1||!timeout||o->guard(o->ctx)!=1)return -1;
 memset(s,0,sizeof(*s));s->ops=*o;s->full=full;s->timeout=timeout;return 0;
}
int gba_scaler_gpio_apply(void*v,int enabled){struct gba_scaler_gpio*s=v;uint32_t old,value,check;uint64_t start,now;int r;
 if(!live(s)||(enabled!=0&&enabled!=1))return bad(s);
 if(s->ops.read(s->ops.ctx,&old)||!live(s)||s->ops.now(s->ops.ctx,&start)||!live(s))return bad(s);
 value=(old&~(VIDEO|FULL))|(enabled?VIDEO:0u)|(enabled&&s->full?FULL:0u);
 if(s->ops.write(s->ops.ctx,value)||!live(s)||s->ops.read(s->ops.ctx,&check)||check!=value||!live(s))return bad(s);
 for(;;){r=s->ops.ack(s->ops.ctx,(unsigned)enabled,enabled?s->full:0u);if(!live(s)||r<0||r>1)return bad(s);if(r==1)return 0;
  if(s->ops.now(s->ops.ctx,&now)||!live(s)||now<start||now-start>=s->timeout||s->ops.wait(s->ops.ctx)||!live(s))return bad(s);
 }
}
