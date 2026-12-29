#pragma once
#include <stdint.h>
/* Shared split32 layout, plus the two PSX trigger bits. */
static inline uint32_t pad_decode(const unsigned char *p,int n){
    if(n!=20||p[0]!=0||p[1]!=20)return 0;
    unsigned lo=p[2],hi=p[3];
    int x=(int16_t)(p[6]|(p[7]<<8)), y=(int16_t)(p[8]|(p[9]<<8));
    return ((lo&15)<<4) | ((lo&16)>>1) | ((lo&32)>>3)
        | ((hi&48)>>4) | ((hi&192)<<5) | ((hi&3)<<9) | ((hi&4)<<6)
        | (x>13107?128u:x< -13107?64u:0u)
        | (y>13107?16u:y< -13107?32u:0u)
        | (p[4]>=128?8192u:0u) | (p[5]>=128?16384u:0u);
}
static inline uint32_t pad_legacy(uint32_t bits){
    return (bits&2047u)|((bits&6144u)>>9);
}
static inline unsigned psx_triggers(uint32_t bits){
    return (bits&0x6000u)>>1;
}
