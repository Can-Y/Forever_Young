#include "gb_capture_abort.h"
enum {A_RESET=1,A_RELEASE=2,A_DONE=3,A_FAULT=4};
enum {STATUS=4,ABORT=4u,FAULT=16u,HALTED=1u,ERRORS=0x0ff0u,
      RELEASE=4u,RESET_DONE=16u,STOPPED=32u,DISCARDED=64u};
static int valid(const gb_capture_io *io){return io&&io->read32&&io->write32;}
int gb_capture_abort_start(gb_capture_abort *a,const gb_capture_io *io,uint32_t regs,uint32_t vdma,int discarded,int writes_drained){
 uint32_t s;if(!a||!valid(io)||discarded!=1||writes_drained!=1 || (a->phase!=0 && a->phase!=A_DONE))return GB_CAPTURE_INVALID;
 s=io->read32(io->ctx,regs+STATUS);if(s&FAULT){a->phase=A_FAULT;return GB_CAPTURE_FAULT;}
 if(!(s&ABORT))return GB_CAPTURE_INVALID;
 if(!(io->read32(io->ctx,vdma+0x34u)&HALTED))return GB_CAPTURE_INVALID;
 a->phase=A_RESET;io->write32(io->ctx,regs,0);io->write32(io->ctx,vdma+0x30u,4u);return GB_CAPTURE_OK;
}
int gb_capture_abort_step(gb_capture_abort *a,const gb_capture_io *io,uint32_t regs,uint32_t vdma){
 uint32_t s,v,c;if(!a||!valid(io))return GB_CAPTURE_INVALID;
 if(a->phase==A_DONE)return GB_CAPTURE_OK;
 if(a->phase==A_FAULT)return GB_CAPTURE_FAULT;
 s=io->read32(io->ctx,regs+STATUS);if(s&FAULT){a->phase=A_FAULT;return GB_CAPTURE_FAULT;}
 if(a->phase==A_RESET){
  if(!(s&ABORT)){a->phase=A_FAULT;return GB_CAPTURE_FAULT;}
  c=io->read32(io->ctx,vdma+0x30u);v=io->read32(io->ctx,vdma+0x34u);
  if(c&4u)return GB_CAPTURE_PENDING;
  if(v&ERRORS){a->phase=A_FAULT;return GB_CAPTURE_FAULT;}
  if(!(v&HALTED))return GB_CAPTURE_PENDING;
  io->write32(io->ctx,regs,RELEASE|RESET_DONE|STOPPED|DISCARDED);a->phase=A_RELEASE;return GB_CAPTURE_PENDING;
 }
 if(a->phase==A_RELEASE){
  if(s&ABORT)return GB_CAPTURE_PENDING;
  io->write32(io->ctx,regs,0);a->phase=A_DONE;return GB_CAPTURE_OK;
 }
 return GB_CAPTURE_INVALID;
}
