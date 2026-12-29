#include "snes_capture_poll.h"
enum { CTRL=0, STATUS=4, ARM=1u, RELEASE=2u, FRAME_DONE=8u,
       SEEN=1u, FRAME=2u, ABORT=4u, FAULT=16u,
       S2MM_STATUS=0x34u, VDMA_HALTED=1u, VDMA_FRAME_IRQ=0x1000u,
       VDMA_ERRORS=0x0ff0u };
static int valid(const snes_capture_io *i) { return i && i->read32 && i->write32; }
int snes_capture_reset_begin(const snes_capture_io *i,uint32_t vdma) {
 if(!valid(i))return SNES_CAPTURE_INVALID;
 i->write32(i->ctx,vdma+0x30u,4u);return SNES_CAPTURE_OK;
}
int snes_capture_reset_poll(const snes_capture_io *i,uint32_t vdma) {
 if(!valid(i))return SNES_CAPTURE_INVALID;
 return (i->read32(i->ctx,vdma+0x30u)&4u) ? SNES_CAPTURE_PENDING : SNES_CAPTURE_OK;
}
int snes_capture_prepare(const snes_capture_io *i,uint32_t vdma,uint32_t addr,uint32_t begin,uint32_t end) {
 uint32_t st;
 enum { STRIDE=768, HEIGHT=224, BYTES=STRIDE*HEIGHT };
 if(!valid(i) || (addr&7u) || begin>=end || addr<begin || addr>end || end-addr<BYTES) return SNES_CAPTURE_INVALID;
 st=i->read32(i->ctx,vdma+S2MM_STATUS);
 if(!(st&VDMA_HALTED) || (st&VDMA_ERRORS) || (i->read32(i->ctx,vdma+0x30u)&4u)) return SNES_CAPTURE_FAULT;
 /* One-frame stop: stale IRQ must not be mistaken for this frame. */
 i->write32(i->ctx,vdma+0x34u,0x7000u);
 i->write32(i->ctx,vdma+0x30u,0x00011011u);
 i->write32(i->ctx,vdma+0xacu,addr);
 i->write32(i->ctx,vdma+0xa8u,STRIDE);
 i->write32(i->ctx,vdma+0xa4u,STRIDE);
 i->write32(i->ctx,vdma+0xa0u,HEIGHT);
 return SNES_CAPTURE_OK;
}
int snes_capture_arm(snes_capture_poll *p,const snes_capture_io *i,uint32_t regs) {
 uint32_t st;
 if(!p || !valid(i)) return SNES_CAPTURE_INVALID;
 st=i->read32(i->ctx,regs+STATUS);
 if(st & FAULT) return SNES_CAPTURE_FAULT;
 if(st & (SEEN|FRAME|ABORT)) return SNES_CAPTURE_INVALID;
 /* VDMA setup, IRQ clear and buffer ownership are caller preconditions. */
 p->release_sent=0;i->write32(i->ctx,regs+CTRL,ARM);return SNES_CAPTURE_OK;
}
int snes_capture_step(snes_capture_poll *p,const snes_capture_io *i,uint32_t regs,uint32_t vdma) {
 uint32_t s,v,c;
 if(!p || !valid(i)) return SNES_CAPTURE_INVALID;
 s=i->read32(i->ctx,regs+STATUS);v=i->read32(i->ctx,vdma+S2MM_STATUS);
 if((s & FAULT) || (v & VDMA_ERRORS)) return SNES_CAPTURE_FAULT;
 if(s & ABORT) return SNES_CAPTURE_ABORTED; /* no unsafe implicit reset */
 if(p->release_sent && !(s & FRAME)) {i->write32(i->ctx,regs+CTRL,0);return SNES_CAPTURE_OK;}
 c=i->read32(i->ctx,regs+CTRL);
 if((c & ARM) && (s & SEEN)) i->write32(i->ctx,regs+CTRL,0);
 if((s & FRAME) && (v & (VDMA_HALTED|VDMA_FRAME_IRQ))==(VDMA_HALTED|VDMA_FRAME_IRQ)) {
  i->write32(i->ctx,regs+CTRL,RELEASE|FRAME_DONE);
  p->release_sent=1;return SNES_CAPTURE_PENDING;
 }
 return SNES_CAPTURE_PENDING; /* caller enforces its own deadline */
}
