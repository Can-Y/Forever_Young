#include "gba_video_session.h"
#include <string.h>
static int live(struct gba_video_session*s){return s&&!s->failed&&s->guard&&s->guard(s->ctx,s->generation)==1;}
static int fail(struct gba_video_session*s){if(s)s->failed=1;return -1;}
int gba_video_session_init(struct gba_video_session*s,struct gba_video_frontend*f,struct gba_video_mmio*m,struct gba_linux_capture*c,void*ctx,int (*guard)(void *,uint64_t),uint64_t gen,uint64_t timeout){
 if(!s||!f||!m||!c||!guard||!gen||!timeout||guard(ctx,gen)!=1||!f->clock)return -1;
 memset(s,0,sizeof(*s));s->front=f;s->mmio=m;s->capture=c;s->ctx=ctx;s->guard=guard;s->generation=gen;s->frame_timeout=timeout;return 0;
}
int gba_video_session_start(void*v){struct gba_video_session*s=v;uint64_t now;
 if(!live(s)||s->started||s->front->capture!=s->capture)return fail(s);
 if(gba_frame_retirement_init(&s->witness,s->capture,&s->front->bootstrap.poll,s->ctx,s->guard,s->generation))return fail(s);
 s->mmio->witness=&s->witness;
 if(gba_video_mmio_ops(s->mmio,&s->front->ops)||gba_video_frontend_start(s->front)||!live(s))return fail(s);
 if(gba_frame_retirement_init(&s->witness,s->capture,&s->live.poll,s->ctx,s->guard,s->generation))return fail(s);
 if(gba_video_live_init(&s->live,&s->front->bootstrap,s->front->ops.ctx,s->front->ops.write_retired)||s->front->clock(s->front->clock_ctx,&now)||!live(s))return fail(s);
 s->last_frame=now;s->started=1;return 0;
}
int gba_video_session_rearm(struct gba_video_session*s,int return_complete){
 struct gba_video_frontend *f;struct gba_video_mmio *m;struct gba_linux_capture *c;
 void *ctx;int (*guard)(void *,uint64_t);uint64_t generation,timeout;
 if(!live(s)||return_complete!=1||!s->started||!s->stopping||
    !nes_frame_pipeline_stopped(&s->live.pipeline)||!s->front||s->front->failed||
    !s->capture||s->capture->fault||!s->mmio||s->mmio->fault)return -1;
 f=s->front;m=s->mmio;c=s->capture;ctx=s->ctx;guard=s->guard;
 generation=s->generation;timeout=s->frame_timeout;
 return gba_video_session_init(s,f,m,c,ctx,guard,generation,timeout);
}
int gba_video_session_step(struct gba_video_session*s,uint64_t now){int r;
 if(!live(s)||!s->started||now<s->last_frame||now-s->last_frame>s->frame_timeout)return fail(s);
 r=gba_video_live_step(&s->live);if(r<0||!live(s))return fail(s);if(r==1)s->last_frame=now;return r;
}
int gba_video_session_quiesce(struct gba_video_session*s){if(!live(s))return fail(s);if(!s->started||s->stopping)return -1;
 if(gba_video_live_quiesce(&s->live))return fail(s);
 s->stopping=1;return 0;
}
int gba_video_session_park(struct gba_video_session*s){if(!live(s))return fail(s);if(!s->started||s->stopping)return -1;
 if(gba_video_live_park(&s->live))return fail(s);
 s->stopping=1;return 0;
}
