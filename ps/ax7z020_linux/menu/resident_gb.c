/* Reuse the no-battery GB experiment without its private menu or input loop. */
#define GB_CANDIDATE_ENTRY gb_candidate_standalone_main
#include "../gb_linux_nosave_20261210/gb_linux_nosave_candidate.c"
#undef GB_CANDIDATE_ENTRY
#include "resident_legacy.h"

static struct app resident_gb;
static int resident_gb_open;
static uint64_t resident_gb_last;

void resident_gb_close(void)
{
    struct board *b=&resident_gb.board; struct live_env *l=&resident_gb.live_env;
    if (!resident_gb_open) return;
    munmap((void *)b->gb,0x10000); munmap((void *)b->cap,0x10000);
    munmap((void *)b->dma,0x10000); munmap((void *)b->rom,0x200000);
    munmap((void *)b->stage,0x200000); munmap((void *)b->frame,0x11000);
    munmap((void *)l->mm2s,0x10000); munmap((void *)l->scale,0x10000); munmap((void *)l->mb,0x10000);
    resident_gb_open=0;
}
int resident_gb_init(int fd)
{
    struct board *b=&resident_gb.board; struct live_env *l=&resident_gb.live_env;
    void *maps[9]; unsigned i;
#ifdef AX7020_TV11_DDR
    const uint32_t rom_window=ROM;
#else
    const uint32_t rom_window=0x60000000u;
#endif
    const uint32_t addr[9]={GB,CAP,S2MM,rom_window,STAGE,FRAME,0x43000000u,0x43c50000u,0x43c40000u};
    const size_t size[9]={0x10000,0x10000,0x10000,0x200000,0x200000,0x11000,0x10000,0x10000,0x10000};
    if(fd<0||resident_gb_open)return -1;
    memset(&resident_gb,0,sizeof(resident_gb));
    for(i=0;i<9;++i){maps[i]=map(fd,addr[i],size[i]);if(maps[i]==MAP_FAILED){while(i){--i;munmap(maps[i],size[i]);}return -1;}}
    b->gb=maps[0];b->cap=maps[1];b->dma=maps[2];b->rom=maps[3];b->stage=maps[4];b->frame=maps[5];
    l->mm2s=maps[6];l->scale=maps[7];l->mb=maps[8]; resident_gb_open=1;
    if(!healthy(b)||(read32(b,GB+0x30)&15u)||read32(b,CAP+4)!=0||read32(b,CAP+8)!=1||
       (read32(b,S2MM+0x34)&0xff1u)!=1u||lr(l,0x5c)!=0x38000000u||lr(l,0x60)!=0x38000000u){resident_gb_close();return -1;}
    b->io.ctx=b;b->io.read32=read32;b->io.write32=write32;dfx_cmd_init(&b->mailbox,b,mr,mw);
    dfx_cmd_init(&l->d,l,lmr,lmw);if(gb_mm2s_mailbox_init(&l->mailbox,&l->d,FRAME,FRAME1)){resident_gb_close();return -1;}
    l->pending=-1;return 0;
}
int resident_gb_load(unsigned core,const char *name) { int rc;if(!resident_gb_open)return -2;rc=load(&resident_gb,core,name);if(!rc)resident_gb_last=0;return rc; }
int resident_gb_save(void) { return resident_gb_open?save(&resident_gb,2):-2; }
/* A title can stop producing pixels halfway through an armed frame.
 * Never publish it. Retire display reads, stop the writer, and only then
 * let the normal GB core stop handshake acknowledge the discarded frame. */
int resident_gb_stalled(void) {
    struct board *b=&resident_gb.board;
    struct live_env *l=&resident_gb.live_env;
    return resident_gb_open && healthy(b) && l->pending<0 && !l->mailbox.pending &&
        !l->mailbox.failed && b->mailbox.state==DFX_CMD_IDLE && l->d.state==DFX_CMD_IDLE &&
        !read32(b,CAP) && read32(b,CAP+4)==9 && read32(b,CAP+8)==1 &&
        read32(b,S2MM+0x30)==0x11001 && read32(b,S2MM+0x34)==0x10000 &&
        lr(l,0)==0x10001 && lr(l,4)==0x11000;
}
static int discard_stalled(void){
    struct board *b=&resident_gb.board;
    struct live_env *l=&resident_gb.live_env;
    struct return_env e={b,l};
    uint32_t t;
    if(!resident_gb_stalled() || local_no_save(&e)!=1 || stop_display(l) ||
       local_fence(&e,1)!=1 || local_fence(&e,3)!=1 || local_fence(&e,1)!=1 ||
       local_fence(&e,7)!=1 || local_fence(&e,1)!=1 || local_exit(&e)!=1)return -2;
    write32(b,S2MM+0x30,0x11000);
    t=us();
    while(!(read32(b,S2MM+0x34)&1))if(us()-t>2000000u)return -2;
    if((read32(b,S2MM+0x34)&0xff1)!=1 || read32(b,CAP+8)!=1 ||
       read32(b,CAP+4)!=9 || stop_core(b) || read32(b,CAP+4) ||
       read32(b,CAP+8)!=1 || (lr(l,4)&0xff1)!=1)return -2;
    puts("GB_PARTIAL_FRAME_DISCARDED");
    return local_restore(&e)==1?0:-2;
}
int resident_gb_stop(void) {
    uint32_t start;int rc;
    if(!resident_gb_open)return -2;
    start=us();
    do {
        rc=gb_live_coordinator_park_step_exp(&resident_gb.live,&resident_gb.board.io,CAP,S2MM);
        if(rc!=GB_CAPTURE_PENDING && rc!=GB_CAPTURE_OK)return -2;
        if((uint32_t)(us()-start)>2000000u)return discard_stalled();
    } while(rc!=GB_CAPTURE_OK);
    return stop(&resident_gb,2);
}
int resident_gb_tick(uint64_t now)
{
    int rc;if(!resident_gb_open)return -2;
    if(!resident_gb_last)resident_gb_last=now;
    rc=gb_live_coordinator_step_exp(&resident_gb.live,&resident_gb.board.io,CAP,S2MM);
    if(rc==GB_CAPTURE_OK){resident_gb_last=now;return 1;}
    if(rc!=GB_CAPTURE_PENDING||now<resident_gb_last||now-resident_gb_last>5000u)return -2;
    return 0;
}
