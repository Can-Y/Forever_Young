#include "sms_linux_recover.h"
enum {DISPLAY=0x43000000, CAP=0x43c30000, DMA=0x43010000, MB=0x43c20000};
static int valid(sms_linux_recovery *r){
 uint32_t e=0;
 sms_linux_video *v=r->video;
 return v&&v->epoch==r->epoch&&v->owner(v->ctx,&e)==1&&e==r->epoch;
}
static int fail(sms_linux_recovery *r){if(r)r->failed=1;return -1;}
int sms_linux_recover_begin(sms_linux_recovery *r,sms_linux_video *v,unsigned budget){
 if(!r||r->step||r->failed||!budget||!v||!v->epoch||!v->owner||
    v->backend.capture_regs!=CAP||v->backend.io.base!=DMA||v->backend.mailbox_regs!=MB||
    !v->backend.io.read32||!v->backend.io.write32)return fail(r);
 r->epoch=v->epoch;r->video=v;r->remaining=budget;
 v->failed=1;
 if(!valid(r))return fail(r);
 r->step=1;return 0;
}
static unsigned readreg(sms_linux_recovery *r,unsigned a){
 sms_vdma_io *io=&r->video->backend.io;
 if(r->failed||!valid(r)){fail(r);return ~0u;}
 return io->read32(io->ctx,a);
}
static int command(sms_linux_recovery *r,unsigned a,unsigned x){
 sms_vdma_io *io=&r->video->backend.io;
 if(r->failed||!valid(r))return fail(r);
 io->write32(io->ctx,a,x);
 return valid(r)?0:fail(r);
}
int sms_linux_recover_step(sms_linux_recovery *r){
 if(!r||!r->step||r->failed||r->done||!valid(r)||!r->remaining--)return fail(r);
 unsigned status=readreg(r,CAP+20),phase=status&7;
 if((status&32)||phase==7)return fail(r);
 if(phase==1){
  if(r->step>2)return fail(r);
  if(!(status&8))return 0;
  unsigned fence=readreg(r,CAP+16);
  if(fence&&fence!=3&&fence!=7)return fail(r);
  if(r->step==1){
   r->step=2;
   if(command(r,DISPLAY,4))return -1;
   r->reset_capture=!fence;
   return fence?0:command(r,DMA+48,4);
  }
  if(readreg(r,DISPLAY)&4)return r->failed?-1:0;
  unsigned d=readreg(r,DISPLAY+4);
  if(d&0xff0)return fail(r);
  if(!(d&1))return 0;
  if(!fence){
   if(!r->reset_capture)return fail(r);
   if(readreg(r,DMA+48)&4)return r->failed?-1:0;
   d=readreg(r,DMA+52);
   if(d&0xff0)return fail(r);
   if(!(d&1))return 0;
   r->reset_capture=0;
   return command(r,CAP+16,3);
  }
  unsigned diag=readreg(r,CAP+12);
  if(diag&42)return fail(r);
  if((diag&5)!=5)return 0;
  if(fence==3)return command(r,CAP+16,7);
  if(!(diag&16)||!(status&64))return 0;
  r->step=3;
  return command(r,CAP+20,1);
 }
 /* Only the always-live capture registers are accessible in phases 2..6. */
 if(phase==2&&r->step==3){
  if((status&0x3d8)!=0x3d8)return 0;
  sms_linux_video *v=r->video;
  if(!valid(r)||v->slot!=v->backend.frame||
     (v->slot!=0xe800000&&v->slot!=0xe840000))return fail(r);
  v->discarded=1;v->slot=v->backend.frame=0;
  r->step=4;
  return command(r,CAP+20,2);
 }
 if(r->step==4&&(phase==3||phase==4))return 0;
 if(r->step==4&&phase==5){
  if((status&0x7d0)!=0x3d0)return 0;
  r->step=5;
  return command(r,CAP+20,4);
 }
 if(r->step==5&&phase==6)return 0;
 if(r->step==5&&!phase){
  if((status&0x700)||readreg(r,CAP+16)||(readreg(r,MB+56)&11)!=8||!valid(r))return fail(r);
  r->done=1;return 1;
 }
 return fail(r);
}
