/* Slot 1, one raw 128 KiB card per enrolled disc. Serialized by the menu lease. */
#pragma once
#include <stdint.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <errno.h>
#include <string.h>
#include <stdio.h>
#include "fw_sha256.h"
enum {MC_BYTES=131072, MC_CHUNK=4096};
struct mc_state {
    int dir,failed;
    unsigned pos,stable;
    uint64_t due;
    char file[65],backup[65],temp[65];
    uint8_t saved[MC_BYTES],last[MC_BYTES],work[MC_BYTES],verify[MC_BYTES];
};
static struct mc_state mc={.dir=-1};
static void mc_log(const char *event,const uint8_t *data){
    fw_sha256 h;uint8_t hash[32];
    fw_sha256_init(&h);fw_sha256_update(&h,data,MC_BYTES);fw_sha256_finish(&h,hash);
    printf("PSX_CARD %s slot=1 name=%s sha256=",event,mc.file);
    for(unsigned i=0;i<32;i++)printf("%02x",hash[i]);
    puts("");fflush(stdout);
}
static int mc_valid(const uint8_t *data){
    if(memcmp(data,"MC",2))return 0;
    for(unsigned i=0;i<16;i++){
        unsigned x=0;
        for(unsigned j=0;j<128;j++)x^=data[128*i+j];
        if(x)return 0;
    }
    return 1;
}
static void mc_format(uint8_t *data){
    memset(data,0,MC_BYTES);
    data[0]='M';data[1]='C';data[127]='M'^'C';
    for(unsigned i=1;i<=35;i++){
        uint8_t *d=data+128*i;
        if(i<16)d[0]=d[127]=0xa0;
        else memset(d,255,4);
        d[8]=d[9]=255;
    }
    memcpy(data+63*128,data,128);
}
static int mc_read(const char *name,uint8_t *data){
    struct stat st;
    int fd=openat(mc.dir,name,O_RDONLY|O_NOFOLLOW|O_CLOEXEC|O_NONBLOCK);
    if(fd<0)return errno==ENOENT?1:-1;
    int ok=!fstat(fd,&st)&&S_ISREG(st.st_mode)&&st.st_size==MC_BYTES;
    size_t pos=0;
    while(ok&&pos<MC_BYTES){
        ssize_t n=read(fd,data+pos,MC_BYTES-pos);
        if(n<0&&errno==EINTR)continue;
        if(n<=0)ok=0;else pos+=(size_t)n;
    }
    return close(fd)||!ok||!mc_valid(data)?-1:0;
}
static int mc_publish(const char *name,const uint8_t *data){
    if(!mc_valid(data))return -1;
    int fd=openat(mc.dir,mc.temp,O_WRONLY|O_CREAT|O_EXCL|O_NOFOLLOW|O_CLOEXEC,0600);
    if(fd<0)return -1;
    unsigned pos=0;
    while(pos<MC_BYTES){
        ssize_t n=write(fd,data+pos,MC_BYTES-pos);
        if(n<0&&errno==EINTR)continue;
        if(n<=0)break;
        pos+=(unsigned)n;
    }
    int bad=pos!=MC_BYTES||fsync(fd);
    if(close(fd)||bad||mc_read(mc.temp,mc.verify)||memcmp(mc.verify,data,MC_BYTES)||
       renameat(mc.dir,mc.temp,mc.dir,name)||fsync(mc.dir)||
       mc_read(name,mc.verify)||memcmp(mc.verify,data,MC_BYTES))return -1;
    return 0;
}
static void mc_close(void){
    if(mc.dir>=0)close(mc.dir);
    mc.dir=-1;mc.pos=mc.stable=mc.failed=0;mc.due=0;
}
static int mc_open(const char *root,const char *cue){
    if(mc.dir>=0||!cue)return -1;
    size_t n=strlen(cue);
    if(n<5||n>64||strcmp(cue+n-4,".cue")||strpbrk(cue,"/\\:")||cue[0]=='.')return -1;
    snprintf(mc.file,sizeof mc.file,"%.*s.mcd",(int)n-4,cue);
    snprintf(mc.temp,sizeof mc.temp,"%.*s.tmp",(int)n-4,cue);
    snprintf(mc.backup,sizeof mc.backup,"%.*s.bak",(int)n-4,cue);
    int dir=open(root,O_DIRECTORY|O_RDONLY|O_NOFOLLOW|O_CLOEXEC);
    if(dir<0)return -1;
    if(mkdirat(dir,"PSX",0700)&&errno!=EEXIST){close(dir);return -1;}
    mc.dir=openat(dir,"PSX",O_DIRECTORY|O_RDONLY|O_CLOEXEC|O_NOFOLLOW);
    close(dir);
    if(mc.dir<0)return -1;
    int old=mc_read(mc.file,mc.saved);
    int backup=mc_read(mc.backup,mc.verify);
    int tmp=mc_read(mc.temp,mc.verify);
    /* Never silently format an existing invalid card or overwrite an interrupted save. */
    if(tmp!=1||backup<0||old<0||(old&&backup!=1))goto fail;
    if(old){
        mc_format(mc.saved);
        if(mc_publish(mc.file,mc.saved))goto fail;
    }
    mc_log(old?"CREATED":"LOADED",mc.saved);
    return 0;
fail:
    printf("PSX_CARD REJECT name=%s existing=%d backup=%d temp=%d\n",mc.file,old,backup,tmp);
    mc_close();return -1;
}
static int mc_stage(uint8_t *base){
    if(mc.dir<0||!base)return -1;
    memcpy(base+0x100000,mc.saved,MC_BYTES);__sync_synchronize();
    return memcmp(base+0x100000,mc.saved,MC_BYTES)?-1:0;
}
static int mc_commit(const char *event){
    if(!memcmp(mc.work,mc.saved,MC_BYTES))return 0;
    if(!mc_valid(mc.work)||mc_read(mc.file,mc.verify)||memcmp(mc.saved,mc.verify,MC_BYTES)||
       mc_publish(mc.backup,mc.saved)||mc_publish(mc.file,mc.work)){
        printf("PSX_CARD WRITE_FAILED name=%s errno=%d\n",mc.file,errno);
        mc.failed=1;return -1;
    }
    memcpy(mc.saved,mc.work,MC_BYTES);mc_log(event,mc.saved);return 0;
}
static void mc_tick(const uint8_t *base,uint64_t now){
    if(mc.dir<0||mc.failed||now<mc.due)return;
    mc.due=now+32;
    __sync_synchronize();
    memcpy(mc.work+mc.pos,base+0x100000+mc.pos,MC_CHUNK);
    mc.pos+=MC_CHUNK;
    if(mc.pos<MC_BYTES)return;
    mc.pos=0;
    if(!memcmp(mc.work,mc.saved,MC_BYTES)||!mc_valid(mc.work)){mc.stable=0;return;}
    if(!mc.stable||memcmp(mc.work,mc.last,MC_BYTES)){
        memcpy(mc.last,mc.work,MC_BYTES);mc.stable=1;return;
    }
    if(++mc.stable>=3){
        __sync_synchronize();
        if(!memcmp(mc.work,base+0x100000,MC_BYTES))(void)mc_commit("AUTO");
        mc.stable=0;
    }
}
static int mc_finish(const uint8_t *base){
    if(mc.dir<0||mc.failed)return -1;
    __sync_synchronize();
    memcpy(mc.work,base+0x100000,MC_BYTES);
    if(mc_commit("DRAIN"))return -1;
    mc_log("CLEAN",mc.saved);return 0;
}
