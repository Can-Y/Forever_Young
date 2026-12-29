/* Included by resident_menu.c. Only the lease owner may reach these callbacks. */
#define SNES_DIR package_rom_dir(4,"/mnt/sd/games/SNES")
#define RESERVED_ROOT "/proc/device-tree/reserved-memory"
static int snes_owner(void *ctx,uint32_t *epoch)
{
    struct app *a=ctx;
    *epoch=a->sepoch;
    return a->sepoch && !a->failed && switch_lease(a);
}
#ifdef AX7020_SNES_IMAGE
static int snes_map(struct app *a)
{
    if(reserved_ddr_check_snes(RESERVED_ROOT)||access("/cores/snes.bin",R_OK))return -1;
    a->sio=(struct snes_linux_io){a,snes_owner,map_region(a->memfd,0x43c50000,4096),
        (volatile uint32_t *)a->cap_map,(volatile uint32_t *)a->cap_dma,
        (volatile uint32_t *)a->dma,(volatile uint32_t *)a->mm2s_mb};
    a->sframes=map_region(a->memfd,FRAME0,0x80000);
    a->bsram=map_region(a->memfd,0x12000000,0x40000);
    return a->sio.quiesce==MAP_FAILED||a->sframes==MAP_FAILED||a->bsram==MAP_FAILED?-1:0;
}
#endif
static int snes_ready(void *ctx)
{
    struct app *a=ctx;
    return a->senabled && !a->failed && !a->sw.adapter.quarantined;
}
static int snes_frozen(struct app *a)
{
    return a->sstop.done && !snes_linux_stop_poll(&a->sstop);
}
static int snes_id_read(void *ctx,uint32_t off,uint32_t *value)
{
    struct app *a=ctx;
    *value=a->sio.quiesce[off/4];__sync_synchronize();
    return 0;
}
static int snes_id_write(void *ctx,uint32_t off,uint32_t value)
{
    struct app *a=ctx;
    a->sio.quiesce[off/4]=value;__sync_synchronize();
    return 0;
}
static void snes_status(struct app *a,const char *stage)
{
    struct snes_linux_io *io=&a->sio;
    if(!switch_lease(a))return;
    printf("SNES_%s epoch=%u q=%08x cap=%08x grant=%x wr=%08x/%08x rd=%08x/%08x mb=%08x/%08x core=%08x/%08x\n",
        stage,a->sepoch,io->quiesce[1],io->capture[1],io->capture[3],
        io->s2mm[12],io->s2mm[13],io->mm2s[0],io->mm2s[1],
        io->mailbox[12],io->mailbox[14],*(volatile uint32_t *)(a->identity+48),
        *(volatile uint32_t *)(a->identity+56));
}
static int snes_admit(struct app *a)
{
    snes_identity_probe probe;
    snes_identity_io id={a,snes_owner,snes_id_read,snes_id_write};
    struct snes_linux_io *io=&a->sio;
    int r;
    if(!snes_ready(a)||!switch_lease(a)||!++a->sepoch)return -2;
    memset(&a->sstop,0,sizeof a->sstop);
    if(io->quiesce[2]!=0x534e0003||io->capture[2]!=0x534e4303||
       snes_identity_init(&probe,&id,5000))return -2;
    while((r=snes_identity_step(&probe))>0)usleep(100);
    if(r)return -2;
    snes_status(a,"LOCKED");
    if(io->quiesce[0]&1 || (io->quiesce[1]&0x700)!=0x100 ||
       io->capture[0] || io->capture[3] || (io->capture[1]&0x1ff)!=0x130 ||
       (io->s2mm[12]&5)||(io->s2mm[13]&0xff1)!=1 ||
       (io->mm2s[0]&5)||!switch_halted(a)||!switch_lease(a))return -2;
    io->capture[3]=0x534e4752;__sync_synchronize();
    usleep(1000);
    snes_status(a,"GRANTED");
    return io->capture[3]==1 && (io->capture[1]&0x1ff)==0x120 &&
           !(io->quiesce[1]&0x700)?0:-2;
}
static int snes_safe(void *ctx)
{
    struct app *a=ctx;uint32_t epoch;
    return a->current_core==4 && snes_owner(a,&epoch) && a->sio.capture[3]==1 &&
           !(a->sio.quiesce[0]&1) && !(a->sio.quiesce[1]&0x700) &&
           (*(volatile uint32_t *)(a->identity+56)&11)==8;
}
static int snes_mread(void *ctx,unsigned off,unsigned *v)
{
    struct app *a=ctx;
    if(!snes_safe(a))return -1;
    *v=*(volatile uint32_t *)(a->identity+off);__sync_synchronize();
    return 0;
}
static int snes_mwrite(void *ctx,unsigned off,unsigned v)
{
    struct app *a=ctx;
    if(!snes_safe(a))return -1;
    *(volatile uint32_t *)(a->identity+off)=v;__sync_synchronize();
    return 0;
}
static int snes_exchange(struct app *a,unsigned op,unsigned addr,unsigned data,unsigned *out)
{
    struct dfx_cmd_result result={0};
    uint64_t end=now_ms()+1000;
    int rc=dfx_cmd_start(&a->scmd,op,addr,data,15);
    while(!rc && now_ms()<end)rc=dfx_cmd_poll(&a->scmd,&result);
    if(rc!=DFX_CMD_COMPLETE||result.code||dfx_cmd_consume(&a->scmd)){
        printf("SNES_CMD_FAIL op=%x addr=%x rc=%d code=%x\n",op,addr,rc,result.code);
        return -2;
    }
    if(out)*out=result.data;
    printf("SNES_CMD op=%02x addr=%x result=%08x seq=%u\n",op,addr,result.data,result.sequence);
    return 0;
}
static int snes_command(void *ctx,uint8_t op,uint32_t addr,uint32_t data)
{
    return snes_exchange(ctx,op,addr,data,NULL);
}
static int snes_wait_paused(struct app *a)
{
    uint64_t end=now_ms()+500;
    unsigned state=0;
    do {
        if(snes_exchange(a,1,6,0,&state)||(state&9)!=1)return -2;
        if(state==7)return 0;
        usleep(500);
    } while(now_ms()<end);
    printf("SNES_PAUSE_TIMEOUT state=%x\n",state);
    return -2;
}
static int snes_blank(void *ctx)
{
    struct app *a=ctx;unsigned value;
    if(snes_exchange(a,0x21,0,0,&value)||value!=0x12000000 ||
       snes_exchange(a,9,0,0,&value)||(value&0x79)!=0x19)return -2;
    for(unsigned i=0;i<0x10000;i++)a->bsram[i]=UINT32_MAX;
    __sync_synchronize();
    if(snes_exchange(a,0x22,0,3,NULL)||snes_exchange(a,9,0,0,&value)||value!=2)return -2;
    /* First restore starts the 65536-cycle local RAM clear. Wait for a
     * fresh stop after the boot latch has propagated to the clock gate. */
    usleep(4000);
    return snes_wait_paused(a);
}
static int snes_address(void *ctx,void *buf,size_t n,uint32_t rom,uint32_t wram)
{
    struct app *a=ctx;
    return buf==a->rom && n==0x800000 && rom==0x8000000 && wram==0xa100000;
}
static int snes_clean(void *ctx,void *buf,size_t n)
{
    struct app *a=ctx;
    if(buf!=a->rom||n!=0x800000||!snes_safe(a))return -1;
    memset(a->data+0x100000,0,0x20000);
    __sync_synchronize();
    return 0;
}

static uint32_t snes_vread(void *ctx,uint32_t addr)
{
    struct app *a=ctx;
    volatile uint32_t *p=addr>=0x43c30000?a->sio.capture:a->sio.s2mm;
    uint32_t value=p[(addr&255)/4];__sync_synchronize();
    return value;
}
static void snes_vwrite(void *ctx,uint32_t addr,uint32_t value)
{
    struct app *a=ctx;
    volatile uint32_t *p=addr>=0x43c30000?a->sio.capture:a->sio.s2mm;
    p[(addr&255)/4]=value;__sync_synchronize();
}
static int snes_sync(void *ctx,uint32_t base,uint32_t len)
{
    __sync_synchronize();
    return (base==FRAME0||base==FRAME1)&&len==256*224*3&&snes_safe(ctx)?0:-1;
}
/* MM2S continues scanning the Linux framebuffer. Only the CPU reads the
 * retired S2MM buffer. Finish all CPU reads before returning its lease. */
static int snes_queue_frame(void *ctx,uint32_t base,uint32_t old)
{
    struct app *a=ctx;
    if(base==old || a->snes_pending || snes_sync(a,base,256*224*3))return -1;
    a->snes_pending=base;
    return 0;
}
/* Once the next DMA is armed the retired front stays CPU-owned until
 * the following swap. Scale during active video, outside vertical blank. */
static int snes_present(struct app *a)
{
    uint32_t base=a->snes_pending;
    if(base!=a->svideo.front || base==a->svideo.back || !snes_safe(a))return -1;
    int full23=menu_scale_enabled();
    unsigned dw23=a->snes_720?1280:1920,dh23=a->snes_720?720:1080;
    unsigned y23=0;
    const unsigned scale=a->snes_720 ? 3u : 4u;
    const unsigned left=a->snes_720 ? 256u : 448u;
    const unsigned top=a->snes_720 ? 24u : 92u;
    unsigned char line[1920*3] __attribute__((aligned(32)));
    unsigned char row[256*3] __attribute__((aligned(32)));
    uint32_t sig=2166136261u;
    a->snes_pending=0;
    const unsigned char *raw=a->sframes+(base-FRAME0);
    for(unsigned y=0;y<224;y++){
        memcpy(row,raw+y*sizeof row,sizeof row);
        const unsigned char *src=row;
        for(unsigned x=0;x<256;x++,src+=3){
            sig=(sig^(src[0]|src[1]<<8|src[2]<<16))*16777619u;
            if(!full23)for(unsigned i=0;i<scale;i++)memcpy(line+(x*scale+i)*3,src,3);
        }
        if(full23){
            tv23_row(line,dw23,row,256,0);
            while(y23<((y+1)*dh23+223)/224)
                memcpy(a->screen.base+(y23++)*a->screen.stride,line,dw23*3);
        }else for(unsigned i=0;i<scale;i++)
            memcpy(a->screen.base+(top+y*scale+i)*a->screen.stride+left*3,line,256*scale*3);
    }
    __sync_synchronize();
    if(a->frames && a->signature!=sig)a->changes++;
    a->signature=sig;
    if(!(a->frames++%60))printf("SNES_FRAME n=%llu hash=%08x changes=%u\n",
        (unsigned long long)a->frames,sig,a->changes);
    if((a->frames-1)%120==0){
        uint64_t end=now_ms();
        if(a->frames>1 && end>a->snes_window)
            printf("SNES_PRESENT frames=%llu ms=%llu fps1000=%u changes=%u\n",
                (unsigned long long)a->frames,(unsigned long long)(end-a->snes_window),
                (unsigned)(120000000ull/(end-a->snes_window)),a->changes);
        a->snes_window=end;
    }
    static uint32_t last_pad;
    if(a->input.buttons32){
        uint32_t pad=*(volatile uint32_t *)a->input.buttons32;
        if(a->frames==1||pad!=last_pad)
            printf("SNES_PAD frame=%llu buttons=%08x\n",(unsigned long long)a->frames,pad);
        last_pad=pad;
    }
    return 0;
}
static int snes_tick_backend(void *ctx,uint64_t now)
{
    struct app *a=ctx;
    if(!snes_safe(a)||now>=a->sdeadline){snes_status(a,"WATCHDOG");return -2;}
    int r=snes_video_step_v2(&a->svideo);
    if(r<0){snes_status(a,"CAPTURE_FAIL");return -2;}
    if(a->svideo.phase!=4 || !a->snes_pending)return 0;
    if(snes_present(a))return -2;
    a->sdeadline=now_ms()+2000;
    return 1;
}
static void snes_pace(struct app *a)
{
    /* Keep reset, prepare, arm and swap contiguous. */
    if(a->svideo.phase==4 && !a->svideo.poll.release_sent)usleep(100);
}
static int snes_load_backend(void *ctx,const char *name)
{
    struct app *a=ctx;
    char path[512];
    struct snes_rom_loader loader={0};
    struct snes_rom_ops ops={a,snes_safe,snes_clean,snes_blank,snes_command,snes_address};
    snes_profile profile;
    snes_capture_io io={a,snes_vread,snes_vwrite};
    snes_video_ops video={a,snes_sync,snes_sync,snes_queue_frame};
    int n;
    if(!name||strpbrk(name,"/\\:")||!snes_ready(a)||reserved_ddr_check_snes(RESERVED_ROOT))return -1;
    n=snprintf(path,sizeof path,"%s/%s",SNES_DIR,name);
    if(n<0||(size_t)n>=sizeof path||!core_compat_supported(4,path))return -1;
    if(!snes_safe(a) || a->frontend.active!=4 || a->frontend.state!=CONSOLE_GAME_LIST)return -2;
    dfx_cmd_init(&a->scmd,a,snes_mread,snes_mwrite);
    snes_status(a,"BOOT");
    /* Both timings use the same 74.25 MHz pixel clock and 5760-byte pitch.
     * The normal list reset below restores the shared 1080p menu timing. */
    a->snes_720=access("/tmp/snes_display_720",X_OK)==0;
    if(snes_wait_paused(a) ||
       snes_video_init(&a->svideo,&io,&video,0x43c30000,0x43010000,FRAME0,FRAME1,FRAME0,FRAME0+0x80000)||
       snes_rom_load_posix(&loader,&ops,SNES_DIR,name,a->rom,0x800000,0x8000000,0xa100000,&profile)){
        snes_status(a,"LOAD_FAIL");return -2;
    }
    resident_launch_handoff();
    if(a->snes_720 && (system("/tmp/snes_display_720") || !snes_safe(a)))return -2;
    for(unsigned y=0;y<1080;y++)memset(a->screen.base+y*a->screen.stride,0,5760);
    a->frames=a->changes=0;
    /* FRAME_HOLD backpressures the source FIFO. Service the release
     * within vertical blank, away from CPU0's USB and network work.
     * Only the game thread changes policy. Keep the supervisor unchanged. */
    cpu_set_t target;
    CPU_ZERO(&target);
    CPU_SET(1,&target);
    a->snes_pinned=!sched_getaffinity(0,sizeof target,&a->snes_affinity) &&
        CPU_ISSET(1,&a->snes_affinity) && !sched_setaffinity(0,sizeof target,&target);
    a->snes_policy=sched_getscheduler(0);
    struct sched_param rr={.sched_priority=2};
    a->snes_rr=a->snes_policy==SCHED_OTHER && !sched_getparam(0,&a->snes_param) &&
        !sched_setscheduler(0,SCHED_RR,&rr);
    printf("SNES_SCHED cpu1=%d rr=%d\n",a->snes_pinned,a->snes_rr);
    a->snes_pending=0;
    a->sdeadline=now_ms()+3000;
    printf("SNES_RUN name=%s mapper=%x\n",name,profile.mapper);
    return 0;
}
static int snes_save_backend(void *ctx)
{
    /* Only zero-SRAM profiles can pass snes_rom_load_posix. */
    return snes_safe(ctx)?0:-2;
}
static int snes_drain(struct app *a)
{
    uint64_t start=now_ms();
    int rc;
    /* Finish an in-progress arm/release without starting another frame. */
    while(a->svideo.phase && now_ms()-start<100){
        if(snes_safe(a) && snes_linux_release_aborted(&a->sio))break;
        if(snes_tick_backend(a,now_ms())<0){
            if(snes_safe(a) && snes_linux_release_aborted(&a->sio))break;
            return -2;
        }
        usleep(100);
    }
    /* The VDMA observer only records HALT after the external request.
     * A standalone mailbox pause would time out waiting for abort ACK. */
    if(a->scmd.state!=DFX_CMD_IDLE||!snes_safe(a)||
       (*(volatile uint32_t *)(a->identity+0x30)&15u))return -2;
    snes_status(a,"QUIESCE");
    if(snes_linux_stop_begin(&a->sstop,&a->sio,3000))return -2;
    while((rc=snes_linux_stop_poll(&a->sstop))>0)usleep(100);
    snes_status(a,rc?"DRAIN_FAIL":"DRAINED");
    printf("SNES_RETURN frames=%llu changes=%u elapsed_ms=%llu discarded=%d\n",
        (unsigned long long)a->frames,a->changes,(unsigned long long)(now_ms()-start),a->sstop.discarded);
    if(rc||!snes_frozen(a))return -2;
    return 0;
}

/* ABI 3 freezes capture until reset. FCLK_RESET0_N feeds both reset
 * controllers on PS8C. Only pulse it after terminal drain, with the
 * supervisor lease still held. Never submit another bitstream here. */
static int snes_stop_backend(void *ctx)
{
    struct app *a=ctx;
    uint64_t start=now_ms();
    int drained=snes_drain(a);
    if(a->snes_rr && sched_setscheduler(0,a->snes_policy,&a->snes_param))return -2;
    if(a->snes_pinned && sched_setaffinity(0,sizeof a->snes_affinity,&a->snes_affinity))return -2;
    a->snes_rr=a->snes_pinned=0;
    if(drained)return -2;
    volatile uint32_t *slcr=map_region(a->memfd,0xf8000000u,4096);
    if(slcr==MAP_FAILED)return -2;
    uint32_t old=slcr[0x240/4],locked=slcr[3]&1;
    if((old&15)||!snes_frozen(a)){
        munmap((void *)slcr,4096);
        return -2;
    }
    if(locked)slcr[2]=0xdf0d;
    __sync_synchronize();
    slcr[0x240/4]=old|1;
    __sync_synchronize();
    int asserted=slcr[0x240/4]==(old|1);
    usleep(2000);
    slcr[0x240/4]=old;
    __sync_synchronize();
    if(locked)slcr[1]=0x767b;
    __sync_synchronize();
    int restored=slcr[0x240/4]==old && (slcr[3]&1)==locked;
    munmap((void *)slcr,4096);
    if(!asserted||!restored)return -2;
    usleep(50000);
    memset(&a->svideo,0,sizeof a->svideo);
    memset(&a->scmd,0,sizeof a->scmd);
    if(snes_admit(a)||!snes_safe(a)||system("/tmp/linux_display_init")||!snes_safe(a))return -2;
    uint32_t levels;
    if(read_levels(a,&levels))return -2;
    refresh_versions(a);
    printf("SNES_LIST_READY epoch=%u elapsed_ms=%llu\n",a->sepoch,
           (unsigned long long)(now_ms()-start));
    return 0;
}
