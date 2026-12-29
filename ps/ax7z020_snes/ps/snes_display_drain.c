#include "snes_display_drain.h"
enum {D_STOP=1,D_HALTED=2,D_UNFENCE=3,D_EXIT=4,D_DONE=5,D_FAULT=6};
int snes_display_drain_init(snes_display_drain *d,const snes_capture_io *io,snes_mm2s_mailbox *m,uint32_t vdma){
 if(!d||d->phase||!io||!io->read32||!io->write32||!m||m->failed)return -1;
 d->io=*io;d->mailbox=m;d->vdma=vdma;d->phase=D_STOP;return 0;
}
int snes_display_drain_step(void *ctx){snes_display_drain *d=ctx;uint32_t status,control;int r;
 if(!d||!d->mailbox||d->phase==D_FAULT)return -1;
 if(d->mailbox->failed){d->phase=D_FAULT;return -1;}
 if((d->io.read32(d->io.ctx,0x43c40038u)&15u)!=10u){d->phase=D_FAULT;return -1;}
 control=d->io.read32(d->io.ctx,d->vdma);
 if((control&4u)||(d->phase!=D_STOP&&(control&1u))){d->phase=D_FAULT;return -1;}
 status=d->io.read32(d->io.ctx,d->vdma+4u);
 if(status&0x0ff0u){d->phase=D_FAULT;return -1;}
 switch(d->phase){
 case D_STOP:
  d->io.write32(d->io.ctx,d->vdma,control&~1u);d->phase=D_HALTED;return 1;
 case D_HALTED:if(!(status&1u))return 1;d->phase=D_UNFENCE;return 1;
 case D_UNFENCE:
  if(!(status&1u)){d->phase=D_FAULT;return -1;}
  r=snes_mm2s_mailbox_prepare(d->mailbox,d->mailbox->frame[0]);if(r==0)return 1;if(r<0){d->phase=D_FAULT;return -1;}
  d->phase=D_EXIT;return 1;
 case D_EXIT:
  if(!(status&1u)){d->phase=D_FAULT;return -1;}
  r=snes_mm2s_mailbox_exit(d->mailbox);if(r==0)return 1;if(r<0){d->phase=D_FAULT;return -1;}
  d->phase=D_DONE;return 0;
 case D_DONE:if(status&1u)return 0;d->phase=D_FAULT;return -1;
 default:d->phase=D_FAULT;return -1;
 }
}
