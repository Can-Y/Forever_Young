/* Expand the selected source rectangle by nearest neighbour. RGB24, no
 * framebuffer reads. Use only the current scanout extent (720p or 1080p). */
#pragma once
#include <stdint.h>
#include <string.h>
static inline void tv23_row(uint8_t *out,unsigned dw,const uint8_t *in,unsigned w,int swap){
    unsigned x=0,frac=0;
    for(unsigned i=0;i<dw;i++,out+=3){
        const uint8_t *p=in+3*x;
        out[0]=p[swap?2:0];out[1]=p[1];out[2]=p[swap?0:2];
        frac+=w;
        if(frac>=dw){x++;frac-=dw;}
    }
}
static inline void tv23_expand(uint8_t *dst,unsigned stride,unsigned dw,unsigned dh,
                              const uint8_t *src,unsigned pitch,unsigned w,unsigned h,int swap,int rot){
    uint8_t row[1920*3] __attribute__((aligned(64)));
    uint8_t col[640*3] __attribute__((aligned(64)));
    unsigned sy=0,frac=0,last=~0u;
    for(unsigned y=0;y<dh;y++){
        if(sy!=last){
            if(rot){
                for(unsigned i=0;i<h;i++)
                    memcpy(col+i*3,src+3*((rot==2?h-1-i:i)*pitch+(rot==2?sy:w-1-sy)),3);
                tv23_row(row,dw,col,h,swap);
            }else{
                /* Capture memory may be uncached. Read each input row once,
                 * instead of reloading every pixel up to twelve times. */
                memcpy(col,src+sy*pitch*3,w*3);
                tv23_row(row,dw,col,w,swap);
            }
            last=sy;
        }
        memcpy(dst+stride*y,row,3*dw);
        frac+=rot?w:h;
        if(frac>=dh){sy++;frac-=dh;}
    }
}
static inline int tv23_lit(const uint8_t *p,unsigned n){
    for(unsigned i=0;i<n;i++)if(p[i])return 1;
    return 0;
}
/* WS and Lynx expose a padded 256x192 frame, with distinct coordinates for
 * landscape and portrait. Never discard lit pixels at the top or bottom. */
static inline void tv23_handheld(const uint8_t **src,unsigned *w,unsigned *h,int ws,int *portrait){
    unsigned top=ws?24:14,bottom=ws?168:177,pad=ws?66:67;
    const uint8_t *p=*src;
    if(tv23_lit(p,768*top)||tv23_lit(p+768*bottom,768*(192-bottom))) *portrait=1;
    else if(*portrait){
        for(unsigned y=top;y<bottom;y++){
            if(tv23_lit(p+y*768,pad*3)||tv23_lit(p+y*768+(256-pad)*3,pad*3)){
                *portrait=0;break;
            }
        }
    }
    if(*portrait){*src+=pad*3;*w=256-2*pad;*h=192;}
    else{*src+=top*768+(ws?48:0);*w=ws?224:256;*h=bottom-top;}
}
