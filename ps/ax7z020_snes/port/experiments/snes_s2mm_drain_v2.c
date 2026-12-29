#include "snes_s2mm_drain_v2.h"
#include <string.h>
enum {STOP=1,WAIT_HALT=2,WAIT_FREEZE=3,DONE=4,FAILED=5};
enum {HALTED=1u,ERRORS=0xff0u,ACTIVE_MASK=15u,FAULTS=0x50u,IDLE=0x20u,FROZEN=0x80u,HEALTH=0x100u,STOPPED=0x20u};
static int safe(snes_s2mm_drain_v2 *s){uint32_t e=0;return s->guard(s->ctx,&e)==1&&e&&e==s->epoch;}
static int rd(snes_s2mm_drain_v2 *s,uint32_t a,uint32_t *v){return safe(s)&&!s->read(s->ctx,a,v)&&safe(s);}
static int wr(snes_s2mm_drain_v2 *s,uint32_t a,uint32_t v){return safe(s)&&!s->write(s->ctx,a,v)&&safe(s);}
static int fail(snes_s2mm_drain_v2 *s){s->phase=FAILED;return -1;}
int snes_s2mm_drain_v2_init(snes_s2mm_drain_v2 *s,void *ctx,int (*g)(void *,uint32_t *),int (*r)(void *,uint32_t,uint32_t *),int (*w)(void *,uint32_t,uint32_t),uint32_t vdma,uint32_t capture,unsigned budget){uint32_t e=0,version=0;
 if(!s||s->phase||!g||!r||!w||!budget||vdma>UINT32_MAX-0x34u||capture>UINT32_MAX-8u||g(ctx,&e)!=1||!e)return -1;
 memset(s,0,sizeof(*s));s->ctx=ctx;s->guard=g;s->read=r;s->write=w;s->epoch=e;s->vdma=vdma;s->capture=capture;s->budget=budget;s->phase=STOP;
 if(!rd(s,capture+8u,&version)||(version!=0x534e4302u&&version!=0x534e4303u))return fail(s);
 s->terminal=version==0x534e4303u;
 return 0;
}
int snes_s2mm_drain_v2_step(void *ctx){snes_s2mm_drain_v2 *s=ctx;uint32_t st,cap,ctl,vctrl;
 if(!s||!s->phase||s->phase==FAILED)return -1;
 if(!rd(s,s->vdma+0x34u,&st)||!rd(s,s->capture+4u,&cap)||!rd(s,s->capture,&ctl))return fail(s);
 if((st&ERRORS)||(cap&(FAULTS|ACTIVE_MASK))||!(cap&HEALTH)||(ctl&~STOPPED))return fail(s);
 /* After a terminal discard the channel stays frozen. A second STOP
  * write would invalidate the observation of a continuously held stop. */
 if(s->phase==STOP && s->terminal && (ctl&STOPPED)){
  if(!(cap&FROZEN))return fail(s);
  s->phase=DONE;
 }
 if(s->phase==STOP){
  if(!rd(s,s->vdma+0x30u,&vctrl)||(vctrl&4u)||!wr(s,s->vdma+0x30u,vctrl&~1u))return fail(s);
  s->phase=WAIT_HALT;return 1;
 }
 /* A sampled HALTED can predate the stop write. Recheck RS and reset
  * through freeze and every subsequent ownership check. */
 if(!rd(s,s->vdma+0x30u,&vctrl)||(vctrl&5u))return fail(s);
 if(s->phase==WAIT_HALT){
  if((st&HALTED)&&(cap&IDLE)){
   if(!wr(s,s->capture,STOPPED))return fail(s);
   s->phase=WAIT_FREEZE;
  }
 }else if(s->phase==WAIT_FREEZE || s->phase==DONE){
  if(!(st&HALTED)||!(cap&IDLE)||!(ctl&STOPPED))return fail(s);
  if(cap&FROZEN){s->phase=DONE;return 0;}
  if(s->phase==DONE)return fail(s);
 }else return fail(s);
 if(++s->polls>=s->budget)return fail(s);
 return 1;
}
