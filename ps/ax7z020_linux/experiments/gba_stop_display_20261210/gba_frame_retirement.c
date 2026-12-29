#include "gba_frame_retirement.h"
#include <string.h>
static int fail(struct gba_frame_retirement*w){if(w)w->failed=1;return -1;}
static int live(struct gba_frame_retirement*w){return w&&!w->failed&&w->capture&&w->poll&&w->guard&&w->guard(w->ctx,w->generation)==1&&!w->capture->fault;}
int gba_frame_retirement_init(struct gba_frame_retirement*w,struct gba_linux_capture*c,gba_capture_poll*p,void*ctx,int (*guard)(void *,uint64_t),uint64_t generation){
 if(!w||!c||!p||!guard||!generation||c->fault||guard(ctx,generation)!=1)return -1;
 memset(w,0,sizeof(*w));w->capture=c;w->poll=p;w->ctx=ctx;w->guard=guard;w->generation=generation;return 0;
}
int gba_frame_retirement_check(void*v,uint32_t frame){struct gba_frame_retirement*w=v;struct gba_linux_capture*c;uint32_t ctl,status,health,dma,address;
 if(!live(w)||!w->poll->release_sent||(frame!=0x0e800000u&&frame!=0x0e840000u))return fail(w);
 c=w->capture;ctl=c->io.read32(c->io.ctx,c->cap_base);status=c->io.read32(c->io.ctx,c->cap_base+4u);health=c->io.read32(c->io.ctx,c->cap_base+12u);
 dma=c->io.read32(c->io.ctx,c->vdma_base+0x34u);address=c->io.read32(c->io.ctx,c->vdma_base+0xacu);
 if(!live(w)||(ctl&0xffu)||(status&0x1fu)||(health&0x6fu)!=0x0fu||(dma&0x1ff1u)!=0x1001u||address!=frame)return fail(w);
 return 1;
}
