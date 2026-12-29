/* v21 RAM candidate. Separate disk lifecycle, sharing only TV11 display resources. */
#include "fds_ddr.h"
#include "tv_full.h"
#include "menu.h"
#include "video_capture_once.h"
#include "video_game.h"
static int switch_lease(void *);
static void *map_region(int,uintptr_t,size_t);
void resident_launch_handoff(void);
void a9_begin_fds(int,uint32_t);
int k06_file(const char *,uint8_t *,size_t,size_t *);

static struct {
    struct fds_ddr bus;
    video_capture_io video;
    uint8_t disk[16+4*FDS_SIDE], bios[FDS_BIOS];
    uint8_t *frame;
    volatile uint32_t *hp;
    char save[608];
    unsigned attached, capturing, last_side;
    uint64_t deadline;
} k06;

static int k06_selected(void)
{
    return !strcmp(package_image_id(1,""),"FDS");
}
static int k06_identity_ok(uint32_t usr,uint32_t au9,uint32_t status)
{
    return usr && usr==package_stamp(1,0) && au9==0x41553914u && status==0x46440000u;
}
static int k06_identity(struct app *a)
{
    if(!switch_lease(a))return -2;
    volatile uint32_t *r=map_region(a->memfd,FPGA_VERSION_PHYS,4096);
    if(r==MAP_FAILED)return -2;
    uint32_t usr=r[0],au9=r[4],status=*(volatile uint32_t *)(a->gpio+8);
    printf("K06_ID usr=%08x au9=%08x status=%08x\n",usr,au9,status);
    if(munmap((void *)r,4096) || !k06_identity_ok(usr,au9,status) ||
       (*(volatile uint32_t *)(a->mm2s_mb+0x38)&3)!=2 ||
       (*(volatile uint32_t *)(a->cap_dma+0x34)&0xff1u)!=1)return -2;
    return 0;
}
static unsigned k06_rd(void *ctx,unsigned off)
{
    return *(volatile uint32_t *)(((struct app *)ctx)->cap_dma+off);
}
static void k06_wr(void *ctx,unsigned off,unsigned data)
{
    *(volatile uint32_t *)(((struct app *)ctx)->cap_dma+off)=data;
    __sync_synchronize();
}
static int k06_init(struct app *a)
{
    if(k06.attached || !switch_lease(a) || reserved_ddr_check("/proc/device-tree/reserved-memory"))return -2;
    k06.frame=map_region(a->memfd,FRAME0,0x40000);
    if(k06.frame==MAP_FAILED)return -2;
    k06.hp=map_region(a->memfd,0xf8009000u,4096);
    if(k06.hp==MAP_FAILED){munmap(k06.frame,0x40000);return -2;}
    k06.bus=(struct fds_ddr){.gpio=(volatile uint32_t *)a->gpio,
        .window=(volatile uint32_t *)a->data,.bytes=0x400000,
        .physical=FDS_DDR_BASE,.poll_limit=4000000};
    k06.video=(video_capture_io){a,k06_rd,k06_wr};
    k06.attached=1;
    return 0;
}
static int k06_safe(void)
{
    volatile uint32_t *h=k06.hp;
    return k06.attached && !k06.bus.media.raw && !k06.bus.timed_out && !k06.capturing &&
           (k06.bus.gpio[2]&0x7fffffffu)==0x46440000u &&
           !h[3] && !(h[4]&31u) && !h[8] && !(h[9]&31u);
}
static int k06_close(void)
{
    if(!k06_safe())return -2;
    if(munmap((void *)k06.hp,4096) || munmap(k06.frame,0x40000))return -2;
    memset(&k06,0,sizeof k06);
    return 0;
}
static int k06_video(int start)
{
    if(start)k06.bus.control|=1u<<28;
    else k06.bus.control&=~(1u<<28);
    k06.bus.gpio[0]=k06.bus.control;
    __sync_synchronize();
    for(unsigned i=0;i<100000;i++)
        if(((k06.bus.gpio[2]>>6)&1)==(unsigned)start)return 0;
    return -2;
}
static int k06_load(struct app *a,const char *name)
{
    struct fds_media media;
    size_t n,b;
    char path[600];
    const char *dir=package_rom_dir(1,NULL);
    if(!switch_lease(a) || !k06_safe() || !k06_selected())return -2;
    if(!dir || !name || strlen(name)<5 || strcasecmp(name+strlen(name)-4,".fds") ||
       strpbrk(name,"/\\:") || snprintf(path,sizeof path,"%s/%s",dir,name)>=(int)sizeof path ||
       k06_file(path,k06.disk,sizeof k06.disk,&n) || fds_parse(&media,k06.disk,n))return -1;
    const int diagnostic=!strcmp(name,"Diagnostic One.fds") || !strcmp(name,"Diagnostic Two.fds") || !strcmp(name,"Diagnostic Four.fds");
    if(k06_file(diagnostic?"/mnt/sd/v22/check/FDS/reset.rom":"/mnt/sd/v22/bios/disksys.rom",k06.bios,sizeof k06.bios,&b) || b!=FDS_BIOS){
        puts("K06_BIOS_REQUIRED bios/disksys.rom");return -1;
    }
    if(snprintf(k06.save,sizeof k06.save,"/mnt/sd/v22/saves/FDS/%s.fdp",name)>=(int)sizeof k06.save)return -1;
    int rc=fds_ddr_load(&k06.bus,&media,k06.bios,b,k06.save);
    if(rc)return (rc==FDS_DDR_TIMEOUT || (k06.bus.gpio[2]&16u))?-2:-1;
    /* Do not arm S2MM during the repeated PPU reset coordinate. */
    usleep(1000);
    k06.last_side=0;
    resident_launch_handoff();
    memset(a->screen.base,0,a->screen.stride*1080u);
    printf("K06_LOAD sides=%u name=%s\n",media.sides,name);
    return 0;
}
static int k06_retire(struct app *a,int wait)
{
    while(k06.capturing){
        int r=video_capture_once_poll(&k06.video);
        if(r<0 || (k06.bus.gpio[2]&128u) || now_ms()>=k06.deadline)return -2;
        if(!r){if(!wait)return 0;usleep(1000);continue;}
        if(k06_video(0))return -2;
        k06.capturing=0;
        if(wait)return 0;
        if(menu_scale_enabled())tv23_expand(a->screen.base,a->screen.stride,1920,1080,k06.frame,256,256,240,0,0);
        else if(video_game_blit(a->screen.base,a->screen.stride,1920,1080,k06.frame,768,256,240,4))return -2;
        __sync_synchronize();
        return 1;
    }
    return 0;
}
static int k06_tick(struct app *a)
{
    if(!switch_lease(a) || !k06.bus.media.raw)return -2;
    unsigned side=(k06.bus.gpio[2]>>8)&3;
    if(side!=k06.last_side){k06.last_side=side;printf("K06_SIDE %u\n",side);}
    if(k06.capturing)return k06_retire(a,0);
    if(video_capture_once_start(&k06.video,FRAME0) || k06_video(1))return -2;
    k06.capturing=1;k06.deadline=now_ms()+2500;
    return 0;
}
static int k06_save(struct app *a)
{
    if(!switch_lease(a) || k06_retire(a,1))return -2;
    int rc=fds_ddr_flush(&k06.bus,k06.save);
    printf("K06_SAVE rc=%d status=%08x\n",rc,k06.bus.gpio[2]);
    return rc;
}
static int k06_stop(struct app *a)
{
    if(!switch_lease(a) || k06.capturing)return -2;
    if(fds_ddr_stop(&k06.bus)){
        if(k06.bus.timed_out || !(k06.bus.gpio[2]&4u) || k06_save(a) || fds_ddr_stop(&k06.bus))return -2;
    }
    uint64_t end=now_ms()+1000;
    do{if(k06_safe())return 0;usleep(1000);}while(now_ms()<end);
    return -2;
}
