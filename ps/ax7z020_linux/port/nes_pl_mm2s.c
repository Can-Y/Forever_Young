#include "nes_pl_mm2s.h"
#include <string.h>
#define MM2S_CTRL 0u
#define MM2S_STATUS 4u
#define MM2S_PARK 0x28u
#define MM2S_TAIL_ENABLE 0x2u
static int failed(struct nes_pl_mm2s *p){p->failed=1;return -1;}
static int fence(struct nes_pl_mm2s *p,unsigned op,uint32_t frame){int r=p->ops.fence(p->ops.ctx,op,frame);return r<0?failed(p):r;}
int nes_pl_mm2s_init_format(struct nes_pl_mm2s *p,const struct nes_pl_mm2s_ops *o,uint32_t a,uint32_t b,unsigned line_bytes,unsigned height){
 if(!p||!o||!o->read||!o->write||!o->fence||!o->scaler||!o->restore_menu||
    a!=0x0e800000u||b!=0x0e840000u||!((line_bytes==768&&height==240)||(line_bytes==720&&height==160)))return -1;
 memset(p,0,sizeof(*p));p->ops=*o;p->frame[0]=a;p->frame[1]=b;p->line_bytes=line_bytes;p->height=height;return 0;
}
int nes_pl_mm2s_init(struct nes_pl_mm2s *p,const struct nes_pl_mm2s_ops *o,uint32_t a,uint32_t b){return nes_pl_mm2s_init_format(p,o,a,b,768,240);}
int nes_pl_mm2s_start(void *v,uint32_t front){struct nes_pl_mm2s *p=v;uint32_t st,ctrl;int r;
 if(!p||p->failed||front!=p->frame[0])return -1;
 if(p->start_phase==0){ctrl=p->ops.read(p->ops.ctx,MM2S_CTRL);
  if(p->ops.write(p->ops.ctx,MM2S_CTRL,ctrl&~1u))return failed(p);
  p->start_phase=1;return 1;}
 if(p->start_phase==1){st=p->ops.read(p->ops.ctx,MM2S_STATUS);if(st&0xff0u)return failed(p);if(!(st&1u))return 1;p->start_phase=2;}
 if(p->start_phase==2){r=fence(p,NES_FENCE_ENTER,0);if(r)return r;p->start_phase=3;}
 if(p->start_phase==3){
  if(p->ops.scaler(p->ops.ctx,1)||p->ops.write(p->ops.ctx,0x5c,p->frame[0])||
     p->ops.write(p->ops.ctx,0x60,p->frame[1])||p->ops.write(p->ops.ctx,0x64,p->frame[0])||
     p->ops.write(p->ops.ctx,MM2S_PARK,p->ops.read(p->ops.ctx,MM2S_PARK)&~31u)||
     p->ops.write(p->ops.ctx,0x58,p->line_bytes)||p->ops.write(p->ops.ctx,0x54,p->line_bytes)||
     p->ops.write(p->ops.ctx,MM2S_CTRL,(p->ops.read(p->ops.ctx,MM2S_CTRL)&~6u)|1u)||
     p->ops.write(p->ops.ctx,0x50,p->height))
    return failed(p);
  p->start_phase=4;
 }
 st=p->ops.read(p->ops.ctx,MM2S_STATUS);if(st&0xff0u)return failed(p);if(st&1u)return 1;
 p->start_phase=5;return 0;
}
int nes_pl_mm2s_swap(void *v,uint32_t next,uint32_t old){struct nes_pl_mm2s *p=v;unsigned idx;int r;
 if(!p||p->failed||p->start_phase!=5||next==old||
    (next!=p->frame[0]&&next!=p->frame[1])||(old!=p->frame[0]&&old!=p->frame[1]))return -1;
 idx=next==p->frame[1];
 if(p->swap_phase==0){p->target=idx;p->swap_phase=1;}
 if(p->target!=idx)return failed(p);
 if(p->swap_phase==1){r=fence(p,NES_FENCE_PREPARE,next);if(r)return r;p->swap_phase=2;}
 if(p->swap_phase==2){
  if(p->ops.write(p->ops.ctx,MM2S_PARK,(p->ops.read(p->ops.ctx,MM2S_PARK)&~31u)|idx) ||
     p->ops.write(p->ops.ctx,MM2S_CTRL,p->ops.read(p->ops.ctx,MM2S_CTRL)&~MM2S_TAIL_ENABLE))
   return failed(p);
  p->swap_phase=3;
 }
 if(p->swap_phase==3){if(((p->ops.read(p->ops.ctx,MM2S_PARK)>>16)&31u)!=idx)return 1;p->swap_phase=4;}
 r=fence(p,NES_FENCE_RETIRE,old);if(r)return r;p->swap_phase=0;return 0;
}
static int stop_impl(void *v,uint32_t front,uint32_t back,unsigned kind){struct nes_pl_mm2s *p=v;uint32_t st;int r;
 if(!p||p->failed||p->start_phase!=5||p->swap_phase||front==back||
    (front!=p->frame[0]&&front!=p->frame[1])||(back!=p->frame[0]&&back!=p->frame[1]))return -1;
 if(p->stop_kind&&p->stop_kind!=kind)return failed(p);
 if(p->stop_phase==0){p->stop_kind=kind;if(p->ops.write(p->ops.ctx,MM2S_CTRL,p->ops.read(p->ops.ctx,MM2S_CTRL)&~1u))return failed(p);p->stop_phase=1;return 1;}
 if(p->stop_phase==1){st=p->ops.read(p->ops.ctx,MM2S_STATUS);if(st&0xff0u)return failed(p);if(!(st&1u))return 1;p->stop_phase=2;}
 if(p->stop_phase==2){r=fence(p,NES_FENCE_PREPARE,p->frame[0]);if(r)return r;p->stop_phase=3;}
 if(p->stop_phase==3){r=fence(p,NES_FENCE_RETIRE,p->frame[0]);if(r)return r;p->stop_phase=4;}
 /* A fence remains active after RETIRE. Clear it before selecting the other
  * buffer, and again before leaving MM2S mode, as required by the mailbox. */
 if(p->stop_phase==4){r=fence(p,NES_FENCE_PREPARE,p->frame[1]);if(r)return r;p->stop_phase=5;}
 if(p->stop_phase==5){r=fence(p,NES_FENCE_RETIRE,p->frame[1]);if(r)return r;p->stop_phase=6;}
 if(p->stop_phase==6){r=fence(p,NES_FENCE_PREPARE,p->frame[1]);if(r)return r;p->stop_phase=7;}
 if(p->stop_phase==7){r=fence(p,NES_FENCE_EXIT,0);if(r)return r;p->stop_phase=8;}
 if(p->stop_phase==8){if(p->ops.scaler(p->ops.ctx,0)||(kind==1&&p->ops.restore_menu(p->ops.ctx)))return failed(p);p->stop_phase=9;}
 return 0;
}
int nes_pl_mm2s_stop(void *v,uint32_t front,uint32_t back){return stop_impl(v,front,back,1);}
int nes_pl_mm2s_quiesce(void *v,uint32_t front,uint32_t back){return stop_impl(v,front,back,2);}
