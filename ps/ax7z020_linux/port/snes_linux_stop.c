#define _POSIX_C_SOURCE 200809L
#include "snes_linux_stop.h"
#include <time.h>

static uint64_t millis(void){
 struct timespec t;
 if(clock_gettime(CLOCK_MONOTONIC,&t))return UINT64_MAX;
 return (uint64_t)t.tv_sec*1000+t.tv_nsec/1000000;
}
static int fail(struct snes_linux_stop *s){s->failed=1;return -1;}
static int guard(void *ctx,uint32_t *epoch){
 struct snes_linux_stop *s=ctx;
 if(s->failed||!s->epoch||(!s->done&&millis()>=s->deadline)||
    s->io.owner(s->io.ctx,epoch)!=1||*epoch!=s->epoch){fail(s);return 0;}
 return 1;
}
static volatile uint32_t *reg_at(struct snes_linux_stop *s,uint32_t addr){
 uint32_t epoch;
 if((addr&3)||!guard(s,&epoch))return NULL;
 unsigned i=(addr&255)/4;
 switch(addr&~255u){
 case 0x43c50000:return s->io.quiesce+i;
 case 0x43c30000:return s->io.capture+i;
 case 0x43010000:return s->io.s2mm+i;
 case 0x43000000:return s->io.mm2s+i;
 case 0x43c40000:return s->io.mailbox+i;
 default:return NULL;
 }
}
static int rd(void *ctx,uint32_t a,uint32_t *v){
 volatile uint32_t *p=reg_at(ctx,a);uint32_t e;
 if(!p)return fail(ctx);
 __sync_synchronize();*v=*p;__sync_synchronize();
 return guard(ctx,&e)?0:-1;
}
static int wr(void *ctx,uint32_t a,uint32_t v){
 volatile uint32_t *p=reg_at(ctx,a);uint32_t e;
 if(!p||((a==0x43010030||a==0x43000000)&&(v&5)))return fail(ctx);
 __sync_synchronize();*p=v;__sync_synchronize();
 return guard(ctx,&e)?0:-1;
}
static int mr(void *ctx,unsigned off,unsigned *v){return off<256?rd(ctx,0x43c40000+off,v):-1;}
static int mw(void *ctx,unsigned off,unsigned v){return off<256?wr(ctx,0x43c40000+off,v):-1;}
/* A terminal abort may overtake FRAME_DONE. This only admits a drain
 * attempt. PCAP still requires the full stop proof for the current epoch. */
int snes_linux_release_aborted(const struct snes_linux_io *io){
 uint32_t epoch,end;
 if(!io||!io->owner||io->owner(io->ctx,&epoch)!=1||!epoch)return 0;
 __sync_synchronize();
 int ok=io->quiesce[0]==0 && io->quiesce[1]==0x20 &&
   io->capture[2]==0x534e4303 && io->capture[3]==1 &&
   io->capture[1]==0x124 && !(io->s2mm[12]&5) &&
   ((io->capture[0]==10 && (io->s2mm[13]&0x1ff1)==0x1001) ||
    (io->capture[0]==0 && io->s2mm[12]==0x10002 && io->s2mm[13]==0x10001)) &&
   !(io->mm2s[0]&4) && !(io->mm2s[1]&0xff0);
 __sync_synchronize();
 return ok && io->owner(io->ctx,&end)==1 && end==epoch;
}
static int discard(void *ctx){struct snes_linux_stop *s=ctx;s->discarded=1;return 0;}
static int display(void *ctx){
 struct snes_linux_stop *s=ctx;
 if(!s->display.phase&&snes_display_drain_init(&s->display,&s->platform.io,&s->mb,0x43000000))return fail(s);
 return snes_display_drain_step(&s->display);
}
int snes_linux_stop_begin(struct snes_linux_stop *s,const struct snes_linux_io *io,unsigned timeout_ms){
 uint32_t v;uint64_t now=millis();
 if(!s||s->epoch||s->failed||!io||!io->owner||!io->quiesce||!io->capture||
    !io->s2mm||!io->mm2s||!io->mailbox||!timeout_ms||now>UINT64_MAX-timeout_ms)return -1;
 s->io=*io;s->deadline=now+timeout_ms;
 if(io->owner(io->ctx,&s->epoch)!=1||!s->epoch||
    rd(s,0x43c30008,&v)||v!=0x534e4303||
    rd(s,0x43c3000c,&v)||v!=1||
    rd(s,0x43c40030,&v)||(v&15)||rd(s,0x43c40038,&v)||(v&15)!=10)return fail(s);
 dfx_cmd_init(&s->dev,s,mr,mw);
 if(snes_mm2s_mailbox_init(&s->mb,&s->dev,0xe800000,0xe840000)||
    snes_stop_platform_v2_start(&s->platform,s,guard,rd,wr,discard,display,
                                0x43c50000,0x43c30000,0x43010000,1000000))return fail(s);
 return 0;
}
int snes_linux_stop_poll(struct snes_linux_stop *s){
 if(!s||!s->epoch||s->failed)return -1;
 uint32_t grant;
 if(rd(s,0x43c3000c,&grant)||grant!=1)return fail(s);
 int r=snes_stop_platform_v2_step(&s->platform);
 if(r<0||(s->done&&r))return fail(s);
 if(!r)s->done=1;
 return r;
}
