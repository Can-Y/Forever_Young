#include "video_pixels.h"
#if defined(AX7020_TV_MENU) && defined(__arm__) && defined(__ARMEL__)
/* AX7020 Cortex-A9: pack 16 XRGB pixels into 48 consecutive BGR bytes.
 * This path only targets the Linux TV build, never the bare-metal cores. */
#pragma GCC push_options
#pragma GCC target("fpu=neon")
#include <arm_neon.h>
static void pack_tv_rows(uint8_t *dst, uint32_t ds, const uint32_t *src,
                         uint32_t ss, uint32_t w, uint32_t h) {
    for(uint32_t y=0;y<h;y++){
        for(uint32_t x=0;x<w;x+=16){
            uint8x16x4_t in=vld4q_u8((const uint8_t *)(src+x));
            uint8x16x3_t out={{in.val[0],in.val[1],in.val[2]}};
            vst3q_u8(dst+x*3,out);
        }
        if(y+1<h){src+=ss;dst+=ds;}
    }
}
#pragma GCC pop_options
#endif
API int video_pack_rgb24(uint8_t *dst, uint32_t ds, const uint32_t *src,
                         uint32_t ss, uint32_t w, uint32_t h) {
    uint32_t x,y,c;
    if(!dst || !src || !w || !h || w>0x55555555u || ds<w*3u || ss<w) return -1;
#if defined(AX7020_TV_MENU) && defined(__arm__) && defined(__ARMEL__)
    if(!(w&15u) && !((uintptr_t)dst&15u) && !(ds&15u)){
        pack_tv_rows(dst,ds,src,ss,w,h);
        return 0;
    }
#endif
    for(y=0;y<h;y++) {
        for(x=0;x<w;x++) {
            c=src[x];dst[x*3]=c;dst[x*3+1]=c>>8;dst[x*3+2]=c>>16;
        }
        if(y+1<h) { src+=ss;dst+=ds; }
    }
    return 0;
}
