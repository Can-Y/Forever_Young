/* Included by the leased SMS TV11 shell. No shell or DMA accesses on the
 * scan or upload thread. Only validated variants may reach this path. */
#include "cps_session.h"
#include "cps_profiles.h"
#include "fw_sha256.h"
static cps_session cps;
static uint32_t cps_id(unsigned kind){
    return kind==22?0x474e4731u:kind==1?CPS1_ID:kind==15?CPS15_ID:kind==2?CPS2_ID:0;
}
static void *cps_stage_map;
static uint32_t cps_stage_cap;
static int cps_flushed(void *ctx,void *dst,uint32_t size){
    __sync_synchronize();
    return dst==cps_stage_map && size<=cps_stage_cap && sms_idle(ctx)?0:-1;
}
static int resident_cps_load(struct app *a,const char *name,unsigned kind){
    uint32_t id=cps_id(kind);
    if(!name || !*name || strpbrk(name,"/\\:") || !id)return -1;
    int hi64=(id==CPS2_ID) && package_cps_hi64();
    uint32_t base=hi64?CPS2_BASE:CPS_BASE;
    uint32_t cap=hi64?CPS2_CAPACITY:CPS_CAPACITY;
    int dir=open(package_rom_dir(5,""),O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
    if(dir<0)return -1;
    int fd=openat(dir,name,O_RDONLY|O_NONBLOCK|O_NOFOLLOW|O_CLOEXEC);
    close(dir);
    if(fd<0)return -1;
    struct stat st;
    if(fstat(fd,&st)||!S_ISREG(st.st_mode)||st.st_size<72||(uint64_t)st.st_size>cap){
        close(fd);return -1;
    }
    uint32_t size=(uint32_t)st.st_size;
    uint8_t *buf=mmap(NULL,size,PROT_READ,MAP_PRIVATE,fd,0);close(fd);
    if(buf==MAP_FAILED)return -1;
    uint8_t digest[32];fw_sha256 sha;
    fw_sha256_init(&sha);fw_sha256_update(&sha,buf,size);fw_sha256_finish(&sha,digest);
    const struct cps_profile *profile=cps_profile_find(kind,size,digest);
    if(!profile){munmap(buf,size);return -1;}
    _Static_assert(CPS_BASE==0x08000000 && CPS_CAPACITY==0x02000000,"TV11 window");
    _Static_assert(CPS2_BASE==0x30000000 && CPS2_CAPACITY==0x04000000,"CPS2 high window");
    void *win=a->rom;
    int owned_map=0;
    if(hi64){
        if(cps_high_ddr_ok("/proc/iomem")){munmap(buf,size);return -1;}
        win=map_region(a->memfd,CPS2_BASE,CPS2_CAPACITY);
        if(win==MAP_FAILED){munmap(buf,size);return -1;}
        owned_map=1;
    }
    cps_stage_map=win;cps_stage_cap=cap;
    cps=(cps_session){&sms.mb,a,sms_idle,cps_flushed,win,cap};
    int rc;
    if(kind==22){
        uint32_t status,unused;
        rc=-1;
        if(size==0x60000 && sms_idle(a) && sms_rd(a,SM)==id &&
           sms_rd(a,SM+4)==0x474e0001u && sms.stamp[4]==0x41553916u &&
           !cps_status(&cps,&status) && status==1 && sms_idle(a)){
            memcpy(win,buf,size);
            rc=cps_flushed(a,win,size) || sms_cmd(3,base,size,NULL) ||
               sms_mailbox_command(&sms.mb,9,0,profile->dips,15,&unused) ||
               sms_cmd(4,0,0,NULL);
        }
    }else rc=cps_stage_at(&cps,id,buf,size,profile->dips,base,cap);
    munmap(buf,size);
    if(rc || (kind!=1 && kind!=22 && cps15_seed(&cps,profile->initial))){
        if(owned_map)munmap(win,CPS2_CAPACITY);
        cps_stage_map=NULL;cps_stage_cap=0;
        return -2;
    }
    fw_sha256_init(&sha);fw_sha256_update(&sha,win,size);fw_sha256_finish(&sha,digest);
    if(owned_map && munmap(win,CPS2_CAPACITY)){cps_stage_map=NULL;cps_stage_cap=0;return -2;}
    cps_stage_map=NULL;cps_stage_cap=0;
    uint32_t status;
    if(memcmp(digest,profile->digest,32) || cps_status(&cps,&status) || status!=11)return -2;
    sms.video.portrait=cps_portrait(profile);
    printf("CPS_ORIENTATION rotation=%u\n",sms.video.portrait);
    printf("CPS_STAGE kind=%u base=%08x bytes=%u readback=OK status=%x\n",
           kind,base,size,status);
    return 0;
}
