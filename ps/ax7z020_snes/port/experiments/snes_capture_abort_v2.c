#include "snes_capture_abort_v2.h"
enum {A_HALT=1,A_FREEZE=2,A_RESET=3,A_RELEASE=4,A_DONE=5,A_FAULT=6};
enum {ABORT=4u,FAULT=16u,WRITE_IDLE=32u,WRITE_FAULT=64u,FROZEN=128u,HEALTH=256u,
      HALTED=1u,ERRORS=0x0ff0u,STOPPED=32u,RESET=4u,RESET_DONE=16u,DISCARDED=64u,RELEASE=4u};
static int valid(const snes_capture_io *io){return io&&io->read32&&io->write32;}
static int fail(snes_capture_abort_v2 *a){a->phase=A_FAULT;return SNES_CAPTURE_FAULT;}
int snes_capture_abort_v2_start(snes_capture_abort_v2 *a,const snes_capture_io *io,uint32_t regs,uint32_t vdma,int discarded){
 uint32_t s,c;if(!a||a->phase||!valid(io)||!discarded || regs>UINT32_MAX-8u || vdma>UINT32_MAX-0x34u)return SNES_CAPTURE_INVALID;
 uint32_t abi=io->read32(io->ctx,regs+8u);
 if(abi!=0x534e4302u && abi!=0x534e4303u)return SNES_CAPTURE_INVALID;
 a->terminal=abi==0x534e4303u;
 s=io->read32(io->ctx,regs+4u);c=io->read32(io->ctx,vdma+0x30u);
 if(!(s&ABORT) || !(s&HEALTH) || (s&(FAULT|WRITE_FAULT|FROZEN)) || (c&RESET))return SNES_CAPTURE_INVALID;
 io->write32(io->ctx,regs,0);io->write32(io->ctx,vdma+0x30u,c&~1u);a->phase=A_HALT;return SNES_CAPTURE_OK;
}
int snes_capture_abort_v2_step(snes_capture_abort_v2 *a,const snes_capture_io *io,uint32_t regs,uint32_t vdma){
 uint32_t s,v,c;if(!a||!valid(io)||!a->phase||a->phase==A_FAULT)return SNES_CAPTURE_INVALID;
 s=io->read32(io->ctx,regs+4u);v=io->read32(io->ctx,vdma+0x34u);c=io->read32(io->ctx,vdma+0x30u);
 if(!(s&HEALTH)||(s&(FAULT|WRITE_FAULT))||(v&ERRORS))return fail(a);
 if((c&1u)||((c&RESET)&&a->phase!=A_RESET))return fail(a);
 if(a->phase==A_HALT){
  if(!(s&ABORT)||(c&RESET))return fail(a);
  if(!(v&HALTED)||!(s&WRITE_IDLE))return SNES_CAPTURE_PENDING;
  io->write32(io->ctx,regs,STOPPED);a->phase=A_FREEZE;return SNES_CAPTURE_PENDING;
 }
 if(a->phase==A_FREEZE){
  if(!(s&ABORT)||!(v&HALTED)||!(s&WRITE_IDLE)||io->read32(io->ctx,regs)!=STOPPED)return fail(a);
  if(!(s&FROZEN))return SNES_CAPTURE_PENDING;
  if(a->terminal){
   io->write32(io->ctx,regs,RELEASE|STOPPED|DISCARDED);
   a->phase=A_RELEASE;return SNES_CAPTURE_PENDING;
  }
  io->write32(io->ctx,vdma+0x30u,RESET);a->phase=A_RESET;return SNES_CAPTURE_PENDING;
 }
 if(!(v&HALTED)||!(s&WRITE_IDLE)||!(s&FROZEN))return fail(a);
 if(a->phase==A_RESET){
  if(!(s&ABORT))return fail(a);
  if(c&RESET)return SNES_CAPTURE_PENDING;
  io->write32(io->ctx,regs,RELEASE|RESET_DONE|STOPPED|DISCARDED);a->phase=A_RELEASE;return SNES_CAPTURE_PENDING;
 }
 if(a->phase==A_RELEASE){
  if(s&ABORT)return SNES_CAPTURE_PENDING;
  io->write32(io->ctx,regs,STOPPED);a->phase=A_DONE;return SNES_CAPTURE_OK;
 }
 if(a->phase==A_DONE)return (s&ABORT)?fail(a):SNES_CAPTURE_OK;
 return fail(a);
}
