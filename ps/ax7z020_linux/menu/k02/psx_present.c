#define _POSIX_C_SOURCE 200809L
#include "psx_present.h"
#define TV24_CAPTURED_TAG 1
#include "tv_full.h"
#include "menu.h"
static int full_mode;
#include <pthread.h>
#include <stdatomic.h>
#include <stdio.h>
#include <string.h>
#include <time.h>

/* Expand 640x480 by exactly 9/4 in both axes. One source group of four
 * becomes 00 11 222 33. There is no drift at either edge. The screen was
 * cleared at load and the two 240-pixel pillarboxes are never overwritten. */
void psx_scale_frame(unsigned char *screen,size_t stride,const unsigned char *src){
    if(full_mode){
        tv23_expand(screen,stride,1920,1080,src,640,640,480,0,0);
        __sync_synchronize();return;
    }
    unsigned char line[1440*3] __attribute__((aligned(64)));
    unsigned out_y=0;
    for(unsigned y=0;y<480;y++){
        unsigned char *p=line;
        for(unsigned x=0;x<640;x+=4,src+=12,p+=27){
            memcpy(p,src,3);     memcpy(p+3,src,3);
            memcpy(p+6,src+3,3); memcpy(p+9,src+3,3);
            memcpy(p+12,src+6,3);memcpy(p+15,src+6,3);memcpy(p+18,src+6,3);
            memcpy(p+21,src+9,3);memcpy(p+24,src+9,3);
        }
        unsigned repeat=(y%4==2)?3:2;
        for(unsigned j=0;j<repeat;j++)memcpy(screen+(out_y++)*stride+240*3,line,sizeof line);
    }
    __sync_synchronize();
}

/* One in progress, one replaceable pending image and one free buffer.
 * Never queue uncached DDR pointers to the worker. A late renderer loses
 * at most the pending image and cannot block the emulated CD drive. */
#include "weave24.h"
static struct weave24 parity;
static psx_frame woven[3] __attribute__((aligned(64)));
static int paired[3];
static psx_frame pool[3] __attribute__((aligned(64)));
psx_frame *psx_latest=&pool[0];
static pthread_mutex_t lock=PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t wake=PTHREAD_COND_INITIALIZER;
static pthread_t worker;
static int drawing=-1,queued=-1,closing,started;
static unsigned char *fb;
static size_t pitch;
static _Atomic unsigned shown;
static unsigned replaced,max_copy,max_paint;
static unsigned tail_errors,copy_errors,raw_checks;
static uint64_t copy_us,paint_us;

static uint64_t micros_now(void){
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC,&t);
    return (uint64_t)t.tv_sec*1000000u+t.tv_nsec/1000;
}

#include "edge23.h"
extern int k23_edge_game(void);
static struct edge23 edge_state;
static int edge_enabled;
static psx_frame edge_copy;
static void *present(void *unused){
    (void)unused;
    pthread_mutex_lock(&lock);
    for(;;){
        while(queued<0&&!closing)pthread_cond_wait(&wake,&lock);
        if(queued<0)break;
        drawing=queued;
        queued=-1;
        pthread_mutex_unlock(&lock);
        uint64_t t=micros_now();
        if(edge_enabled){
            memcpy(edge_copy,pool[drawing],sizeof edge_copy);
            edge23_present(&edge_state,edge_copy);
            psx_scale_frame(fb,pitch,edge_copy);
        }else psx_scale_frame(fb,pitch,paired[drawing]?woven[drawing]:pool[drawing]);
        unsigned us=(unsigned)(micros_now()-t);
        paint_us+=us;
        if(us>max_paint)max_paint=us;
        atomic_fetch_add(&shown,1);
        pthread_mutex_lock(&lock);
        drawing=-1;
    }
    pthread_mutex_unlock(&lock);
    return NULL;
}

int psx_display_start(unsigned char *screen,size_t stride){
    if(started||!screen||stride<5760)return -1;
    memset(&parity,0,sizeof parity);full_mode=menu_scale_enabled();
    edge_enabled=k23_edge_game();printf("TV24_EDGE soft=%d\n",edge_enabled);memset(&edge_state,0,sizeof edge_state);
    printf("TV23_PSX full=%d width=%d height=1080\n",full_mode,full_mode?1920:1440);
    fb=screen;pitch=stride;closing=0;queued=drawing=-1;
    replaced=max_copy=max_paint=0;copy_us=paint_us=0;
    tail_errors=copy_errors=raw_checks=0;
    atomic_store(&shown,0);
    if(pthread_create(&worker,NULL,present,NULL))return -1;
    started=1;
    return 0;
}

void psx_submit_frame(const unsigned char *completed,unsigned tag){
    pthread_mutex_lock(&lock);
    int free_slot=0;
    while(free_slot==drawing||free_slot==queued)free_slot++;
    pthread_mutex_unlock(&lock);
    uint64_t start=micros_now();
    memcpy(pool[free_slot],completed,sizeof(psx_frame));
    /* Read-only diagnostics. Each R5 field ends in two samples of its last
     * row. Compare raw DDR (including the last burst) before queuing. */
    const volatile uint8_t *raw=completed;
    unsigned row_diff=0,copy_diff=0;
    for(unsigned i=sizeof(psx_frame)-64;i<sizeof(psx_frame);i++){
        uint8_t value=raw[i];
        row_diff|=value^raw[i-1920];
        copy_diff|=value^pool[free_slot][i];
    }
    raw_checks++;
    tail_errors+=row_diff!=0;
    copy_errors+=copy_diff!=0;
    unsigned us=(unsigned)(micros_now()-start);
    copy_us+=us;
    if(us>max_copy)max_copy=us;
    paired[free_slot]=weave24_pair(&parity,tag,pool[free_slot],woven[free_slot],start);
    psx_latest=&pool[free_slot];
    pthread_mutex_lock(&lock);
    if(queued>=0)replaced++;
    queued=free_slot;
    pthread_cond_signal(&wake);
    pthread_mutex_unlock(&lock);
}

int psx_display_stop(void){
    if(!started)return -1;
    pthread_mutex_lock(&lock);
    closing=1;
    pthread_cond_signal(&wake);
    pthread_mutex_unlock(&lock);
    if(pthread_join(worker,NULL))return -1;
    if(edge_enabled)printf("TV23_EDGE corrected=%u\n",edge_state.repairs);
    started=0;
    return 0;
}

unsigned psx_display_count(void){return atomic_load(&shown);}

void psx_display_stats(void){
    unsigned n=psx_display_count();
    printf("TV24_FIELDS total=%u paired=%u missed=%u reused=%u\n",parity.interlaced,parity.count,parity.missed,parity.reused);
    printf("PSX_RAW_TAIL frames=%u row_errors=%u copy_errors=%u\n",raw_checks,tail_errors,copy_errors);
    printf("PSX_DISPLAY shown=%u replaced=%u copy_us=%u paint_us=%u max_copy_us=%u max_paint_us=%u\n",
        n,replaced,(unsigned)(copy_us/(n+replaced?n+replaced:1)),
        (unsigned)(paint_us/(n?n:1)),max_copy,max_paint);
}
