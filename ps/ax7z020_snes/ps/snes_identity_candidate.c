#include "snes_identity_candidate.h"
#include <string.h>
enum {LOW_WRITE,LOW_WAIT,HIGH_WRITE,HIGH_WAIT,CORE_READ,ABI_READ,HB_WAIT,RETIRE_WRITE,RETIRE_WAIT,DONE,FAULT};
static int valid(snes_identity_probe *p){uint32_t g=0;return p->io.safe(p->io.ctx,&g)==1 && g && g==p->generation;}
static int fail(snes_identity_probe *p){p->phase=FAULT;return -1;}
int snes_identity_init(snes_identity_probe *p,const snes_identity_io *io,unsigned budget){uint32_t g=0;
 if(!p||!io||!io->safe||!io->read||!io->write||!budget)return -1;
 memset(p,0,sizeof(*p));p->io=*io;p->budget=budget;p->phase=FAULT;
 if(io->safe(io->ctx,&g)!=1 || !g)return -1;
 p->generation=g;p->phase=LOW_WRITE;return 0;
}
int snes_identity_step(snes_identity_probe *p){uint32_t x=0;int r;
 if(!p || p->phase==FAULT)return -1;
 if(!valid(p))return fail(p);
 if(p->phase==DONE)return 0;
 if(p->elapsed++>=p->budget)return fail(p);
 switch(p->phase){
 case LOW_WRITE:case HIGH_WRITE:case RETIRE_WRITE:
  r=p->io.write(p->io.ctx,0x10,p->phase==HIGH_WRITE?1:0);
  if(r || !valid(p))return fail(p);
  p->phase=p->phase==LOW_WRITE?LOW_WAIT:p->phase==HIGH_WRITE?HIGH_WAIT:RETIRE_WAIT;break;
 case LOW_WAIT:case HIGH_WAIT:case HB_WAIT:case RETIRE_WAIT:
  r=p->io.read(p->io.ctx,0x10,&x);
  if(r || !valid(p))return fail(p);
  if(p->phase==LOW_WAIT && !(x&3))p->phase=HIGH_WRITE;
  else if(p->phase==HIGH_WAIT && (x&3)==3){p->heartbeat=(x>>2)&1;p->phase=CORE_READ;}
  else if(p->phase==HB_WAIT){if((x&3)!=3)return fail(p);if(((x>>2)&1)!=p->heartbeat)p->phase=RETIRE_WRITE;}
  else if(p->phase==RETIRE_WAIT && !(x&3)){p->phase=DONE;return 0;}
  break;
 case CORE_READ:case ABI_READ:
  r=p->io.read(p->io.ctx,p->phase==CORE_READ?0x14:0x18,&x);
  if(r || !valid(p))return fail(p);
  if(p->phase==CORE_READ){p->core=x;if(x!=0x534e4553u)return fail(p);p->phase=ABI_READ;}
  else {p->abi=x;if(x!=0x47420001u)return fail(p);p->phase=HB_WAIT;}
  break;
 default:return fail(p);
 }
 return 1;
}
