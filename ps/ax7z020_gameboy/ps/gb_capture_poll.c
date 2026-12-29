#include "gb_capture_poll.h"
enum { CTRL=0, STATUS=4, ARM=1u, RELEASE=2u, FRAME_DONE=8u,
       SEEN=1u, FRAME=2u, ABORT=4u, FAULT=16u,
       S2MM_STATUS=0x34u, VDMA_HALTED=1u, VDMA_FRAME_IRQ=0x1000u,
       VDMA_ERRORS=0x0ff0u };
static int valid(const gb_capture_io *i) { return i && i->read32 && i->write32; }
int gb_capture_reset_begin(const gb_capture_io *i,uint32_t vdma,int writes_drained) {
 if(!valid(i))return GB_CAPTURE_INVALID;
 if(writes_drained!=1)return GB_CAPTURE_FAULT;
 i->write32(i->ctx,vdma+0x30u,4u);return GB_CAPTURE_OK;
}
int gb_capture_reset_poll(const gb_capture_io *i,uint32_t vdma) {
 if(!valid(i))return GB_CAPTURE_INVALID;
 return (i->read32(i->ctx,vdma+0x30u)&4u) ? GB_CAPTURE_PENDING : GB_CAPTURE_OK;
}
int gb_capture_prepare(const gb_capture_io *i,uint32_t vdma,uint32_t addr,uint32_t begin,uint32_t end) {
 uint32_t st;
 enum { STRIDE=480, HEIGHT=144, BYTES=STRIDE*HEIGHT };
 if(!valid(i) || (addr&7u) || begin>=end || addr<begin || addr>end || end-addr<BYTES) return GB_CAPTURE_INVALID;
 st=i->read32(i->ctx,vdma+S2MM_STATUS);
 if(!(st&VDMA_HALTED) || (st&VDMA_ERRORS) || (i->read32(i->ctx,vdma+0x30u)&4u)) return GB_CAPTURE_FAULT;
 /* One-frame stop: stale IRQ must not be mistaken for this frame. */
 i->write32(i->ctx,vdma+0x34u,0x7000u);
 i->write32(i->ctx,vdma+0x30u,0x00011011u);
 i->write32(i->ctx,vdma+0xacu,addr);
 i->write32(i->ctx,vdma+0xa8u,STRIDE);
 i->write32(i->ctx,vdma+0xa4u,STRIDE);
 i->write32(i->ctx,vdma+0xa0u,HEIGHT);
 return GB_CAPTURE_OK;
}
int gb_capture_arm(gb_capture_poll *p,const gb_capture_io *i,uint32_t regs) {
 uint32_t st;
 if(!p || !valid(i)) return GB_CAPTURE_INVALID;
 st=i->read32(i->ctx,regs+STATUS);
 if(st & FAULT) return GB_CAPTURE_FAULT;
 if(st & (SEEN|FRAME|ABORT)) return GB_CAPTURE_INVALID;
 /* VDMA setup, IRQ clear and buffer ownership are caller preconditions. */
 p->release_sent=0;i->write32(i->ctx,regs+CTRL,ARM);return GB_CAPTURE_OK;
}
int gb_capture_step(gb_capture_poll *p,const gb_capture_io *i,uint32_t regs,uint32_t vdma) {
 uint32_t s,v,c;
 if(!p || !valid(i)) return GB_CAPTURE_INVALID;
 s=i->read32(i->ctx,regs+STATUS);v=i->read32(i->ctx,vdma+S2MM_STATUS);
 if((s & FAULT) || (v & VDMA_ERRORS)) return GB_CAPTURE_FAULT;
 if(s & ABORT) return GB_CAPTURE_ABORTED; /* no unsafe implicit reset */
 if(p->release_sent && !(s & FRAME)) {i->write32(i->ctx,regs+CTRL,0);return GB_CAPTURE_OK;}
 c=i->read32(i->ctx,regs+CTRL);
 if((c & ARM) && (s & SEEN)) i->write32(i->ctx,regs+CTRL,0);
 if((s & FRAME) && (v & (VDMA_HALTED|VDMA_FRAME_IRQ))==(VDMA_HALTED|VDMA_FRAME_IRQ)) {
  i->write32(i->ctx,regs+CTRL,RELEASE|FRAME_DONE);
  p->release_sent=1;return GB_CAPTURE_PENDING;
 }
 return GB_CAPTURE_PENDING; /* caller enforces its own deadline */
}

