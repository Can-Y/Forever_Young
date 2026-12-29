#include "snes_capture_poll_v2.h"
#include <stdint.h>
enum { VERSION=0x534e4302u, ARM=1u, RELEASE=2u, FRAME_DONE=8u,
 SEEN=1u, FRAME=2u, ABORT=4u, ACTIVE=8u, FAULTS=0x50u,
 IDLE=0x20u, HEALTH=0x100u, HALTED=1u, IRQ=0x1000u, ERRORS=0xff0u };
static int valid(const snes_capture_io *i,uint32_t regs) {
 return i && i->read32 && i->write32 && regs<=UINT32_MAX-8u;
}
static int state(const snes_capture_io *i,uint32_t regs,uint32_t *s) {
 uint32_t abi=i->read32(i->ctx,regs+8u);
 if(abi!=VERSION && abi!=0x534e4303u)return SNES_CAPTURE_INVALID;
 *s=i->read32(i->ctx,regs+4u);
 if((*s&(FAULTS|0x80u))||!(*s&HEALTH)||(i->read32(i->ctx,regs)&0x20u))return SNES_CAPTURE_FAULT;
 if(*s&ABORT)return SNES_CAPTURE_ABORTED;
 return SNES_CAPTURE_OK;
}
int snes_capture_arm_v2(snes_capture_poll *p,const snes_capture_io *i,uint32_t regs) {
 uint32_t s;int r;
 if(!p||!valid(i,regs))return SNES_CAPTURE_INVALID;
 r=state(i,regs,&s);if(r)return r;
 if(s&(SEEN|FRAME|ACTIVE))return SNES_CAPTURE_INVALID;
 if(!(s&IDLE))return SNES_CAPTURE_PENDING;
 p->release_sent=0;i->write32(i->ctx,regs,ARM);return SNES_CAPTURE_OK;
}
int snes_capture_step_v2(snes_capture_poll *p,const snes_capture_io *i,uint32_t regs,uint32_t vdma) {
 uint32_t s,v,c;int r;
 if(!p||!valid(i,regs)||vdma>UINT32_MAX-0x34u)return SNES_CAPTURE_INVALID;
 r=state(i,regs,&s);if(r)return r;
 v=i->read32(i->ctx,vdma+0x34u);if(v&ERRORS)return SNES_CAPTURE_FAULT;
 if(p->release_sent && !(s&FRAME)) {
  if(!(s&IDLE)||(v&(HALTED|IRQ))!=(HALTED|IRQ))return SNES_CAPTURE_FAULT;
  if(s&(SEEN|ACTIVE))return SNES_CAPTURE_PENDING;
  i->write32(i->ctx,regs,0);return SNES_CAPTURE_OK;
 }
 c=i->read32(i->ctx,regs);
 if((c&ARM)&&(s&SEEN))i->write32(i->ctx,regs,0);
 if(!p->release_sent && (s&FRAME) && (s&IDLE) &&
    (v&(HALTED|IRQ))==(HALTED|IRQ)) {
  i->write32(i->ctx,regs,RELEASE|FRAME_DONE);p->release_sent=1;
 }
 return SNES_CAPTURE_PENDING;
}
