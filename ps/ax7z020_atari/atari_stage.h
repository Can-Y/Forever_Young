#ifndef AX7020_ATARI_STAGE_H
#define AX7020_ATARI_STAGE_H
#include "../common/rom_window.h"
#include "../ax7z020_linux/port/rom_source.h"

/* Expand before SET. The shared hardware window must contain exactly the
 * byte at each possible address, even on the very first reset vector read. */
static inline int atari_stage(int fd,uint32_t size,unsigned machine,const rom_window_ops *ops,
                              void *buffer,size_t cap,uint32_t base,uint32_t *bytes,uint32_t *mask){
    unsigned char h[128],*dst=buffer;
    uint32_t skip=0,span=size;
    if(!bytes || !mask || !buffer || base!=0x08000000 || !ops || !ops->held_and_drained ||
       !ops->flush || !ops->set_rom || !ops->invalidate)return -1;
    *bytes=*mask=0;
    if(machine==1){
        if(size<2048 || size>32768 || (size & (size-1)))return -1;
    }else if(machine==2){
        if(size<4096 || size>32768 || (size & (size-1)))return -1;
        span=32768;
    }else if(machine==3){
        if(size%16384==128){
            if(rom_read_at(fd,size,0,h,sizeof h) || memcmp(h+1,"ATARI7800",9) ||
               h[0]<1 || h[0]>4 || (h[57]&1))return -1;
            uint32_t n=((uint32_t)h[49]<<24)|((uint32_t)h[50]<<16)|((uint32_t)h[51]<<8)|h[52];
            if(n!=size-128)return -1;
            /* Linear or 128K SuperGame. Reject declared cartridge RAM,
             * extra audio chips, interrupts and special banksets. */
            if(h[0]==4){
                if(h[66] || h[67] || h[68] || h[69])return -1;
                if(n==131072 ? (h[64]!=1 || (h[65] && h[65]!=5)) : (h[64] || h[65]))return -1;
            }else if(h[53] || (n==131072 ? (h[54]!=2 && h[54]!=18) : h[54]!=0))return -1;
            skip=128;
        }
        uint32_t n=size-skip;
        if(n!=16384 && n!=32768 && n!=49152 && n!=131072)return -1;
        span=n==131072 ? n : 65536;
    }else return -1;
    if(span>cap)return -1;
    const uint32_t n=size-skip;
    unsigned start=machine==3 ? span-n : 0;
    if(ops->held_and_drained(ops->ctx)!=1)return -1;
    if(start)memset(dst,0xff,start);
    for(unsigned i=0;i<n;i+=4096){
        unsigned chunk=n-i<4096?n-i:4096;
        if(ops->held_and_drained(ops->ctx)!=1 || rom_read_at(fd,size,skip+i,dst+start+i,chunk))return -1;
    }
    if(ops->held_and_drained(ops->ctx)!=1)return -1;
    if(machine==2){
        unsigned pc=dst[n-2]+256u*dst[n-1];
        if(pc<0x4000 || pc>=0xc000)return -1;
        if(n==16384 && pc<0x8000){
            /* Two 8K chips, AABB. Pre-expanded 32K bypasses this heuristic. */
            memcpy(dst+16384,dst+8192,8192);
            memcpy(dst+24576,dst+8192,8192);
            memcpy(dst+8192,dst,8192);
        }else for(unsigned i=n;i<span;i+=n)memcpy(dst+i,dst,n);
    }else{
        unsigned pc=dst[span-4]+256u*dst[span-3];
        if(pc==0xffff || (machine==1 ? !(pc&0x1000) : pc<start || pc<0x4000))return -1;
    }
    if(ops->held_and_drained(ops->ctx)!=1 || ops->flush(ops->ctx,dst,span) ||
       ops->held_and_drained(ops->ctx)!=1 || ops->set_rom(ops->ctx,base,span-1,machine-1) ||
       ops->held_and_drained(ops->ctx)!=1 || ops->invalidate(ops->ctx) ||
       ops->held_and_drained(ops->ctx)!=1)return -1;
    *bytes=n;*mask=span-1;
    return 0;
}
#endif
