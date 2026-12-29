/* Optional display data. Read only after discovery, never in the draw loop.
 * A missing or malformed image has no effect on package admission. */
#include "rom_catalog.h"
#include <stdlib.h>

static uint16_t *system_art[MENU_SLOT_MAX];
const uint16_t *package_art(unsigned slot){
    return slot && slot<=package_count()?system_art[slot-1]:NULL;
}
static void system_art_reset(void){
    for(unsigned i=0;i<MENU_SLOT_MAX;i++){
        free(system_art[i]);
        system_art[i]=NULL;
    }
}
static uint32_t art_le32(const uint8_t *b){
    return b[0]|((uint32_t)b[1]<<8)|((uint32_t)b[2]<<16)|((uint32_t)b[3]<<24);
}
static uint16_t *system_art_decode(int fd){
    struct stat st;
    uint8_t h[54];
    if(fstat(fd,&st) || !S_ISREG(st.st_mode) || read(fd,h,sizeof h)!=sizeof h ||
       h[0]!='B' || h[1]!='M' || art_le32(h+10)!=54 || art_le32(h+14)!=40 ||
       art_le32(h+26)!=0x00180001 || art_le32(h+30))return NULL;
    unsigned w=art_le32(h+18),height=art_le32(h+22);
    int top_down=(height>>31)!=0;
    if(top_down)height=0u-height;
    if(!w || w>1024 || !height || height>1024)return NULL;
    unsigned stride=(w*3+3)&~3u,bytes=stride*height;
    if(st.st_size!=(off_t)(54+bytes))return NULL;
    uint8_t *raw=malloc(bytes);
    if(!raw)return NULL;
    for(unsigned got=0;got<bytes;){
        ssize_t n=read(fd,raw+got,bytes-got);
        if(n<=0){free(raw);return NULL;}
        got+=(unsigned)n;
    }
    const unsigned W=SYSTEM_ART_WIDTH,H=SYSTEM_ART_HEIGHT;
    unsigned cw=w,ch=height;
    if(w*H>height*W)cw=height*W/H;
    else ch=w*H/W;
    uint16_t *tile=malloc(W*H*sizeof *tile);
    if(tile)for(unsigned y=0;y<H;y++){
        unsigned sy=(height-ch)/2+y*ch/H;
        const uint8_t *row=raw+(top_down?sy:height-1-sy)*stride;
        for(unsigned x=0;x<W;x++){
            const uint8_t *b=row+3*((w-cw)/2+x*cw/W);
            tile[y*W+x]=(uint16_t)(((b[2]&248)<<8)|((b[1]&252)<<3)|(b[0]>>3));
        }
    }
    free(raw);
    return tile;
}
static void system_art_load(int parent){
    for(unsigned i=0;i<package_count();i++){
        struct rom_target target;
        if(system_art[i] || rom_target_at(i+1,&target))continue;
        int dir=openat(parent,target.id,O_DIRECTORY|O_NOFOLLOW|O_RDONLY|O_CLOEXEC);
        if(dir<0)continue;
        int fd=openat(dir,"cover.bmp",O_RDONLY|O_NOFOLLOW|O_CLOEXEC|O_NONBLOCK);
        close(dir);
        if(fd<0)continue;
        system_art[i]=system_art_decode(fd);
        close(fd);
        printf("SYSTEM_ART id=%s loaded=%u\n",target.id,system_art[i]!=NULL);
    }
}
