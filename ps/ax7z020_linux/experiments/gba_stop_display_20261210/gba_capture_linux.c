#include "gba_capture_linux.h"
#include <string.h>
static int valid(struct gba_linux_capture *c){if(!c||c->fault)return 0;if(c->lease(c->lease_ctx)){c->fault=1;return 0;}return 1;}
static volatile uint8_t *address(struct gba_linux_capture *c,uint32_t a,size_t n){
 uint32_t off;if(a>=c->cap_base){off=a-c->cap_base;if(off<=c->cap_size&&n<=c->cap_size-off)return c->cap+off;}
 if(a>=c->vdma_base){off=a-c->vdma_base;if(off<=c->vdma_size&&n<=c->vdma_size-off)return c->vdma+off;}
 c->fault=1;return 0;
}
static uint32_t read_reg(void *p,uint32_t a){struct gba_linux_capture *c=p;volatile uint8_t *q;uint32_t v;
 if(!valid(c)||(a&3u)){if(c)c->fault=1;return 0;}
 q=address(c,a,4);if(!q)return 0;__sync_synchronize();v=*(volatile uint32_t *)q;__sync_synchronize();
 if(!valid(c))return 0;
 return v;
}
static void write_reg(void *p,uint32_t a,uint32_t v){struct gba_linux_capture *c=p;volatile uint8_t *q;
 if(!valid(c))return;
 if(a==c->cap_base){if(v>255u){c->fault=1;return;}q=address(c,a,1);if(!q)return;*q=(uint8_t)v;}
 else if(a>=c->vdma_base && !(a&3u) && a-c->vdma_base<=c->vdma_size-4u){q=address(c,a,4);if(!q)return;*(volatile uint32_t *)q=v;}
 else {c->fault=1;return;}
 __sync_synchronize();(void)valid(c);
}
int gba_linux_capture_init(struct gba_linux_capture *c,uint32_t cb,volatile void *cp,size_t cs,
 uint32_t vb,volatile void *vp,size_t vs,void *ctx,int (*lease)(void *)){
 if(!c||!cp||!vp||!lease||(cb&3u)||(vb&3u)||((uintptr_t)cp&3u)||((uintptr_t)vp&3u)||
    cs<8||vs<0xb0||cs>UINT32_MAX-cb||vs>UINT32_MAX-vb||
    !((uint64_t)cb+cs<=vb||(uint64_t)vb+vs<=cb)||lease(ctx))return -1;
 memset(c,0,sizeof(*c));c->cap_base=cb;c->vdma_base=vb;c->cap=cp;c->vdma=vp;
 c->cap_size=cs;c->vdma_size=vs;c->lease_ctx=ctx;c->lease=lease;
 c->io.ctx=c;c->io.read32=read_reg;c->io.write32=write_reg;return 0;
}
int gba_linux_capture_prepare(struct gba_linux_capture *c,uint32_t a,uint32_t lo,uint32_t hi){
 int r;if(!c||!valid(c))return GBA_CAPTURE_FAULT;
 r=gba_capture_prepare(&c->io,c->vdma_base,a,lo,hi);return c->fault?GBA_CAPTURE_FAULT:r;
}
int gba_linux_capture_arm(struct gba_linux_capture *c,gba_capture_poll *p){
 int r;if(!c||!valid(c))return GBA_CAPTURE_FAULT;
 r=gba_capture_arm(p,&c->io,c->cap_base);return c->fault?GBA_CAPTURE_FAULT:r;
}
int gba_linux_capture_step(struct gba_linux_capture *c,gba_capture_poll *p){
 int r;if(!c||!valid(c))return GBA_CAPTURE_FAULT;
 r=gba_capture_step(p,&c->io,c->cap_base,c->vdma_base);
 if(r==GBA_CAPTURE_FAULT||r==GBA_CAPTURE_ABORTED)c->fault=1;
 return c->fault?GBA_CAPTURE_FAULT:r;
}
int gba_linux_capture_control(struct gba_linux_capture *c,uint32_t word){
 if(!c||!valid(c))return -1;
 if(c->cap_size<12u||(word&0xfffffff8u)!=0x47ba0000u||(word&6u)==6u){c->fault=1;return -1;}
 __sync_synchronize();*(volatile uint32_t *)(c->cap+8)=word;__sync_synchronize();
 return valid(c)?0:-1;
}
