#include "snes_stop_platform_v2.h"
#include <string.h>
static int safe(snes_stop_platform_v2*p){uint32_t e=0;return p&&!p->failed&&p->guard(p->ctx,&e)==1&&e==p->epoch&&e!=0;}
static int bad(snes_stop_platform_v2*p){if(p){p->failed=1;snes_quiesce_v2_fail(&p->q);}return -1;}
static int read_checked(void*v,uint32_t a,uint32_t*out){snes_stop_platform_v2*p=v;if(!safe(p)||p->read(p->ctx,a,out)||!safe(p))return bad(p);return 0;}
static int write_checked(void*v,uint32_t a,uint32_t x){snes_stop_platform_v2*p=v;if(!safe(p)||p->write(p->ctx,a,x)||!safe(p))return bad(p);return 0;}
static uint32_t read_compat(void*v,uint32_t a){uint32_t r=0;(void)read_checked(v,a,&r);return r;}
static void write_compat(void*v,uint32_t a,uint32_t x){(void)write_checked(v,a,x);}
static int guard_compat(void*v,uint32_t*e){snes_stop_platform_v2*p=v;if(!safe(p))return 0;*e=p->epoch;return 1;}
static int drop(void*v){snes_stop_platform_v2*p=v;int r;if(!safe(p))return bad(p);r=p->discard(p->ctx);return safe(p)?r:bad(p);}
static int display(void*v){snes_stop_platform_v2*p=v;int r;if(!safe(p))return bad(p);r=p->display(p->ctx);return safe(p)?r:bad(p);}
static int capture(void*v){snes_stop_platform_v2*p=v;if(!safe(p))return bad(p);if(!p->s2mm.phase&&snes_s2mm_drain_v2_init(&p->s2mm,p,guard_compat,read_checked,write_checked,p->vdma,p->capture,p->budget))return bad(p);return snes_s2mm_drain_v2_step(&p->s2mm);}
int snes_stop_platform_v2_start(snes_stop_platform_v2*p,void*ctx,int(*guard)(void*,uint32_t*),int(*rd)(void*,uint32_t,uint32_t*),int(*wr)(void*,uint32_t,uint32_t),int(*discard)(void*),int(*disp)(void*),uint32_t qregs,uint32_t cap,uint32_t vdma,unsigned budget){uint32_t epoch=0;int r;
 if(!p||p->initialized||!guard||!rd||!wr||!discard||!disp||!budget||qregs>UINT32_MAX-8u||cap>UINT32_MAX-8u||vdma>UINT32_MAX-0x34u||guard(ctx,&epoch)!=1||!epoch)return -1;
 memset(p,0,sizeof(*p));p->ctx=ctx;p->guard=guard;p->read=rd;p->write=wr;p->discard=discard;p->display=disp;p->epoch=epoch;p->qregs=qregs;p->capture=cap;p->vdma=vdma;p->budget=budget;p->initialized=1;p->io=(snes_capture_io){p,read_compat,write_compat};
 r=snes_quiesce_v2_start_bounded(&p->q,&p->io,qregs,cap,p,drop,display,capture,budget);if(r||!safe(p))return bad(p);return 0;
}
int snes_stop_platform_v2_step(snes_stop_platform_v2*p){int r;if(!p||!p->initialized||!safe(p))return bad(p);r=snes_quiesce_v2_step(&p->q,&p->io,p->qregs,p->capture,p->vdma);if(r<0||!safe(p))return bad(p);return r;}
