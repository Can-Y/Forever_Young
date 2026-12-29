#include "neo_vdma_quiesce.h"
#define MM2S_STATUS 0x43c10004u
#define S2MM_STATUS 0x43c10034u
#define MONITOR_STATUS 0x41250000u
#define ERROR_BITS 0x0000c9f0u
static int safe(const struct neo_vdma_quiesce_io *io) {
 return io->lease(io->context)==1 && io->source_stopped(io->context)==1;
}
int neo_vdma_quiesce_check(const struct neo_vdma_quiesce_io *io) {
 unsigned i; int settled;
 uint32_t rd,wr,obs;
 if(!io || !io->read || !io->lease || !io->source_stopped || !io->settled || !safe(io)) return -1;
 settled=io->settled(io->context);
 if(!safe(io) || settled<0 || settled>1) return -1;
 if(!settled) return 0;
 for(i=0;i<2;i++) {
  if(!safe(io) || io->read(io->context,MM2S_STATUS,&rd) || !safe(io) ||
     io->read(io->context,S2MM_STATUS,&wr) || !safe(io) ||
     io->read(io->context,MONITOR_STATUS,&obs) || !safe(io)) return -1;
  if((rd&ERROR_BITS) || (wr&ERROR_BITS) || (obs&0xfffffffcu)!=0x4e560000u || (obs&2u)) return -1;
  if(!(rd&1u) || !(wr&1u) || !(obs&1u)) return 0;
 }
 return safe(io)?1:-1;
}
