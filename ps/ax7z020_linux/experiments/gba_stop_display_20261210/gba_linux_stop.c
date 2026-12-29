#include "gba_linux_stop.h"
#include <string.h>
static int fail(struct gba_linux_stop *s){if(s)s->failed=1;return -1;}
static int read32(struct gba_linux_capture *c,uint32_t a,uint32_t *v){*v=c->io.read32(c->io.ctx,a);return c->fault?-1:0;}
static int health(uint32_t s){return (s&7u)==7u && !(s&0x60u);}
int gba_linux_stop_start(struct gba_linux_stop *s,struct gba_linux_capture *c,void *ctx,int (*proof)(void *),uint64_t now,uint64_t timeout){uint32_t st,ctl,cap_control,cap_status;
 if(!s||!c||!proof||!timeout||c->fault)return -1;
 memset(s,0,sizeof(*s));s->capture=c;s->proof_ctx=ctx;s->proof=proof;s->start_ms=now;s->timeout_ms=timeout;
 /* Finish and release the current one-shot frame before asserting STOP.
  * Stopping S2MM mid-frame can prevent capture_active from clearing, which
  * prevents the hardware's idle/retirement proof from ever succeeding. */
 if(read32(c,c->cap_base,&cap_control)||(cap_control&0xffu)||read32(c,c->cap_base+4u,&cap_status)||(cap_status&0x1fu)||
    read32(c,c->cap_base+12u,&st)||!health(st)||!(st&8u)||read32(c,c->vdma_base+0x30u,&ctl)||(ctl&4u))return fail(s);
 if(gba_linux_capture_control(c,0x47ba0004u))return fail(s);
 c->io.write32(c->io.ctx,c->vdma_base+0x30u,ctl&~1u);if(c->fault)return fail(s);
 return 0;
}
int gba_linux_stop_step(struct gba_linux_stop *s,uint64_t now){struct gba_linux_capture *c;uint32_t st,ctl,vs,request;int r;
 if(!s||s->failed||!(c=s->capture))return -1;
 if(now<s->start_ms||(!s->done&&now-s->start_ms>s->timeout_ms))return fail(s);
 if(read32(c,c->cap_base+12u,&st)||!health(st)||read32(c,c->cap_base+8u,&request)||request!=0x47ba0004u||
    read32(c,c->vdma_base+0x30u,&ctl)||(ctl&5u)||read32(c,c->vdma_base+0x34u,&vs)||(vs&0xff0u))return fail(s);
 if(!(st&0x10u)){if(s->done)return fail(s);return 0;}
 if((st&0x180u)!=0x180u||!(vs&1u)||(st&8u))return fail(s);
 r=s->proof(s->proof_ctx);if(r<0||(!r&&s->done))return fail(s);if(!r)return 0;
 /* The proof callback may take time; re-read all local safety evidence. */
 if(read32(c,c->cap_base+12u,&st)||!health(st)||(st&0x198u)!=0x190u||
    read32(c,c->cap_base+8u,&request)||request!=0x47ba0004u||
    read32(c,c->vdma_base+0x30u,&ctl)||(ctl&5u)||read32(c,c->vdma_base+0x34u,&vs)||(vs&0xff1u)!=1u)return fail(s);
 s->done=1;return 1;
}
