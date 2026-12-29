/* Single reader/single writer. One complete state for each EV_SYN report. */
#pragma once
#include <stdint.h>
#include <string.h>
struct states27 {
    uint32_t value[32],time[32],latest,read,write;
    unsigned overflow,stale;
};
static inline void sync27(struct states27 *q,uint32_t bits){
    q->read=q->write=0;
    q->latest=bits;
}
static inline void push27(struct states27 *q,uint32_t now,uint32_t bits){
    if(bits==q->latest)return;
    if(q->write-q->read>=32){q->overflow++;sync27(q,bits);return;}
    q->latest=bits;
    q->value[q->write%32]=bits;
    q->time[q->write%32]=now;
    q->write++;
}
static inline unsigned next27(struct states27 *q,uint32_t now){
    while(q->read!=q->write){
        unsigned i=q->read++%32;
        if(now-q->time[i]<=80)return q->value[i];
        q->stale++;
    }
    return q->latest;
}

/* The poll loop can run many times per video frame. Preserve a brief edge
 * until the downstream frame sampler has had a chance to see it. */
struct pulse27 {
    uint32_t last,out,until[15];
    unsigned queued[15];
};
static inline unsigned hold27(struct pulse27 *s,uint32_t now,unsigned bits,int enabled){
    enum {SPAN=21};
    if(!enabled){
        memset(s,0,sizeof *s);
        return 0;
    }
    bits&=0x7eff; /* Guide belongs to the supervisor */
    unsigned down=bits&~s->last;
    s->last=bits;
    for(unsigned i=0;i<15;i++){
        unsigned k=1u<<i;
        if(!((bits|s->out)&k)&&!s->queued[i])continue;
        unsigned dir=k&0xf0;
        unsigned opposite=(k&0x50)?k<<1:k>>1;
        if(dir && (bits&opposite) && !(bits&k)){
            s->out&=~k;s->queued[i]=0;continue;
        }
        if((s->out&k) && (down&k) && !dir && s->queued[i]<2)s->queued[i]++;
        if(s->out&k){
            if((!(bits&k)||s->queued[i]) && (int32_t)(now-s->until[i])>=0){
                s->out&=~k;
                if(s->queued[i])s->until[i]=now+SPAN;
            }
        }else if(s->queued[i]){
            if((int32_t)(now-s->until[i])>=0){
                s->out|=k;s->queued[i]--;s->until[i]=now+SPAN;
            }
        }else if(bits&k){
            s->out|=k;s->until[i]=now+SPAN;
        }
    }
    return s->out;
}

