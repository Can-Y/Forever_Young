/* AES owns the ROM and video windows until the permanent stop is acknowledged. */
#include "neo_aes_mapped.h"
#include "neo_linux_dt.h"
#include "fw_sha256.h"
#define AES_STAMP 0xee35192fu
#define AES_DIAG_ID 0x4e440104u
#define AES_GAME "bstars-aes.neo"
#define AES_RAM_ROOT "/tmp/neo14"
struct kof_cart {
    const char *name;
    unsigned p,v,c,bytes;
    uint8_t hash[32];
};
static const struct kof_cart carts[]={
#define NEO_CART(file,title,p,v,c,bytes,...) {file,p,v,c,bytes,{__VA_ARGS__}},
#include "neo_classics.inc"
#undef NEO_CART
    {"kof94-aes.neo",2,6,16,0x1870000u,
     {0xa4,0x77,0xcd,0xdc,0xbb,0x43,0x3e,0x9a,0xe2,0x3c,0xd1,0xf8,0x71,0xb6,0x79,0x0d,0x4c,0x95,0x2c,0xdf,0x76,0x5c,0xc0,0xe6,0x50,0x4c,0xb3,0xaa,0xeb,0x62,0x20,0x55}},
    {"kof95-aes.neo",2,7,22,0x1f70000u,
     {0xfb,0xda,0xbc,0xcf,0xe0,0x28,0x48,0x3f,0xd5,0xf8,0xab,0x58,0x68,0x58,0x8b,0xeb,0x8c,0x6b,0x12,0x75,0x07,0x7c,0x6c,0x7b,0xde,0x8b,0x98,0x34,0x9e,0x96,0x1e,0x84}},
    {"kof96-aes.neo",3,10,32,0x2d70000u,
     {0xc1,0xeb,0xd3,0x8c,0x51,0xd3,0x42,0x74,0x8b,0x6b,0x66,0x23,0x60,0x02,0x0f,0xa4,0x71,0xd9,0xc3,0x52,0xf8,0x64,0x51,0x5f,0xd8,0x18,0xe0,0x7c,0xe1,0x5a,0xf6,0x2b}},
    {"kof97-aes.neo",5,12,40,0x3970000u,
     {0x94,0xb9,0x50,0xd9,0x6f,0x76,0x75,0x5d,0xff,0x5d,0x79,0x18,0x95,0x2a,0x63,0xd7,0xdc,0x42,0xf7,0x53,0x88,0x6f,0x21,0x6b,0x8b,0xac,0x80,0x82,0x42,0x36,0x40,0x8d}},
    {"kof98-aes.neo",5,16,64,0x5590000u,
     {0x3d,0xec,0xdf,0x49,0x5a,0xff,0xb0,0xe5,0x96,0x90,0xb3,0xec,0xbc,0xb1,0x9a,0x97,0xc8,0xa1,0x12,0x0c,0x14,0x87,0x0f,0x47,0xfe,0xcb,0xe0,0x68,0xe2,0xc7,0xc9,0xfe}},
    {"kof99-aes.neo",9,14,64,0x5a90000u,
     {0x15,0xcd,0x72,0x78,0x80,0x20,0x7d,0x5b,0xd7,0xb5,0x74,0x90,0x31,0xfb,0x8b,0xf4,0xda,0xc9,0x58,0x05,0xea,0x33,0x16,0x3b,0x70,0xd5,0x66,0xdc,0xfa,0x43,0xc9,0x77}},
    {"kof2000-aes.neo",9,16,64,0x5a90000u,
     {0xd3,0xeb,0xbb,0x67,0x7f,0xe4,0x4d,0x07,0xc3,0x17,0xf4,0xa2,0x1b,0xf6,0x66,0xcf,0x18,0x4b,0x98,0xd1,0x6a,0xf2,0x5a,0xab,0x65,0xe1,0xd4,0x6c,0x68,0x10,0xd1,0x5f}},
    {"kof2001-aes.neo",5,16,64,0x5a90000u,
     {0x9d,0xcf,0xa6,0x80,0xef,0x09,0x7e,0x95,0x65,0x9c,0x24,0x09,0x30,0x74,0x8d,0xd7,0x3f,0x6d,0x11,0x45,0xe2,0x73,0x8c,0xe4,0x26,0xd5,0x1b,0x9b,0xf6,0x52,0xb9,0xf4}},
    {"kof2002-aes.neo",5,16,64,0x5a90000u,
     {0xac,0x16,0x8b,0xe0,0xf2,0x25,0xbc,0x4c,0x8c,0x9f,0x2b,0x29,0x7e,0x8b,0x04,0x55,0x77,0x53,0x20,0xba,0x63,0xc7,0xc9,0xb4,0xf2,0x2c,0x92,0x22,0x00,0x72,0xef,0xc7}},
    {"kof2003-aes.neo",9,16,64,0x5a90000u,
     {0xa7,0x7a,0x06,0x64,0x65,0x24,0x93,0x7f,0xdc,0xf3,0xe1,0xf7,0x9c,0x5a,0x10,0x84,0xd0,0xa1,0x30,0x59,0x49,0xaa,0xf0,0xfd,0xd3,0x2f,0x13,0xb1,0x00,0x8e,0xe8,0xf7}},
};
#define AES_ROOT ((aes.ram_sms || aes.ram_test) ? AES_RAM_ROOT : "/mnt/sd")
#define AES_CMC (aes.kof && aes.kof->bytes==0x5a90000u)
#define AES_MAIN (AES_CMC ? NEO_CMC_MAIN_BYTES : aes.kof ? NEO_242_MAIN_BYTES : 0x800000u)
#define AES_SIZE (aes.kof ? aes.kof->bytes : 0x790000u)
static struct {
    struct neo_aes_mapped binding;
    struct neo_payload payload;
    struct neo_blob sprites;
    uint8_t *data, *scratch;
    volatile uint32_t *slcr;
    int polling,closing;
    const struct kof_cart *kof;
    int ram_test,restore_sms,restore_snes,ram_sms, enabled, verified, video_free, running;
    uint64_t deadline;
    uint32_t reported, last_frame, snapshot_park;
    uint64_t window_ms;
    uint32_t window_frame,window_hits,window_misses,window_stalls,window_pf;
} aes;

static const struct kof_cart *kof_find(const char *name)
{
    for(unsigned i=0;i<sizeof carts/sizeof carts[0];i++)
        if(!strcasecmp(name,carts[i].name))return carts+i;
    return NULL;
}

/* Expand compact, authenticated carts to the tested 5/16/64 MiB layout.
 * Pad all unused sprite rows on every load, including the two KOF95 gaps. */
static int kof_expand(uint8_t *src)
{
    const struct kof_cart *k=aes.kof;
    const unsigned m=0x100000u;
    if(k->bytes==0x5590000u)return 0;
    const unsigned audio_bytes=k->bytes-(k->p+k->v+k->c)*m-0x50000u;
    if(k->p<2 || k->p>5 || k->v>16 || k->c>64 ||
       (audio_bytes!=0x20000 && audio_bytes!=0x40000))return -1;
    uint8_t *dst=calloc(1,0x5590000u);
    if(!dst)return -1;
    memcpy(dst,src,0x20000+k->p*m);
    const uint8_t *audio=src+0x20000+k->p*m;
    for(unsigned i=k->p;i<5;i++)
        memcpy(dst+0x20000+i*m,src+0x120000+((i-1)%(k->p-1))*m,m);
    memcpy(dst+0x520000,audio,audio_bytes);
    if(audio_bytes==0x20000)memcpy(dst+0x540000,audio,0x20000);
    const uint8_t *v=audio+audio_bytes,*tiles=v+k->v*m,*rows=tiles+0x30000;
    memcpy(dst+0x1560000,tiles,0x30000);
    if(k->c==22){
        memcpy(dst+0x560000,v,6*m);
        memcpy(dst+0x560000+8*m,v+6*m,m);
        memcpy(dst+0x1590000,rows,20*m);
        memcpy(dst+0x1590000+24*m,rows+20*m,2*m);
    }else{
        memcpy(dst+0x560000,v,k->v*m);
        memcpy(dst+0x1590000,rows,k->c*m);
    }
    free(src);
    aes.data=dst;
    return 0;
}

#include <arpa/inet.h>
#include <sys/socket.h>
/* Explicit RAM-pad mode only. The host can only supply a built-in digest.
 * Never stall the single emulation poller on audio backpressure. */
static int aes_audio_fd=-1;
static unsigned aes_audio_seq,aes_audio_lost;
static int aes_net(int type)
{
    const char *host=getenv("NEO_STREAM_HOST");
    struct sockaddr_in sa={.sin_family=AF_INET,.sin_port=htons(type==SOCK_STREAM ? 27602 : 27603)};
    if(aes.ram_test!=2 || !host || inet_pton(AF_INET,host,&sa.sin_addr)!=1)return -1;
    int fd=socket(AF_INET,type|SOCK_CLOEXEC,0);
    if(fd<0)return -1;
    struct timeval tv={.tv_sec=5};
    if(setsockopt(fd,SOL_SOCKET,SO_RCVTIMEO,&tv,sizeof tv) ||
       setsockopt(fd,SOL_SOCKET,SO_SNDTIMEO,&tv,sizeof tv) ||
       connect(fd,(struct sockaddr *)&sa,sizeof sa)){
        close(fd);return -1;
    }
    return fd;
}
static void aes_audio(const uint32_t *samples,size_t count)
{
    uint32_t packet[322];
    if(aes_audio_fd<0)return;
    while(count){
        size_t n=count>320 ? 320 : count;
        packet[0]=0x414f454e;
        packet[1]=aes_audio_seq++;
        memcpy(packet+2,samples,n*4);
        if(send(aes_audio_fd,packet,8+n*4,MSG_DONTWAIT|MSG_NOSIGNAL)<0)aes_audio_lost++;
        count-=n;samples+=n;
    }
}
static const uint8_t bstars_digest[32]={0x2b,0x8c,0x67,0x9c,0x6b,0xcd,0xf4,0xec,0x77,0x7f,0x66,0x8f,0xf8,0x35,0x1d,0x2b,0x6b,0x3f,0xc2,0x0c,0x00,0x80,0x7d,0x06,0x2f,0xdf,0x2d,0xb7,0x59,0x18,0x32,0x7c};
static int aes_read_file(const char *path, uint8_t *buf)
{
    const uint8_t *expected=bstars_digest;
    struct stat64 st;
    int fd=open(path,O_RDONLY|O_NOFOLLOW|O_CLOEXEC|O_NONBLOCK);
    uint8_t digest[32];
    fw_sha256 hash;
    size_t pos=0;
    if(fd<0)return -1;
    if(fstat64(fd,&st) || !S_ISREG(st.st_mode)){close(fd);return -1;}
    if(AES_CMC && aes.ram_test==2 && st.st_size==8 && getenv("NEO_STREAM_HOST")){
        char marker[8];
        if(read(fd,marker,8)!=8 || memcmp(marker,"KOFNET01",8)){close(fd);return -1;}
        close(fd);
        fd=aes_net(SOCK_STREAM);
        if(fd<0)return -1;
        if(send(fd,aes.kof->hash,32,MSG_NOSIGNAL)!=32){close(fd);return -1;}
        printf("AES_NETWORK %s bytes=%u\n",aes.kof->name,AES_SIZE);
    }else if(st.st_size!=AES_SIZE){close(fd);return -1;}
    {
        while(pos<AES_SIZE){
            launch_progress(1,(unsigned)(pos*100ull/AES_SIZE));
            size_t chunk=AES_SIZE-pos;
            ssize_t n=read(fd,buf+pos,chunk>524288?524288:chunk);
            if(n<0 && errno==EINTR)continue;
            if(n<=0)break;
            pos+=(size_t)n;
        }
    }
    close(fd);
    if(pos!=AES_SIZE)return -1;
    fw_sha256_init(&hash);
    for(size_t off=0;off<pos;){
        size_t chunk=pos-off;
        if(chunk>524288)chunk=524288;
        launch_progress(2,(unsigned)(off*100ull/pos));
        fw_sha256_update(&hash,buf+off,chunk);
        off+=chunk;
    }
    launch_progress(3,0);
    fw_sha256_finish(&hash,digest);
    if(memcmp(digest,aes.kof ? aes.kof->hash : expected,32) ||
       neo_machine_system((struct neo_blob){buf,0x20000},buf,0x20000))return -1;
    if(AES_CMC){
        aes.payload=(struct neo_payload){
            {buf,0x20000},{buf+0x20000,0x900000},{buf+0x920000,0x80000},
            {buf+0x9a0000,0x1000000},{NULL,0},
            {buf+0x1a80000,0x10000},{buf+0x1a00000,0x80000}};
        aes.sprites=(struct neo_blob){buf+0x1a90000,NEO_242_C_BYTES};
        return 0;
    }
    if(aes.kof){
        if(kof_expand(buf))return -1;
        buf=aes.data;
        aes.payload=(struct neo_payload){
            {buf,0x20000},{buf+0x20000,0x500000},{buf+0x520000,0x40000},
            {buf+0x560000,0x1000000},{NULL,0},
            {buf+0x1560000,0x10000},{buf+0x1570000,0x20000}};
        aes.sprites=(struct neo_blob){buf+0x1590000,NEO_242_C_BYTES};
        return 0;
    }
    aes.payload=(struct neo_payload){
        {buf,0x20000},{buf+0x20000,0x80000},{buf+0xa0000,0x40000},
        {buf+0xe0000,0x200000},{buf+0x2e0000,0x80000},
        {buf+0x360000,0x10000},{buf+0x370000,0x20000}};
    aes.sprites=(struct neo_blob){buf+0x390000,0x400000};
    return 0;
}

/* A previously played and drained SMS cartridge retains its ROM-valid
 * bit. Unlike cold sms_startup(), do not expect an empty ROM slot here. */
static int aes_sms_handoff(struct app *a)
{
    sms_mailbox_io io={a,sms_mr,sms_mw};
    unsigned status=0;
    if(!sms_normal(a) || sms_mailbox_init(&sms.mb,&io,SM,200000) ||
       sms_cmd(1,0,0,&status) || (status&0x75u)!=5u)return -2;
    printf("AES_SMS_HELD status=%x\n",status);
    sms.held=1;
    return sms_list_valid(a)?0:-2;
}
static int aes_ready(void *ctx)
{
    struct app *a=ctx;
    return aes.enabled && !a->failed && !a->sw.adapter.quarantined &&
           a->current_core==(aes.ram_sms?5u:3u) && !aes.video_free && g_owner.fd>=0;
}
static int aes_verified(void *ctx){(void)ctx;return aes.verified;}
static int aes_video_owned(void *ctx){(void)ctx;return aes.video_free;}
static int aes_exclusive(void *ctx)
{
    struct app *a=ctx;
    return !a->input.profile && !a->input.physical_open && !a->failed &&
           !a->sw.adapter.quarantined && a->lease_ok && a->lockfd>=0 &&
           a->lockfd==g_owner.fd && (aes.polling || switch_lease(a));
}
/* The 48 MHz fabric PLL and HDMI both use PS FCLK0 (100 MHz). */
static int aes_settled(void *ctx)
{
    return aes_exclusive(ctx) && !(aes.slcr[0x240/4]&15u) &&
           !(aes.slcr[0x178/4]&1u) &&
           (aes.slcr[0x170/4]&0x03f03f30u)==0x00200500u;
}
static int aes_release_video(struct app *a)
{
    if(aes.video_free)return -1;
    aes.restore_sms=sms.enabled;
    aes.restore_snes=a->senabled;
    if(sms.frames && sms.frames!=MAP_FAILED && munmap(sms.frames,0x80000))return -1;
    sms.frames=NULL;
    /* Keep the SMS status page valid for the final pre-PCAP guard. */
    if(!aes.ram_sms)sms.enabled=0;
    if(a->sframes && a->sframes!=MAP_FAILED && munmap(a->sframes,0x80000))return -1;
    a->sframes=NULL;
    a->senabled=0;
    aes.video_free=1;
    return 0;
}
// AX7020 1 GiB maintenance kernel. Only map the upper C window when
// excluded from Linux by the one-shot boot option and free of devices.
static int aes_large_reserved(void)
{
    char line[512];
    FILE *fp=fopen("/proc/cmdline","r");
    if(!fp)return 0;
    int ok=fgets(line,sizeof line,fp) && strstr(line," mem=768M");
    fclose(fp);
    if(!ok || !(fp=fopen("/proc/iomem","r")))return 0;
    int end_seen=0;
    while(fgets(line,sizeof line,fp)){
        unsigned lo,hi;
        if(sscanf(line,"%x-%x",&lo,&hi)!=2)continue;
        if(hi==NEO_242_C_BASE-1 && strstr(line,"System RAM"))end_seen=1;
        if(lo<NEO_242_C_BASE+NEO_242_C_BYTES && hi>=NEO_242_C_BASE)ok=0;
    }
    ok=ok && end_seen && !ferror(fp);
    fclose(fp);
    return ok;
}
static int aes_admit(struct app *a)
{
    struct neo_linux_dt_context dt={-1};
    struct neo_video_dt_io tree={neo_linux_dt_read,&dt};
    struct neo_aes_maps maps={
        map_region(a->memfd,0x41230000,4096),map_region(a->memfd,0x41240000,4096),
        map_region(a->memfd,0x41250000,4096),map_region(a->memfd,0x43c00000,4096),
        map_region(a->memfd,0x43c10000,4096),(volatile uint32_t *)a->rom,AES_MAIN,
        a,aes_exclusive,aes_settled,aes_verified,aes_video_owned};
    aes.slcr=mmap64(NULL,4096,PROT_READ,MAP_SHARED,a->memfd,0xf8000000LL);
    if(maps.input==MAP_FAILED || maps.timestamp==MAP_FAILED || maps.observer==MAP_FAILED ||
       maps.machine==MAP_FAILED || maps.dma==MAP_FAILED || aes.slcr==MAP_FAILED ||
       !aes_settled(a) || neo_linux_dt_open(&dt,RESERVED_ROOT))return -2;
    uint32_t expected=AES_STAMP;
#ifdef NEO_DIAG_STAMP
    if(aes.ram_sms==2)expected=NEO_DIAG_STAMP;
#endif
    printf("AES_COLD stamp=%08x\n",*maps.timestamp);
    if(*maps.timestamp!=expected){neo_linux_dt_close(&dt);return -2;}
    printf("AES_ID id=%08x state=%x obs=%x rd=%x wr=%x\n",*maps.machine,
           maps.machine[0x68/4],*maps.observer,maps.dma[1],maps.dma[0x34/4]);
    /* Confirm cold idle independently, then allow GPIO synchronization. */
    if(*maps.timestamp!=expected || *maps.machine!=0x4e454f02u ||
       maps.machine[0x84/4]!=AES_DIAG_ID ||
       maps.machine[0x68/4]!=16 || (maps.dma[1]&0xc9f1)!=1 ||
       (maps.dma[0x34/4]&0xc9f1)!=1 || usleep(10000)){
        neo_linux_dt_close(&dt);
        return -2;
    }
    int rc=neo_aes_bind(&aes.binding,&maps,&tree,expected,
                        aes.scratch,AES_MAIN,&aes.payload,aes.sprites);
    neo_linux_dt_close(&dt);
    return rc?-2:0;
}
static int aes_load(void *ctx,const char *name)
{
    struct app *a=ctx;
    struct neo_linux_dt_context dt={-1};
    struct neo_video_dt_io tree={neo_linux_dt_read,&dt};
    struct neo_video_platform_io io={.lease=switch_lease,.context=a};
    if(!name)return -1;
    aes.kof=kof_find(name);
    char path[256];
    if(snprintf(path,sizeof path,"%s/assets/NEOGEO/%s",AES_ROOT,name)>=(int)sizeof path)return -1;
    if(aes.kof && !aes_large_reserved()){
        puts("KOF_C_RESERVATION_REQUIRED");return -1;
    }
    struct neo_window rom={.physical=0x08000000,.capacity=AES_MAIN};
    struct neo_machine_video check={.io=&io,.rom=&rom};
    if(!aes_ready(a) || (!aes.kof && strcasecmp(name,AES_GAME)) || !switch_lease(a) ||
       neo_linux_dt_open(&dt,RESERVED_ROOT))return -1;
    int rc=neo_machine_video_load_reservations(&check,&tree);
    neo_linux_dt_close(&dt);
    if(rc){puts("NEOGEO_RESERVATION_FAIL");return -1;}
    free(aes.data);free(aes.scratch);
    aes.data=malloc(AES_SIZE);
    aes.scratch=malloc(AES_MAIN);
    if(!aes.data || !aes.scratch || aes_read_file(path,aes.data)){
        puts("NEOGEO_ASSET_FAIL");return -1;
    }
    if(aes.kof){
        void *c=map_region(a->memfd,NEO_242_C_BASE,NEO_242_C_BYTES);
        if(c==MAP_FAILED)return -1;
        aes.binding.large_c=c;
        printf("KOF_VERIFIED %s P=%u C=%u V=%u\n",name,aes.kof->p,aes.kof->c,aes.kof->v);
    }
    aes.verified=1;
    resident_launch_handoff();
    rc=resident_switch(a,a->current_core,6);
    if(rc){
        if(rc==-1 && !aes.video_free){
            --a->switch_count;
            if(aes.binding.large_c){
                if(munmap((void *)aes.binding.large_c,NEO_242_C_BYTES))return -2;
                aes.binding.large_c=NULL;
            }
        }
        printf("NEOGEO_SWITCH_FAIL rc=%d\n",rc);
        return rc;
    }
    aes_audio_fd=aes_net(SOCK_DGRAM);
    aes_audio_seq=aes_audio_lost=0;
    aes.deadline=now_ms()+15000;
    return 0;
}
static int aes_tick(void *ctx,uint64_t now)
{
    struct app *a=ctx;
    struct usb_pad_evdev *usb=&a->input.usb;
    uint32_t pcm[1024];
    size_t samples;
    if(a->current_core!=6 || !aes_settled(a) || now>aes.deadline)return -2;
    uint32_t pad=usb->combined|(usb->second<<16);
    /* RAM diagnostic only. One short Start after sustained P-ROM traffic
     * and another at the title, matching the offline AES control test. */
    if(aes.ram_sms==2 || aes.ram_test==1){
        static unsigned step;
        if(!aes.last_frame)step=0;
        static uint32_t base;
        uint32_t frame=aes.binding.session.frames;
        if(!step && frame>=300 && aes.binding.maps.machine[0xb8/4]>=100000){
            base=frame;step=1;
            printf("AES_CART_TRAFFIC frame=%u\n",frame);
        }
        if(step && ((frame-base>=8 && frame-base<16) || (frame-base>=240 && frame-base<250))){
            pad|=8;
        }
    }
    static uint64_t total,nonzero;
    static uint32_t last_pad;
    if(pad!=last_pad){printf("AES_INPUT frame=%u pad=%x\n",aes.binding.session.frames,pad);last_pad=pad;}
    /* The supervisor and child retain the same flock throughout. Validate
     * its inode around each synchronous poll, not per PCM word. No other
     * thread owns the lease or accesses the AES session. */
    aes.polling=1;
    int rc=neo_aes_poll(&aes.binding.session,now,pad,pcm,1024,&samples);
    aes.polling=0;
    if(!switch_lease(a))return -2;
    if(rc<0){
        printf("NEOGEO_POLL_FAIL phase=%u frames=%u drops=%u\n",
               aes.binding.session.machine.video.phase,aes.binding.session.frames,aes.binding.session.drops);
        return -2;
    }
    static unsigned last_phase;
    if(last_phase!=aes.binding.session.machine.video.phase){
        last_phase=aes.binding.session.machine.video.phase;
        printf("AES_PHASE %u elapsed_ms=%llu\n",last_phase,(unsigned long long)(now_ms()-now));
    }
    aes_audio(pcm,samples);
    a9_neo(pcm,samples);
    total+=samples;
    for(size_t i=0;i<samples;i++)nonzero+=pcm[i]!=0;
    uint32_t frames=aes.binding.session.frames;
    if(frames!=aes.last_frame){
        aes.last_frame=frames;
        if(rc)aes.deadline=now_ms()+5000;
    }
    #ifdef AX7020_NEO_TIMING
    if(rc){
        static unsigned prev,reads,writes,same,slow,gaps,samples_n;
        static uint64_t last,change;
        volatile uint32_t *dma=aes.binding.maps.dma;
        unsigned park=dma[10],rd=(park>>16)&31,wr=(park>>24)&31;
        if(!aes.running){
            prev=park;last=change=now;reads=writes=same=slow=gaps=samples_n=0;
        }
        if(now-last>3)gaps++;
        last=now;
        samples_n++;
        if(rd==wr)same++;
        if(rd!=((prev>>16)&31)){
            if(now-change>25)slow++;
            reads++;change=now;
        }
        if(wr!=((prev>>24)&31))writes++;
        prev=park;
        if(frames-aes.reported>=60){
            printf("VDMA_TIME f=%u r=%u w=%u overlap=%u slow=%u gaps=%u n=%u park=%x status=%x/%x late=%u err=%x\n",
                frames,reads,writes,same,slow,gaps,samples_n,park,dma[1],dma[13],aes.binding.maps.machine[40],aes.binding.maps.machine[35]);
            reads=writes=same=slow=gaps=samples_n=0;
        }
    }
    #endif
    if(rc && (!aes.window_ms || frames-aes.window_frame>=600)){
        volatile uint32_t *r=aes.binding.maps.machine;
        uint32_t hits=r[0xc8/4], misses=r[0xcc/4], stalls=r[0xa4/4], pf=r[0xd0/4];
        if(aes.window_ms && now>aes.window_ms){
            uint32_t h=hits-aes.window_hits, n=h+(misses-aes.window_misses);
            uint32_t df=frames-aes.window_frame;
            printf("AES_PERF f=%u frames=%u ms=%llu fps_milli=%u hits=%u rows=%u pf=%u stalls=%u drops=%u\n",
                   frames,df,(unsigned long long)(now-aes.window_ms),
                   (unsigned)(1000000ull*df/(now-aes.window_ms)),h,n,pf-aes.window_pf,
                   stalls-aes.window_stalls,aes.binding.session.drops);
        }
        aes.window_frame=frames;aes.window_ms=now;
        aes.window_hits=hits;aes.window_misses=misses;aes.window_stalls=stalls;aes.window_pf=pf;
    }
    if(rc && (!aes.running || frames-aes.reported>=60)){
        printf("NEOGEO_SCANOUT frames=%u drops=%u pcm=%zu\n",frames,aes.binding.session.drops,samples);
        if(aes.ram_sms || aes.ram_test){
            volatile uint32_t *r=aes.binding.maps.machine;
            printf("AES_CACHE f=%u hits=%u misses=%u pf=%u late=%u stall=%u err=%x cart=%u park=%x\n",
                   frames,r[50],r[51],r[52],r[40],r[41],r[35],r[46],aes.binding.maps.dma[10]);
            struct neo_aes_maps *m=&aes.binding.maps;
            printf("AES_LIVE ms=%llu state=%x obs=%x rd=%x wr=%x usb=%d pcm=%llu nz=%llu\n",
                   (unsigned long long)now,m->machine[0x68/4],*m->observer,m->dma[1],m->dma[0x34/4],
                   usb->fd,(unsigned long long)total,(unsigned long long)nonzero);
        }
        aes.running=1;
        aes.reported=frames;
        aes.deadline=now_ms()+5000;
    }
    return rc;
}
static int aes_source(void *ctx)
{
    struct app *a=ctx;
    const struct neo_aes_maps *m=&aes.binding.maps;
    return a->current_core==6 && a->frontend.active==6 &&
           a->frontend.state==CONSOLE_GAME && aes.binding.session.initialized &&
           aes_settled(a) && *m->timestamp==AES_STAMP &&
           m->machine[0x84/4]==AES_DIAG_ID &&
           !(m->machine[0x8c/4] & ~(aes.closing ? 0x80u : 0u));
}
static int aes_drained(void *ctx)
{
    const struct neo_aes_maps *m=&aes.binding.maps;
    return aes_source(ctx) && m->machine[0xc4/4]==3 && (m->machine[0x68/4]&23)==22 &&
           (m->dma[1]&0xc9f1)==1 && (m->dma[13]&0xc9f1)==1 &&
           *m->observer==0x4e560005;
}
static int aes_halt(void *ctx,unsigned old,unsigned next)
{
    const struct neo_aes_maps *m=&aes.binding.maps;
    if(old!=6 || next!=3 || !aes_source(ctx) ||
       (m->machine[0x68/4]&15)!=6 || m->machine[0xc4/4])return -2;
    // The scaler flags backpressure after S2MM stops consuming lines.
    // Allow only this bit, only after checking the running session.
    aes.closing=1;
    for(int i=12;i>=0;i-=12){
        if(m->dma[i+1]&0xc9f0)return -2;
        // The current frame indices clear when the channels halt.
        if(i==12 && aes.ram_test==2)aes.snapshot_park=m->dma[0x28/4];
        m->dma[i]&=~1u;
        __sync_synchronize();
        uint64_t end=now_ms()+2000;
        while(!(m->dma[i+1]&1)){
            if(now_ms()>=end || !aes_source(ctx))return -2;
            usleep(200);
        }
    }
    if(!aes_source(ctx))return -2;
    m->machine[0xc4/4]=0x53544f50;
    __sync_synchronize();
    return 0;
}
// RAM diagnostics only. No video aliases while either DMA can run.
static int aes_snapshot(struct app *a)
{
    const struct neo_aes_maps *m=&aes.binding.maps;
    const size_t bytes=640u*480u*3u;
    if(!aes_drained(a))return -1;
    uint32_t park=aes.snapshot_park, index=(park>>16)&31;
    uint32_t address=FRAME0+index*bytes;
    if(index>=3 || index==((park>>24)&31) ||
       m->dma[0x5c/4+index]!=address || m->dma[0xac/4+index]!=address ||
       m->dma[0x54/4]!=1920 || m->dma[0x58/4]!=1920 || m->dma[0x50/4]!=480)
        return -1;
    void *view=mmap(NULL,bytes,PROT_READ,MAP_SHARED,a->memfd,address);
    if(view==MAP_FAILED)return -1;
    memcpy(aes.scratch,view,bytes);
    if(munmap(view,bytes) || !aes_drained(a))return -2;
    char file[100];
    static unsigned sequence;
    if(sequence>=12)return -1;
    snprintf(file,sizeof file,access(AES_RAM_ROOT "/shots",W_OK) ? AES_RAM_ROOT "/screen-%ld-%u.bgr" : AES_RAM_ROOT "/shots/screen-%ld-%u.bgr",(long)getpid(),++sequence);
    int fd=open(file,O_WRONLY|O_CREAT|O_EXCL|O_NOFOLLOW|O_CLOEXEC,0600);
    if(fd<0)return -1;
    ssize_t n=write(fd,aes.scratch,bytes);
    int rc=close(fd);
    printf("AES_SNAPSHOT frame=%u park=%08x display=%u bytes=%ld file=%s\n",aes.last_frame,park,index,(long)n,file);
    return rc || n!=(ssize_t)bytes ? -1 : 0;
}
static int aes_drain(void *ctx,unsigned old,unsigned next)
{
    const struct neo_aes_maps *m=&aes.binding.maps;
    unsigned quiet=0;
    if(old!=6 || next!=3)return -2;
    if(aes_audio_fd>=0){
        printf("AES_AUDIO packets=%u send_errors=%u\n",aes_audio_seq,aes_audio_lost);
        close(aes_audio_fd);aes_audio_fd=-1;
    }
    uint64_t end=now_ms()+2000;
    while(quiet<64 && now_ms()<end){
        quiet=aes_drained(ctx)?quiet+1:0;
        usleep(100);
    }
    printf("AES_DRAIN quiet=%u stop=%x state=%x obs=%x rd=%x wr=%x\n",
           quiet,m->machine[0xc4/4],m->machine[0x68/4],*m->observer,m->dma[1],m->dma[13]);
    if(quiet!=64 || !aes_drained(ctx))return -2;
    if(aes.ram_test==2){
        int snap=aes_snapshot(ctx);
        if(snap)printf("AES_SNAPSHOT_SKIP rc=%d park=%08x\n",snap,aes.snapshot_park);
        if(snap==-2)return -2;
    }
    return aes_drained(ctx)?0:-2;
}
// AES has no writable cartridge save in this profile.
static int aes_save(void *ctx){return aes_source(ctx)?0:-2;}
static int aes_return(void *ctx){return resident_switch(ctx,6,3);}
static int aes_detach(struct app *a)
{
    struct neo_aes_maps *m=&aes.binding.maps;
    volatile uint32_t *pages[]={m->input,m->timestamp,m->observer,m->machine,m->dma,aes.slcr};
    for(unsigned i=0;i<6;i++)if(munmap((void *)pages[i],4096))return -2;
    if(aes.binding.large_c && munmap((void *)aes.binding.large_c,NEO_242_C_BYTES))return -2;
    memset(&aes.binding,0,sizeof aes.binding);
    aes.slcr=NULL;
    aes.closing=aes.video_free=aes.running=aes.verified=aes.ram_sms=0;
    aes.window_ms=0;
    aes.reported=aes.last_frame=0;
    if(aes.restore_sms){
        sms.frames=map_region(a->memfd,FRAME0,0x80000);
        if(sms.frames==MAP_FAILED)return -2;
        sms.enabled=1;
    }
    if(aes.restore_snes){
        a->sframes=map_region(a->memfd,FRAME0,0x80000);
        if(a->sframes==MAP_FAILED)return -2;
        a->senabled=1;
    }
    return 0;
}
static void aes_setup(struct threecore_switch_linux *s)
{
    static const uint8_t hash[32]=AX7020_NEO_IMAGE;
    s->core[6]=(struct console_core_ops){s->ctx,aes_halt,aes_drain};
    s->target[6]=(struct threecore_target){"/cores","neogeo.bin","fc-neogeo.bin",{0}};
    memcpy(s->target[6].sha256,hash,32);
    char path[256];
    snprintf(path,sizeof path,"%s/assets/NEOGEO/%s",AES_ROOT,AES_GAME);
    int available=!access(path,R_OK);
    for(unsigned i=0;!available && i<sizeof carts/sizeof carts[0];i++){
        snprintf(path,sizeof path,"%s/assets/NEOGEO/%s",AES_ROOT,carts[i].name);
        available=!access(path,R_OK);
    }
    aes.enabled=available && !access("/cores/neogeo.bin",R_OK);
}

/* Read-only preflight. All register pages and the ROM window are ordinary RAM. */
static int aes_model_owned(void *ctx){return ctx!=NULL;}
static int aes_check(const char *root,const char *reserved)
{
    struct neo_linux_dt_context dt={-1};
    struct neo_video_dt_io tree={neo_linux_dt_read,&dt};
    const char *game=aes.kof ? aes.kof->name : AES_GAME;
    if(aes.kof && !(aes.binding.large_c=calloc(1,NEO_242_C_BYTES)))return 1;
    uint32_t input[3]={0}, core[64]={0}, dma[64]={0};
    uint32_t stamp=AES_STAMP, obs=0x4e560001u, pcm[2];
    size_t count;
    char path[4096];
    struct neo_aes_maps maps={input,&stamp,&obs,core,dma,calloc(1,AES_MAIN),
        AES_MAIN,&aes,aes_model_owned,aes_model_owned,aes_model_owned,aes_model_owned};
    aes.scratch=malloc(AES_MAIN);
    aes.data=malloc(AES_SIZE);
    core[0]=0x4e454f02;
    core[0x68/4]=16;
    dma[1]=dma[0x34/4]=1;
    if(!aes.data || !aes.scratch || !maps.rom ||
       snprintf(path,sizeof path,"%s/assets/NEOGEO/%s",root,game)>=(int)sizeof path ||
       setenv("AX7020_GAME_ROOT",root,1) || menu_prewarm_sd_for_core(6) ||
       menu_cached_rom_count(6)!=1 || menu_scan_sd_for_core(6) ||
       !menu_index_name(0) || strcasecmp(menu_index_name(0),game) ||
       aes_read_file(path,aes.data)){puts("NEOGEO_CHECK_ASSET_FAIL");return 1;}
    if(neo_linux_dt_open(&dt,reserved) ||
       neo_aes_bind(&aes.binding,&maps,&tree,stamp,aes.scratch,AES_MAIN,&aes.payload,aes.sprites)){
        puts("NEOGEO_CHECK_BIND_FAIL");return 1;
    }
    neo_linux_dt_close(&dt);
    if(neo_aes_poll(&aes.binding.session,1,0,pcm,2,&count) ||
       dma[0x30/4]!=0x8b || dma[0xac/4]!=FRAME0 || dma[0xa0/4]!=480 ||
       dma[0]!=0 || input[2]!=0x25)return 1;
    stamp^=1;
    if(neo_aes_poll(&aes.binding.session,2,0,pcm,2,&count)>=0)return 1;
    puts("NEOGEO_CHECK_PASS index assets dt model_s2mm stamp_rejection");
    return 0;
}
