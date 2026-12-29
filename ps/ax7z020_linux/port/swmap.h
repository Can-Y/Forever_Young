#pragma once
#include <stdint.h>
/* 0x30 full report. G3 V2 reports printed A as bit 3, Home as bit 4. */
static inline uint32_t sw_decode(const unsigned char *p,int n){
    if(n<12||p[0]!=0x30)return 0;
    unsigned a=p[3],c=p[4],d=p[5];
    int x=p[6]|((p[7]&15)<<8), y=(p[7]>>4)|(p[8]<<4);
    return ((a&8)>>3)|((a&4)>>1)|((a&2)<<10)|((a&1)<<12)|
        ((c&3)<<2)|((c&16)<<4)|((d&2)<<3)|((d&1)<<5)|((d&8)<<3)|((d&4)<<5)|
        ((d&64)<<3)|((a&64)<<4)|((d&128)<<6)|((a&128)<<7)|
        (x>2867?128u:x<1228?64u:0u)|(y>2867?16u:y<1228?32u:0u);
}
