/* R5c SCUS-94154 occasionally emits a field with zero-filled wedges at
 * the left border. Only repair a widespread dropout when the adjoining
 * textured background is byte-identical. Never alter raw capture buffers. */
#pragma once
#include <stdint.h>
#include <string.h>
enum {EDGE_WIDTH=64,EDGE_REF=48,EDGE_ROWS=480};
struct edge23 {
    uint8_t ref[EDGE_ROWS][(EDGE_WIDTH+EDGE_REF)*3];
    unsigned ready,held,repairs;
};
static inline int edge23_lost(const uint8_t *p,const uint8_t *ref){
    unsigned i=0;
    if(p[0]|p[1]|p[2])return 0;
    while(i<EDGE_WIDTH*3 && !(p[i]|p[i+1]|p[i+2]))i+=3;
    if(!i||i>=EDGE_WIDTH*3||memcmp(p+3*EDGE_WIDTH,ref+3*EDGE_WIDTH,3*EDGE_REF))return 0;
    unsigned light=0;
    for(unsigned x=3*EDGE_WIDTH;x<3*(EDGE_WIDTH+EDGE_REF);x++)light|=p[x];
    if(light<16||!memcmp(p,ref,i))return 0;
    return (int)i;
}
static inline unsigned edge23_present(struct edge23 *s,uint8_t *rgb){
    unsigned valid=0,lost=0;
    uint16_t prefix[EDGE_ROWS];
    if(s->ready&&s->held<20){
        for(unsigned y=0;y<EDGE_ROWS;y++){
            uint8_t *p=rgb+y*1920;
            valid+=!memcmp(p+3*EDGE_WIDTH,s->ref[y]+3*EDGE_WIDTH,EDGE_REF*3);
            prefix[y]=(uint16_t)edge23_lost(p,s->ref[y]);
            lost+=prefix[y]!=0;
        }
        if(valid>=EDGE_ROWS*3/4 && lost>=32){
            for(unsigned y=0;y<EDGE_ROWS;y++){
                if(prefix[y])memcpy(rgb+y*1920,s->ref[y],prefix[y]);
            }
            s->held++;s->repairs++;return lost;
        }
    }
    for(unsigned y=0;y<EDGE_ROWS;y++)memcpy(s->ref[y],rgb+y*1920,sizeof s->ref[0]);
    s->ready=1;s->held=0;return 0;
}
