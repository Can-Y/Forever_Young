#pragma once
#include <stdint.h>
/* Single-producer / single-consumer in the existing shared anonymous mapping.
 * Only replay fresh transitions in the same menu, never in a game. */
struct radio_event {uint32_t time,bits,epoch;};
struct pad_queue {
    uint32_t bits,head,tail,epoch;
    struct radio_event events[16];
};
#define QLOAD(x) __atomic_load_n(&(x),__ATOMIC_ACQUIRE)
#define QSTORE(x,v) __atomic_store_n(&(x),(v),__ATOMIC_RELEASE)
static inline void pad_publish(struct pad_queue *q,uint32_t bits,uint32_t now){
    uint32_t epoch=QLOAD(q->epoch),h=QLOAD(q->head);
    if(bits==QLOAD(q->bits))return;
    if(epoch && h-QLOAD(q->tail)<16){
        q->events[h%16]=(struct radio_event){now,bits,epoch};
        QSTORE(q->bits,bits);
        QSTORE(q->head,h+1);
        return;
    }
    QSTORE(q->bits,bits);
}
static inline uint32_t pad_consume(struct pad_queue *q,uint32_t now){
    uint32_t t=QLOAD(q->tail),h=QLOAD(q->head),epoch=QLOAD(q->epoch);
    if(!epoch||h-t>=16){QSTORE(q->tail,h);return QLOAD(q->bits);}
    while(t!=h){
        struct radio_event v=q->events[t++%16];
        QSTORE(q->tail,t);
        if(v.epoch==epoch && (int32_t)(now-v.time)<=300)return v.bits;
    }
    return QLOAD(q->bits);
}

static inline uint32_t game_consume27(struct pad_queue *q,uint32_t now){
    uint32_t t=QLOAD(q->tail),h=QLOAD(q->head),epoch=QLOAD(q->epoch);
    if(!epoch||h-t>=16){QSTORE(q->tail,h);return QLOAD(q->bits);}
    while(t!=h){
        struct radio_event v=q->events[t++%16];
        QSTORE(q->tail,t);
        if(v.epoch==epoch && (int32_t)(now-v.time)<=80)return v.bits;
    }
    return QLOAD(q->bits);
}
