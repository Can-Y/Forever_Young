/* R5c outputs a 480-line enlargement of each field. Only the capture thread
 * owns this cache. Keep one native-resolution copy of each parity. Never
 * modify psx_latest or the DMA retirement buffer. */
#pragma once
#include <stdint.h>
#include <string.h>
enum { WEAVE_PITCH=640*3, WEAVE_MAX=314 };
struct weave24 {
    unsigned shape,valid,count,interlaced,missed,reused;
    unsigned last,tag[2];
    uint64_t time[2];
    unsigned char saved[2][WEAVE_MAX*WEAVE_PITCH];
};
static inline int weave24_pair(struct weave24 *w,unsigned s,
                               const unsigned char *raw,unsigned char *dst,
                               uint64_t us){
    const unsigned width=s&1023, rows=(s>>10)&511, expected=(s>>19)&511;
    const unsigned mode=s&0x0fffffffu, odd=(s>>30)&1, other=odd^1;
    if(!(s>>31)||rows!=expected||rows<160||rows>WEAVE_MAX||!width){
        w->valid=0;
        return 0;
    }
    w->interlaced++;
    if(w->shape!=mode)w->valid=0;
    w->shape=mode;
    int have=(w->valid&(1u<<other))!=0;
    /* Never weave two copies of the same field. If the consumer skipped
     * one field, a repeated parity need not switch the output back to bob.
     * Keep a complementary field for up to 3 NTSC / PAL intervals. With a
     * static image, permit a longer interval only after a bitwise comparison. */
    uint64_t age=us-w->time[other];
    unsigned max_age=250000;
#ifdef TV24_CAPTURED_TAG
    /* The PL latched this tag with the committed DMA slot. A consumer
     * running at half rate can receive one parity for >300 ms. Extend
     * only a continuous run of duplicates. Every field past 65 ms must
     * still pass the full native-raster comparison below. */
    if(w->valid==3 && w->last==odd && us>=w->time[odd] &&
       us-w->time[odd]<=65000)max_age=750000;
#endif
    if(have && (us<w->time[other] || age>max_age))have=0;
    int compare=have && age>65000;
    if(compare && !(w->valid&(1u<<odd)))have=0;
    if(have && ((((s>>28)-w->tag[other])&1)==0))have=0;
    for(unsigned row=0;row<rows;row++){
        unsigned from=((2*row+1)*240)/rows;
        unsigned char *p=w->saved[odd]+row*WEAVE_PITCH;
        const unsigned char *q=raw+from*WEAVE_PITCH;
        if(compare && have && memcmp(p,q,WEAVE_PITCH))have=0;
        memcpy(p,q,WEAVE_PITCH);
    }
    if(have){
        for(unsigned y=0;y<480;y++){
            unsigned line=((2*y+1)*rows)/480;
            memcpy(dst+y*WEAVE_PITCH,w->saved[line&1]+(line/2)*WEAVE_PITCH,WEAVE_PITCH);
        }
        if(w->last==odd)w->reused++;
        w->count++;
    }else{
        w->valid=0;
        w->missed++;
    }
    w->valid|=1u<<odd;
    w->last=odd;
    w->tag[odd]=(s>>28)&3;
    w->time[odd]=us;
    return have;
}
