#include "gb_smoke_frame_poll.h"
int gb_smoke_frame_step(gb_smoke_frame_poll *p,const gb_capture_io *io,uint32_t cap,uint32_t dma) {
 unsigned s,v,w,c;
 if(!p || !io || !io->read32 || !io->write32)return GB_CAPTURE_INVALID;
 s=io->read32(io->ctx,cap+4u);v=io->read32(io->ctx,dma+0x34u);w=io->read32(io->ctx,cap+8u);
 if((s&16u)||(v&0x0ff0u)||(w&2u))return GB_CAPTURE_FAULT;
 if(s&4u)return GB_CAPTURE_ABORTED;
 c=io->read32(io->ctx,cap);
 if((c&1u)&&(s&1u))io->write32(io->ctx,cap,0);
 if((s&2u)&&(v&0x1001u)==0x1001u&&(w&3u)==1u) {
  if(p->stable_idle<16u)p->stable_idle++;
  if(p->stable_idle==16u)return GB_CAPTURE_OK;
 } else p->stable_idle=0;
 return GB_CAPTURE_PENDING;
}
