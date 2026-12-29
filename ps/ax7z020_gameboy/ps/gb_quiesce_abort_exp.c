#include "gb_quiesce_abort_exp.h"
int gb_quiesce_abort_finish_exp(gb_quiesce_abort_exp *p,const gb_capture_io *io,uint32_t c,int quiesce_done){
 unsigned s,w;
 if(!p||!io||!io->read32||!io->write32)return GB_CAPTURE_INVALID;
 if(p->phase==3)return GB_CAPTURE_FAULT;
 if(p->phase==5)return GB_CAPTURE_OK;
 if(p->phase!=2 || quiesce_done!=1)return GB_CAPTURE_PENDING;
 s=io->read32(io->ctx,c+4);w=io->read32(io->ctx,c+8);
 if((s&16u)||(w&3u)!=1u){p->phase=3;return GB_CAPTURE_FAULT;}
 if(s&4u)return GB_CAPTURE_PENDING;
 io->write32(io->ctx,c,0);p->phase=5;return GB_CAPTURE_OK;
}
int gb_quiesce_abort_step_exp(gb_quiesce_abort_exp *p,const gb_capture_io *io,uint32_t c,uint32_t d,int discarded){
 unsigned s,w,v;int rc;
 if(!p||!io||!io->read32||!io->write32)return GB_CAPTURE_INVALID;
 if(p->phase==5)return GB_CAPTURE_OK;
 if(p->phase==3)return GB_CAPTURE_FAULT;
 s=io->read32(io->ctx,c+4);w=io->read32(io->ctx,c+8);v=io->read32(io->ctx,d+0x34);
 if((s&16u)||(w&2u)||(v&0xff0u)){p->phase=3;return GB_CAPTURE_FAULT;}
 if(p->phase==2){if(discarded!=1 || (w&3u)!=1u){p->phase=3;return GB_CAPTURE_FAULT;}return GB_CAPTURE_OK;}
 if(p->phase==0){
  if(discarded!=1 || !(s&4u) || (s&8u) || !(v&1u) || (w&3u)!=1u){p->stable=0;return GB_CAPTURE_PENDING;}
  if(p->stable<16)p->stable++;
  if(p->stable<16)return GB_CAPTURE_PENDING;
  rc=gb_capture_abort_start(&p->abort,io,c,d,1,1);
  if(rc!=GB_CAPTURE_OK){p->phase=3;return GB_CAPTURE_FAULT;}
  p->phase=1;return GB_CAPTURE_PENDING;
 }
 if(p->phase==1){
  if(discarded!=1 || (w&3u)!=1u){p->phase=3;return GB_CAPTURE_FAULT;}
  if(!(s&4u)){p->phase=3;return GB_CAPTURE_FAULT;}
  if(io->read32(io->ctx,d+0x30)&4u)return GB_CAPTURE_PENDING;
  if(!(v&1u))return GB_CAPTURE_PENDING;
  io->write32(io->ctx,c,0x74u);p->phase=4;return GB_CAPTURE_PENDING;
 }
 if(p->phase==4){
  if(discarded!=1 || (w&3u)!=1u){p->phase=3;return GB_CAPTURE_FAULT;}
  if(s&4u)return GB_CAPTURE_PENDING;
  p->phase=2;return GB_CAPTURE_OK;
 }
 return GB_CAPTURE_INVALID;
}
