/* Included after the TV11 mailbox / startup helpers. The resident worker
   owns the lease, input mappings and supervisor throughout this lifecycle. */
#include "psx_present.h"
#include "start.h"
#include "k02_helpers.inc"
int tv24_field_read(unsigned *tag){
    if(psx_op(52,0,0,tag))return -1;
    if(!(*tag&1023u)||!((*tag>>10)&511u)){
        printf("TV24_SLOT_INVALID %08x\n",*tag);
        return -1;
    }
    return 0;
}
static unsigned k02_last_ms,k02_max_gap,k02_gaps,k02_pad_last;
static uint64_t k02_started,next_trigger;
static unsigned triggers;

static int k02_arm(void *ctx){
    struct app *a=ctx;
    sms.held=0;
    sms.live=1;
    k02_started=now_ms();
    sms.deadline=k02_started+3000;
    do{
        if(sms_video_tick(&sms.video)<0)break;
        if(sms_rd(a,SC+4)&1){
            if(sms_video_tick(&sms.video)<0)break;
            sms_report(a,"K02_RUN");
            return 0;
        }
        usleep(50);
    }while(now_ms()<sms.deadline);
    return -1;
}

static int k02_load(struct app *a,const char *name){
    unsigned status,drain;
    if(!k02_psx()||!sms.backend.psx||!sms_list_valid(a)||!switch_lease(a)||
       *sms.stamp!=K02_STAMP||sms.stamp[4]!=(0x41553900|K02_AUDIO_ID)||
       sms_rd(a,SM)!=0x50535831||sms_rd(a,SM+4)!=0x50530002||
       reserved_ddr_check(RESERVED_ROOT)||psx_op(1,0,0,&status)||
       psx_op(32,0,0,&drain)||!k02_cold(status,drain)||
       !a->input.split32||!a->input.buttons32||!a->input.control32)return -2;
    printf("K02B_FRESH status=%x drain=%x switches=%u\n",status,drain,a->switch_count);
    if(k02_disc(name)){puts("K02_MEDIA_REJECT");return -1;}
    launch_progress(1,35);
    if(!sms_idle(a)||k02_stage(a->rom,psx_op)||!sms_idle(a)||
       psx_op(6,0,0x111,NULL)||psx_op(3,0x08600000,524288,NULL)||
       psx_op(4,0,0,NULL)||psx_op(1,0,0,&status)||status!=0x40b)goto fatal;
    printf("K02_STAGE stamp=%08x status=%x au9=%u slot=%u\n",*sms.stamp,status,K02_AUDIO_ID,package_active());
    sms.video=(sms_linux_video){0};
    sms.stop=(sms_linux_stop){0};
    if(!++sms.epoch||sms_video_init(&sms.video,&sms.backend,sms_owner,a,sms.frames,0x200000,
       a->screen.base,a->screen.stride*1080,a->screen.stride,30000))goto fatal;
    launch_progress(2,90);
    resident_launch_handoff();
    for(unsigned y=0;y<1080;y++)memset(a->screen.base+y*a->screen.stride,0,5760);
    if(psx_display_start(a->screen.base,a->screen.stride))goto fatal;
    a->frames=0;a->changes=0;a->signature=0;triggers=0;next_trigger=0;
    k02_last_ms=k02_max_gap=k02_gaps=k02_pad_last=0;
    cd_frame_ready=0;cd_groups=cd_rearms=0;
    *(volatile uint32_t *)a->input.buttons32=0;
    __sync_synchronize();
    if(sms_idle(a) && switch_lease(a) && !k02_start_then_arm(status,psx_op,k02_arm,a))return 0;
    psx_display_stop();
fatal:
    k02_close();return -2;
}

static int k02_tick(struct app *a,uint64_t now){
    if(!k02_psx()||!sms_normal(a)||!switch_lease(a))return -2;
    struct input13 *p=&a->input;
    uint32_t u,ctrl;
    if(!p->split32||!p->profile||usb_pad_evdev_poll_extended(&p->usb,now,&u)<0)return -2;
    unsigned keys=p->usb.combined;
    if(p->usb.rx_bits){triggers=(p->usb.rx_bits&0x6000u)>>1;next_trigger=0;}
    else if(p->usb.fd<0||p->usb.settling){triggers=0;next_trigger=0;}
    else if(now>=next_trigger){triggers=k02_triggers(p->usb.fd,p->usb.vendor,p->usb.product);next_trigger=now+8;}
    unsigned pad=k02_buttons(keys)|triggers;
    if(pad!=k02_pad_last){
        printf("K02_PAD ms=%u bits=%x reads=%u\n",(unsigned)(now-k02_started),pad,k02_reads());
        k02_pad_last=pad;
    }
    if(now>=p->next_ms){p->heartbeat^=1u;p->next_ms=now+100;}
    if(input_abi_pack_control(p->profile,p->heartbeat,p->full,&ctrl))return -2;
    *(volatile uint32_t *)p->buttons32=pad;
    __sync_synchronize();
    *(volatile uint32_t *)p->control32=ctrl;
    k23_tick((const uint8_t *)a->rom,now);
    cd_frame_ready=0;
    sms.burst=1;
    int served=k02_service(psx_media_op);
    sms.burst=0;
    if(served<0||!switch_lease(a))return -2;
    sms.burst=1;
    int rc=cd_frame_ready?1:sms_video_tick(&sms.video);
    sms.burst=0;
    if(!switch_lease(a))return -2;
    if(rc>0){
        unsigned sig=2166136261u,lit=0;
        for(unsigned i=0;i<sizeof psx_capture;i+=3*13){
            unsigned px=psx_capture[i]|(psx_capture[i+1]<<8)|(psx_capture[i+2]<<16);
            sig=(sig^px)*16777619u;lit+=px!=0;
        }
        if(a->frames&&sig!=a->signature)a->changes++;
        a->signature=sig;a->frames++;
        unsigned elapsed=(unsigned)(now_ms()-k02_started);
        if(k02_last_ms){
            unsigned gap=elapsed-k02_last_ms;
            if(gap>k02_max_gap)k02_max_gap=gap;
            k02_gaps+=gap>25;
        }
        k02_last_ms=elapsed;
        if(a->frames==1||!(a->frames%30)){
            unsigned st,shape,health;
            if(psx_op(1,0,0,&st)||(st&0xf0)||psx_op(49,0,0,&shape)||psx_op(50,0,0,&health))return -2;
            printf("K02_FRAME ms=%u n=%u lit=%u sig=%08x reads=%u width=%u rows=%u expected=%u mismatch=%u overflow=%u\n",
                   elapsed,(unsigned)a->frames,lit,sig,k02_reads(),shape&1023,(shape>>10)&511,(shape>>19)&511,(health>>16)&255,health>>24);
        }
    }
    return rc;
}
static int k02_quiesce(struct app *a){
    unsigned health=0;
    if(!switch_lease(a)||psx_display_stop())return -2;
    psx_display_stats();
    if(psx_op(50,0,0,&health))return -2;
    printf("K02_END frames=%u shown=%u ms=%u reads=%u rearm=%u gaps=%u maxgap=%u overflow=%u mismatch=%u\n",
        (unsigned)a->frames,psx_display_count(),k02_last_ms,k02_reads(),cd_rearms,k02_gaps,k02_max_gap,
        health>>24,(health>>16)&255);
    return 0;
}
static int k02_retired(struct app *a){
    unsigned drain=0;
    if(!switch_lease(a)||!sms_retired(a)||psx_op(32,0,0,&drain)||drain!=0xc000)return -2;
    int identical=-1;
    if(a->frames){
        if(sms.video.slot!=FRAME0&&sms.video.slot!=FRAME0+0x100000u)return -2;
        const volatile uint32_t *src=(const volatile uint32_t *)
            (sms.frames+(sms.video.slot==FRAME0?0x100000u:0u));
        static uint32_t raw[640*480*3/4];
        for(unsigned i=0;i<sizeof raw/4;i++)raw[i]=src[i];
        identical=memcmp(raw,psx_capture,sizeof raw)==0;
    }
    if(k23_finish((const uint8_t *)a->rom))return -2;
    printf("K02_RETIRED drain=%04x identical=%d cards=1\n",drain,identical);
    k02_close();
    return 0;
}
