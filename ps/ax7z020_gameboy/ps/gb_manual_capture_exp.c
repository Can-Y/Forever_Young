#include "gb_manual_capture_exp.h"
int gb_manual_capture_step_exp(gb_manual_capture_exp *p,const gb_capture_io *i,uint32_t c,uint32_t d,uint32_t b,uint32_t lo,uint32_t hi,int discard){
 unsigned s,v,w;gb_capture_poll tmp;
 if(!p||!i||!i->read32||!i->write32||p->phase>6)return GB_CAPTURE_INVALID;
 s=i->read32(i->ctx,c+4);v=i->read32(i->ctx,d+0x34);w=i->read32(i->ctx,c+8);
 if((s&20u)||(v&0xff0u)||(w&2u)){p->phase=7;return GB_CAPTURE_FAULT;}
 switch(p->phase){
 case 0:
  if((i->read32(i->ctx,c)&1u)&&(s&1u))i->write32(i->ctx,c,0);
  if(!(s&2u)||!(v&0x1000u)||(w&3u)!=1u){p->stable=0;return GB_CAPTURE_PENDING;}
  if(p->stable<16)p->stable++;
  if(p->stable<16)return GB_CAPTURE_PENDING;
  if(!(v&1u)){i->write32(i->ctx,d+0x30,0x11000u);p->phase=1;return GB_CAPTURE_PENDING;}
  if(discard)return GB_CAPTURE_PENDING;
  p->phase=5;return GB_CAPTURE_OK;
 case 1:
  if(!(s&2u)||(w&3u)!=1u||!(v&0x1000u)){p->phase=7;return GB_CAPTURE_FAULT;}
  if(!(v&1u)||discard)return GB_CAPTURE_PENDING;
  p->phase=5;return GB_CAPTURE_OK;
 case 5:
  if(!(s&2u)||(v&0x1001u)!=0x1001u||(w&3u)!=1u){p->stable=0;p->phase=0;return GB_CAPTURE_PENDING;}
  if(!discard)return GB_CAPTURE_OK;
  i->write32(i->ctx,c,10u);p->phase=2;return GB_CAPTURE_PENDING;
 case 2:
  if(s&2u)return GB_CAPTURE_PENDING;
  i->write32(i->ctx,c,0);p->phase=3;return GB_CAPTURE_PENDING;
 case 3:
  if(s&1u)return GB_CAPTURE_PENDING;
  if((b&7u)||lo>=hi||b<lo||b>hi||hi-b<69120u||!(v&1u)||(i->read32(i->ctx,d+0x30)&4u)){p->phase=7;return GB_CAPTURE_FAULT;}
  i->write32(i->ctx,d+0x34,0x7000u);i->write32(i->ctx,d+0x30,0x11001u);
  i->write32(i->ctx,d+0xac,b);i->write32(i->ctx,d+0xa8,480);i->write32(i->ctx,d+0xa4,480);i->write32(i->ctx,d+0xa0,144);
  p->phase=4;return GB_CAPTURE_PENDING;
 case 4:
  if(gb_capture_arm(&tmp,i,c)!=GB_CAPTURE_OK){p->phase=7;return GB_CAPTURE_FAULT;}
  p->phase=6;return GB_CAPTURE_PENDING;
 case 6:
  if(!(s&1u))return GB_CAPTURE_PENDING;
  i->write32(i->ctx,c,0);p->stable=0;p->phase=0;return GB_CAPTURE_PENDING;
 }
 return GB_CAPTURE_INVALID;
}
