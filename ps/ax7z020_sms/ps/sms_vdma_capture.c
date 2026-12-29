#include "sms_vdma_capture.h"
enum { CONTROL=0x30, STATUS=0x34, HALTED=1, FRAME_IRQ=0x1000, ERRORS=0xff0 };
static int valid(const sms_vdma_io *io) { return io && io->read32 && io->write32; }
int sms_vdma_prepare(const sms_vdma_io *io,uint32_t addr,uint32_t begin,uint32_t end) {
 return sms_vdma_prepare_format(io,addr,begin,end,0);
}
int sms_vdma_prepare_format(const sms_vdma_io *io,uint32_t addr,uint32_t begin,uint32_t end,unsigned md){
 uint32_t st;
 const uint32_t stride=md?960:768,height=md?224:192;
 if(md>1||!valid(io)||(addr&7)||begin>=end||addr<begin||addr>end||end-addr<stride*height)return -1;
 st=io->read32(io->ctx,io->base+STATUS);
 if(!(st&HALTED)||(st&ERRORS)||(io->read32(io->ctx,io->base+CONTROL)&4))return -1;
 io->write32(io->ctx,io->base+STATUS,0x7000);
 io->write32(io->ctx,io->base+CONTROL,0x11011);
 io->write32(io->ctx,io->base+0xac,addr);
 io->write32(io->ctx,io->base+0xa8,stride);
 io->write32(io->ctx,io->base+0xa4,stride);
 io->write32(io->ctx,io->base+0xa0,height);
 return 1;
}
int sms_vdma_frame_done(const sms_vdma_io *io) {
 uint32_t st;
 if(!valid(io))return -1;
 st=io->read32(io->ctx,io->base+STATUS);
 if(st&ERRORS)return -1;
 return (st&(HALTED|FRAME_IRQ))==(HALTED|FRAME_IRQ);
}
