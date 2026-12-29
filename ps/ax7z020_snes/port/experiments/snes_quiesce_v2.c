#include "snes_quiesce_v2.h"
#include <string.h>
enum {Q_WAIT=1,Q_DISCARD=2,Q_ABORT=3,Q_DISPLAY=4,Q_DONE=5,Q_FAULT=6,Q_CAPTURE=7};
enum {CORE=1u,VIDEO=2u,CONTROL=4u,CART=8u,ACTIVE=16u,ABORT=32u,FRAME=64u,SEEN=128u,FAULT=256u,PLATFORM_FAULT=512u,ACK_REJECTED=1024u,DISPLAY_SAFE=2048u};
static int valid(const snes_capture_io *i){return i&&i->read32&&i->write32;}
void snes_quiesce_v2_fail(snes_quiesce_v2 *q){if(q)q->phase=Q_FAULT;}
int snes_quiesce_v2_start(snes_quiesce_v2 *q,const snes_capture_io *io,uint32_t regs,uint32_t capture,void *ctx,int (*discard)(void *),int (*display)(void *),int (*capture_drain)(void *)){
 if(!q||q->phase!=0||!valid(io)||!discard||!display||!capture_drain)return -1;
 if(io->read32(io->ctx,regs+8u)!=0x534e0003u)return -1;
 if(io->read32(io->ctx,regs)&1u)return -1;
 if(io->read32(io->ctx,regs+4u)&(FAULT|PLATFORM_FAULT|ACK_REJECTED))return -1;
 memset(q,0,sizeof(*q));q->ctx=ctx;q->discard=discard;q->display_drain=display;q->capture_drain=capture_drain;q->phase=Q_WAIT;
 /* A frozen channel predating this request cannot attest this stop. */
 if(io->read32(io->ctx,capture+8u)==0x534e4303u && (io->read32(io->ctx,capture+4u)&128u))return -1;
 io->write32(io->ctx,capture,0);
 io->write32(io->ctx,regs,1);return 0;
}
int snes_quiesce_v2_start_bounded(snes_quiesce_v2 *q,const snes_capture_io *io,uint32_t regs,uint32_t capture,void *ctx,int (*discard)(void *),int (*display)(void *),int (*capture_drain)(void *),unsigned budget){
 int r;if(!budget)return -1;r=snes_quiesce_v2_start(q,io,regs,capture,ctx,discard,display,capture_drain);if(!r)q->budget=budget;return r;
}
static int step(snes_quiesce_v2 *q,const snes_capture_io *io,uint32_t regs,uint32_t capture,uint32_t vdma){
 uint32_t s;int r;if(!q||!valid(io)||q->phase==Q_FAULT)return -1;
 if((io->read32(io->ctx,regs)&1u)==0){q->phase=Q_FAULT;return -1;}
 s=io->read32(io->ctx,regs+4u);if(s&(FAULT|PLATFORM_FAULT|ACK_REJECTED)){q->phase=Q_FAULT;return -1;}
 if(q->phase==Q_WAIT){
  if(s&ABORT){if(q->frame_release_sent){q->phase=Q_FAULT;return -1;}q->phase=Q_DISCARD;return 1;}
  if((s&FRAME)||q->frame_release_sent){
   uint32_t cs=io->read32(io->ctx,capture+4u),vs=io->read32(io->ctx,vdma+0x34u);
   uint32_t abi=io->read32(io->ctx,capture+8u);
   if((abi!=0x534e4302u&&abi!=0x534e4303u) || !(cs&0x100u)||(cs&0x54u)||(vs&0xff0u)){q->phase=Q_FAULT;return -1;}
   if(q->frame_release_sent){
    if(!(cs&0x20u)||(vs&0x1001u)!=0x1001u){q->phase=Q_FAULT;return -1;}
    if(!(cs&2u)){io->write32(io->ctx,capture,0);q->frame_release_sent=0;}return 1;
   }
   if((cs&2u)&&(cs&0x20u)&&(vs&0x1001u)==0x1001u){io->write32(io->ctx,capture,0x0au);q->frame_release_sent=1;}
   return 1;
  }
  if((s&(CORE|VIDEO|CONTROL|CART))==(CORE|VIDEO|CONTROL|CART) && !(s&(ACTIVE|FRAME|SEEN))){q->phase=Q_CAPTURE;return 1;}
  return 1;
 }
 if(q->phase==Q_DISCARD){
  r=q->discard(q->ctx);if(r>0)return 1;if(r<0 || snes_capture_abort_v2_start(&q->abort,io,capture,vdma,1)!=0){q->phase=Q_FAULT;return -1;}
  q->phase=Q_ABORT;return 1;
 }
 if(q->phase==Q_ABORT){
  r=snes_capture_abort_v2_step(&q->abort,io,capture,vdma);if(r>0)return 1;if(r<0){q->phase=Q_FAULT;return -1;}
  q->phase=Q_WAIT;return 1;
 }
 if(q->phase==Q_CAPTURE){
  r=q->capture_drain(q->ctx);if(r>0)return 1;if(r<0){q->phase=Q_FAULT;return -1;}
  s=io->read32(io->ctx,regs+4u);
  if(!(io->read32(io->ctx,regs)&1u) || (s&(CORE|VIDEO|CONTROL|CART))!=(CORE|VIDEO|CONTROL|CART) || (s&(ACTIVE|ABORT|FRAME|SEEN|FAULT|PLATFORM_FAULT|ACK_REJECTED))){q->phase=Q_FAULT;return -1;}
  q->phase=Q_DISPLAY;return 1;
 }
 if(q->phase==Q_DISPLAY || q->phase==Q_DONE){
  r=q->capture_drain(q->ctx);if(r!=0){q->phase=Q_FAULT;return -1;}
  if((s&(CORE|VIDEO|CONTROL|CART))!=(CORE|VIDEO|CONTROL|CART) || (s&(ACTIVE|ABORT|FRAME|SEEN))){q->phase=Q_FAULT;return -1;}
  r=q->display_drain(q->ctx);
  if(r<0 || (q->phase==Q_DONE && r!=0)){q->phase=Q_FAULT;return -1;}
  if(r>0)return 1;
  /* The display mailbox can take multiple transactions. Revalidate S2MM
   * after it completes, before accepting the combined snapshot. */
  if(q->capture_drain(q->ctx)!=0){q->phase=Q_FAULT;return -1;}
  s=io->read32(io->ctx,regs+4u);
  if(!(io->read32(io->ctx,regs)&1u) || (s&(CORE|VIDEO|CONTROL|CART))!=(CORE|VIDEO|CONTROL|CART) || (s&(ACTIVE|ABORT|FRAME|SEEN|FAULT|PLATFORM_FAULT|ACK_REJECTED))){q->phase=Q_FAULT;return -1;}
  if(!(s&DISPLAY_SAFE)){if(q->phase==Q_DONE){q->phase=Q_FAULT;return -1;}return 1;}
  q->phase=Q_DONE;return 0;
 }
 q->phase=Q_FAULT;return -1;
}
int snes_quiesce_v2_step(snes_quiesce_v2 *q,const snes_capture_io *io,uint32_t regs,uint32_t capture,uint32_t vdma){
 int r;if(!q)return -1;if(q->budget&&q->phase!=Q_DONE&&q->phase!=Q_FAULT&&++q->polls>=q->budget){q->phase=Q_FAULT;return -1;}
 r=step(q,io,regs,capture,vdma);return r;
}
