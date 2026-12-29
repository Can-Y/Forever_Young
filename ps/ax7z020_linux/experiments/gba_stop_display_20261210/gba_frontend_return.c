#include "gba_frontend_return.h"
#include <string.h>
static int fail(struct gba_frontend_return*b){if(b)b->failed=1;return -2;}
static int live(struct gba_frontend_return*b){return b&&!b->failed&&b->guard&&b->guard(b->ctx)==1;}
int gba_frontend_return_init(struct gba_frontend_return*b,struct gba_video_session*v,struct gba_switch_stop_linux*s,void*ctx,int (*guard)(void *),int (*clock)(void *,uint64_t *),int (*wait)(void *),uint64_t timeout){
 if(!b||!guard||!clock||!wait||!timeout||guard(ctx)!=1)return -1;
 memset(b,0,sizeof(*b));b->ctx=ctx;b->guard=guard;b->clock=clock;b->wait=wait;b->timeout=timeout;
 return gba_local_return_linux_init(&b->local,v,s,ctx,guard,clock);
}
int gba_frontend_return_save(void*v,unsigned core){struct gba_frontend_return*b=v;uint64_t start,now,last;unsigned stalled=0;int r;
 if(!live(b)||core!=3||b->active||b->done||b->clock(b->ctx,&start))return fail(b);
 b->active=1;last=start;
 for(;;){r=gba_local_return_linux_step(&b->local);if(r<0||!live(b))return fail(b);if(r==1){b->done=1;b->active=0;return 0;}
  if(b->wait(b->ctx)||b->clock(b->ctx,&now)||!live(b)||now<last||now-start>b->timeout)return fail(b);
  if(now==last){if(++stalled>1024)return fail(b);}else stalled=0;last=now;
 }
}
int gba_frontend_return_stop(void*v,unsigned core){struct gba_frontend_return*b=v;
 if(!live(b)||core!=3||!b->done||b->active)return fail(b);
 return 0;
}
