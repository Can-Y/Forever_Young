#include "gba_display_drain.h"
#include <string.h>
static int fail(struct gba_display_drain *d){if(d)d->failed=1;return -1;}
int gba_display_drain_init(struct gba_display_drain *d,const struct gba_display_drain_ops *o,uint64_t now,uint64_t timeout){
 if(!d||!o||!o->read||!o->write||!o->fence||!o->live||!o->held||!timeout||o->live(o->ctx)!=1)return -1;
 memset(d,0,sizeof(*d));d->ops=*o;d->start=now;d->timeout=timeout;return 0;
}
int gba_display_drain_step(struct gba_display_drain *d,uint64_t now){uint32_t c,s;unsigned op;uint32_t frame;int r;
 if(!d||d->failed||!d->ops.live||d->ops.live(d->ops.ctx)!=1)return fail(d);
 if(now<d->start||(d->phase<6&&now-d->start>d->timeout))return fail(d);
 if(d->ops.read(d->ops.ctx,0,&c)||d->ops.read(d->ops.ctx,4,&s)||(s&0xff0u))return fail(d);
 if(d->phase==0){if(c&4u||d->ops.write(d->ops.ctx,0,c&~1u))return fail(d);d->phase=1;return 0;}
 if(c&5u)return fail(d);
 if(!(s&1u)){if(d->phase>1)return fail(d);return 0;}
 if(d->phase==1)d->phase=2;
 if(d->phase>=2&&d->phase<=5){op=(d->phase==2||d->phase==4)?1u:2u;frame=(d->phase<4)?0x0e800000u:0x0e840000u;
  r=d->ops.fence(d->ops.ctx,op,frame);if(r<0||r>1)return fail(d);if(!r)return 0;d->phase++;if(d->phase<6)return 0;}
 if(d->phase==6){r=d->ops.held(d->ops.ctx);if(r<0||r>1)return fail(d);
  if(!r){if(!d->verify_pending){d->verify_pending=1;d->verify_start=now;}
   else if(now<d->verify_start||now-d->verify_start>d->timeout)return fail(d);
   return 0;}
  d->verify_pending=0;return 1;}
 return fail(d);
}
