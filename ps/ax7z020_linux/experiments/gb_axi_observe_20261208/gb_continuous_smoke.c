/* Isolated one-frame/no-save diagnostic. It is not a complete game frontend.
 * All physical memory is checked against the live reserved-memory contract;
 * on uncertain hardware state this process reports quarantine and does not
 * request a reset or reconfigure the PL. */
#define _GNU_SOURCE
#include "reserved_ddr.h"
#include "gb_loader_posix.h"
#include "gb_bootix_dmg.h"
#include "gb_capture_poll.h"
#include "gb_smoke_frame_poll.h"
#include "gb_quiesce_abort_exp.h"
#include "dfx_cmd_driver.h"
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/file.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#define GB 0x43c20000u
#define CAP 0x43c30000u
#define S2MM 0x43010000u
#define ROM 0x08000000u
#define STAGE 0x0d000000u
#define FRAME 0x0e800000u
#define FRAME_BYTES 69120u
struct board {volatile uint8_t *gb,*cap,*dma,*rom,*stage,*frame;struct dfx_cmd_device mailbox;gb_capture_io io;gb_capture_poll arm;int started;};
static uint32_t us(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return (uint32_t)((uint64_t)t.tv_sec*1000000u+t.tv_nsec/1000u);}
static void barrier(void){__sync_synchronize();}
static volatile uint8_t *base(struct board *b,uint32_t a) {
 if(a>=GB && a<GB+0x10000u)return b->gb+(a-GB);
 if(a>=CAP && a<CAP+0x10000u)return b->cap+(a-CAP);
 if(a>=S2MM && a<S2MM+0x10000u)return b->dma+(a-S2MM);
 return NULL;
}
static uint32_t read32(void *ctx,uint32_t a){volatile uint8_t *p=base(ctx,a);if(!p || (a&3u))abort();barrier();return *(volatile uint32_t *)p;}
static void write32(void *ctx,uint32_t a,uint32_t v){volatile uint8_t *p=base(ctx,a);if(!p || (a&3u))abort();*(volatile uint32_t *)p=v;barrier();}
static int healthy(struct board *b){return read32(b,GB)==0x47422020u && read32(b,GB+4)==0x47420003u && (read32(b,GB+0x38)&0x0bu)==8u;}
static int mr(void *ctx,unsigned off,unsigned *v){struct board *b=ctx;if(!v||off>0xfcu||(off&3u)||!healthy(b))return -1;*v=read32(b,GB+off);return healthy(b)?0:-1;}
static int mw(void *ctx,unsigned off,unsigned v){struct board *b=ctx;if(off>0xfcu||(off&3u)||!healthy(b))return -1;write32(b,GB+off,v);return healthy(b)?0:-1;}
static int command(struct board *b,unsigned op,unsigned a,unsigned data){struct dfx_cmd_result r;uint32_t start=us();int rc;
 if(dfx_cmd_start(&b->mailbox,op,a,data,15)!=DFX_CMD_OK)return -1;
 do {rc=dfx_cmd_poll(&b->mailbox,&r);if(rc==DFX_CMD_COMPLETE)return dfx_cmd_consume(&b->mailbox)==DFX_CMD_OK && r.code==0?0:-1;
  if(rc!=DFX_CMD_OK || (uint32_t)(us()-start)>1000000u)return -1;
 }while(1);
}
static int begin(void *ctx,uint32_t bytes){struct board *b=ctx;unsigned i;
#ifdef AX7020_EXTERNAL_BOOTIX
 uint8_t gb_bootix_dmg[256];
 if(load_bootix(gb_bootix_dmg))return -1;
#endif
 if(command(b,5,0,0))return -1;
 for(i=0;i<256;i+=2)if(command(b,6,i,(unsigned)gb_bootix_dmg[i]|((unsigned)gb_bootix_dmg[i+1]<<8)))return -1;
#ifdef AX7020_GB_CART_RAM
 if(b->stage[0x149] || b->stage[0x147]==5)return command(b,7,bytes,0);
#endif
 return command(b,1,bytes,0);
}
static int copy_rom(void *ctx,const uint8_t *p,uint32_t n){struct board *b=ctx;if(p!=(const uint8_t *)b->stage || n>0x200000u)return -1;memcpy((void *)b->rom,p,n);barrier();return 0;}
static int word(void *ctx,uint32_t a,uint16_t v){return command(ctx,2,a,v);}
static int finish(void *ctx){return command(ctx,3,0,0);}
static int start(void *ctx){struct board *b=ctx;
 if(read32(b,CAP+4)!=0 || read32(b,CAP)!=0 || read32(b,CAP+8)!=1 ||
    (read32(b,S2MM+0x34)&0xff1u)!=1u || (read32(b,S2MM+0x30)&5u))return -1;
 if(gb_capture_prepare(&b->io,S2MM,FRAME,FRAME,FRAME+FRAME_BYTES)!=GB_CAPTURE_OK ||
    gb_capture_arm(&b->arm,&b->io,CAP)!=GB_CAPTURE_OK)return -1;
 b->started=1;return command(b,4,0,0);
}
static int release_frame(struct board *b){uint32_t t=us(),s=read32(b,CAP+4);
 if((s&0x14u) || !(s&2u) || read32(b,CAP+8)!=1 || (read32(b,S2MM+0x34)&0xff1u)!=1u)return -1;
 write32(b,CAP,10u);
 do {s=read32(b,CAP+4);if(s&0x14u)return -1;if(!(s&2u))break;}while((uint32_t)(us()-t)<1000000u);
 if(s&2u)return -1;
 write32(b,CAP,0);
 do {s=read32(b,CAP+4);if(s&0x14u)return -1;if(!(s&3u))return 0;}while((uint32_t)(us()-t)<1000000u);
 return -1;
}
static int stop_core(struct board *b){gb_quiesce_abort_exp p={0};struct dfx_cmd_result r;uint32_t t=us();int rc,done=0,aborted=0;
 if(dfx_cmd_start(&b->mailbox,5,0,0,15)!=DFX_CMD_OK)return -1;
 while((uint32_t)(us()-t)<5000000u) {
  if(!aborted){rc=gb_quiesce_abort_step_exp(&p,&b->io,CAP,S2MM,1);if(rc==GB_CAPTURE_OK)aborted=1;else if(rc!=GB_CAPTURE_PENDING)return -1;}
  if(!done){rc=dfx_cmd_poll(&b->mailbox,&r);if(rc==DFX_CMD_COMPLETE){if(r.code || dfx_cmd_consume(&b->mailbox)!=DFX_CMD_OK)return -1;done=1;}else if(rc!=DFX_CMD_OK)return -1;}
  if(done && aborted && (read32(b,GB+0x38)&4u)) {
   rc=gb_quiesce_abort_finish_exp(&p,&b->io,CAP,1);
   if(rc==GB_CAPTURE_OK)return 0;
   if(rc!=GB_CAPTURE_PENDING)return -1;
  }
 }
 return -1;
}
static void *map(int fd,uint32_t address,size_t n){return mmap(NULL,n,PROT_READ|PROT_WRITE,MAP_SHARED,fd,address);}
int main(void){struct board b={0};struct gb_stage_mbc1_ops ops;gb_smoke_frame_poll poll={0};uint32_t t,h=2166136261u;unsigned i;int fd,lock,rc;
 if(reserved_ddr_check("/proc/device-tree/reserved-memory")){puts("GB_SMOKE_NO_DDR_CONTRACT");return 1;}
 lock=open("/run/fc-pl-owner.lock",O_CREAT|O_RDWR|O_CLOEXEC,0600);if(lock<0||flock(lock,LOCK_EX|LOCK_NB)){puts("GB_SMOKE_OWNER_BUSY");return 1;}
 fd=open("/dev/mem",O_RDWR|O_SYNC|O_CLOEXEC);if(fd<0){perror("devmem");return 1;}
 b.gb=map(fd,GB,0x10000);b.cap=map(fd,CAP,0x10000);b.dma=map(fd,S2MM,0x10000);
 b.rom=map(fd,ROM,0x200000);b.stage=map(fd,STAGE,0x200000);b.frame=map(fd,FRAME,0x11000);
 if(b.gb==MAP_FAILED||b.cap==MAP_FAILED||b.dma==MAP_FAILED||b.rom==MAP_FAILED||b.stage==MAP_FAILED||b.frame==MAP_FAILED){perror("mmap");return 1;}
 if(!healthy(&b)||read32(&b,GB+0x30)&15u || read32(&b,CAP+4)!=0 || read32(&b,CAP+8)!=1 || (read32(&b,S2MM+0x34)&0xff1u)!=1u){puts("GB_SMOKE_NOT_IDLE");return 1;}
 b.io.ctx=&b;b.io.read32=read32;b.io.write32=write32;dfx_cmd_init(&b.mailbox,&b,mr,mw);
 ops.context=&b;ops.begin=begin;ops.copy_rom=copy_rom;ops.word=word;ops.finish=finish;ops.start=start;
 rc=gb_loader_posix_load("/mnt/sd/games/GB","MBC1TST.GB",(uint8_t *)b.stage,0x200000,&ops,NULL,NULL);
 if(rc){printf("GB_SMOKE_QUARANTINED load=%d started=%d\n",rc,b.started);return 2;}
 for(unsigned frame=0;frame<30;frame++) {
  if(frame) {
   memset(&poll,0,sizeof(poll));
   if(gb_capture_prepare(&b.io,S2MM,FRAME,FRAME,FRAME+FRAME_BYTES)!=GB_CAPTURE_OK ||
      gb_capture_arm(&b.arm,&b.io,CAP)!=GB_CAPTURE_OK) {
    printf("GB_CONTINUOUS_QUARANTINED arm=%u\n",frame);return 2;
   }
  }
  t=us();do {rc=gb_smoke_frame_step(&poll,&b.io,CAP,S2MM);
   if(rc!=GB_CAPTURE_PENDING && rc!=GB_CAPTURE_OK){printf("GB_CONTINUOUS_QUARANTINED capture=%d frame=%u\n",rc,frame);return 2;}
  }while(rc!=GB_CAPTURE_OK && (uint32_t)(us()-t)<5000000u);
  if(rc!=GB_CAPTURE_OK){printf("GB_CONTINUOUS_QUARANTINED timeout=%u\n",frame);return 2;}
  h=2166136261u;barrier();for(i=0;i<FRAME_BYTES;i++)h=(h^b.frame[i])*16777619u;
  printf("GB_CONTINUOUS_FRAME %u %08x\n",frame,h);fflush(stdout);
  if(release_frame(&b)){printf("GB_CONTINUOUS_QUARANTINED release=%u\n",frame);return 2;}
 }
 if(stop_core(&b)){puts("GB_CONTINUOUS_QUARANTINED stop");return 2;}
 if(read32(&b,CAP+4)!=0 || read32(&b,CAP+8)!=1 || (read32(&b,S2MM+0x34)&0xff1u)!=1u){puts("GB_SMOKE_QUARANTINED poststop");return 2;}
 puts("GB_CONTINUOUS_30_FRAME_STOP_OK");return 0;
}
