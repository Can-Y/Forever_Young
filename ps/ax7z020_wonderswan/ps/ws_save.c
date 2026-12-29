#define _POSIX_C_SOURCE 200809L
#include "ws_save.h"
#include "../../ax7z020_linux/port/save_posix.h"
#include "../../ax7z020_nes/ps/src/network/fw_sha256.h"
#include <errno.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>

static int owns(const ws_lease *l, size_t n){
    return l && l->base==WS_ROM_BASE && l->mail && !l->mail->quarantined &&
           l->held && l->window && l->sync_device && l->capacity>=WS_SAVE_OFFSET+n &&
           l->held(l->ctx)==1;
}

static int safe_dir(const char *dir) {
    struct stat st;
    return dir && !lstat(dir,&st) && S_ISDIR(st.st_mode) && !(st.st_mode & 0022);
}

int ws_restore(ws_save_state *s, const ws_lease *l, const ws_cart_info *info, const char *dir){
    if(!s || s->loaded || !info || !dir || info->sram>sizeof s->initial ||
       info->bytes<65536 || info->bytes>ROM_V1_MAX || !owns(l,info->sram))return -1;
    s->length=info->sram;
    if(!s->length){s->loaded=1;return 0;}
    if((mkdir(dir,0700) && errno!=EEXIST) || !safe_dir(dir))return -1;
    fw_sha256 hash;
    uint8_t digest[32];
    static const char digits[]="0123456789abcdef";
    fw_sha256_init(&hash);
    for(uint32_t pos=0;pos<info->bytes;pos+=65536){
        if(!owns(l,s->length))return -1;
        fw_sha256_update(&hash,l->window+pos,info->bytes-pos>65536?65536:info->bytes-pos);
    }
    fw_sha256_finish(&hash,digest);
    for(unsigned i=0;i<32;i++){
        s->key[i*2]=digits[digest[i]>>4]; s->key[i*2+1]=digits[digest[i]&15];
    }
    memcpy(s->key+64,".sav",5);
    int rc=save_posix_load(dir,s->key,s->initial,s->length);
    if(rc<0 || !owns(l,s->length))return -1;
    if(rc==1)memset(s->initial,0xff,s->length);
    uint8_t *p=l->window+WS_SAVE_OFFSET;
    memcpy(p,s->initial,s->length);
    if(l->sync_device(l->ctx,p,s->length) || !owns(l,s->length))return -1;
    s->loaded=1;
    return 0;
}

int ws_commit(ws_save_state *s,const ws_lease *l,const char *dir){
    if(!s || !s->loaded || s->length>sizeof s->initial || !owns(l,s->length))return -1;
    if(!s->length){s->loaded=0;return 0;}
    if(!safe_dir(dir))return -1;
    uint8_t *copy=malloc(s->length);
    if(!copy)return -1;
    __sync_synchronize();
    memcpy(copy,l->window+WS_SAVE_OFFSET,s->length);
    __sync_synchronize();
    int rc=0;
    if(!owns(l,s->length))rc=-1;
    else if(memcmp(copy,s->initial,s->length))rc=save_posix_commit(dir,s->key,copy,s->length);
    free(copy);
    if(rc || !owns(l,s->length))return -1;
    s->loaded=0;
    return 0;
}
