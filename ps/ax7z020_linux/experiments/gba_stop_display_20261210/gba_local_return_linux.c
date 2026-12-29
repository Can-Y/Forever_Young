#include "gba_local_return_linux.h"
#include <string.h>
static int bad(struct gba_local_return_linux*r){if(r)r->failed=1;return -1;}
static int live(struct gba_local_return_linux*r){return r&&!r->failed&&r->guard&&r->guard(r->ctx)==1;}
int gba_local_return_linux_init(struct gba_local_return_linux*r,struct gba_video_session*v,struct gba_switch_stop_linux*s,void*ctx,int (*guard)(void *),int (*clock)(void *,uint64_t *)){
 if(!r||!v||!s||!guard||!clock||guard(ctx)!=1||!v->started||v->stopping||v->failed||v->capture!=s->stop.capture||s->stop.poll!=&v->live.poll||s->stop.phase||s->stop.failed||s->stop.expected_old!=3)return -1;
 memset(r,0,sizeof(*r));r->video=v;r->stop=s;r->ctx=ctx;r->guard=guard;r->clock=clock;s->stop.allow_local=1;return 0;
}
int gba_local_return_linux_step(struct gba_local_return_linux*r){uint64_t now;int x;struct nes_frame_pipeline*p;
 if(!live(r))return bad(r);
 p=&r->video->live.pipeline;
 if(r->phase==0){if(gba_video_session_park(r->video)||!live(r))return bad(r);r->phase=1;return 0;}
 if(r->phase==1){if(r->clock(r->ctx,&now)||gba_video_session_step(r->video,now)<0||!live(r))return bad(r);if(!nes_frame_pipeline_stopped(p))return 0;r->phase=2;}
 if(r->phase==2){x=gba_switch_stop_linux_step(r->stop,3,3);if(x<0||!live(r))return bad(r);if(x)return 0;r->phase=3;}
 if(r->phase==3){x=nes_pl_mm2s_stop(&r->video->front->bootstrap.display,p->front,p->back);if(x<0||!live(r))return bad(r);if(x)return 0;r->phase=4;}
 return r->phase==4?1:bad(r);
}
