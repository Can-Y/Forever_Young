#define _POSIX_C_SOURCE 200809L
#include "gba_scaler_linux.h"
#include <errno.h>
#include <string.h>
#include <time.h>
static int guard(void*v){struct gba_scaler_linux*s=v;uint32_t dir,dir2;
 if(!s||s->fault||s->guard(s->ctx)!=1)return 0;
 __sync_synchronize();dir=*(volatile uint32_t *)(s->gpio+4);dir2=*(volatile uint32_t *)(s->gpio+12);__sync_synchronize();
 /* AXI GPIO's fixed-direction implementation reads both TRI registers as
  * all ones, including channel 1 configured C_ALL_OUTPUTS=1. The verified
  * bitstream identity/HWH, not TRI readback alone, establishes direction. */
 if(dir!=0xffffffffu||dir2!=0xffffffffu||s->guard(s->ctx)!=1){s->fault=1;return 0;}return 1;
}
static int rd(void*v,uint32_t*x){struct gba_scaler_linux*s=v;if(!guard(s)||!x)return -1;__sync_synchronize();*x=*(volatile uint32_t *)s->gpio;__sync_synchronize();return guard(s)?0:-1;}
static int wr(void*v,uint32_t x){struct gba_scaler_linux*s=v;if(!guard(s))return -1;__sync_synchronize();*(volatile uint32_t *)s->gpio=x;__sync_synchronize();return guard(s)?0:-1;}
static int ack(void*v,unsigned e,unsigned f){struct gba_scaler_linux*s=v;return guard(s)?gba_scaler_status_ack(&s->status,e,f):-1;}
static int now(void*v,uint64_t*t){struct timespec ts;(void)v;if(!t||clock_gettime(CLOCK_MONOTONIC,&ts))return -1;*t=(uint64_t)ts.tv_sec*1000u+(uint64_t)ts.tv_nsec/1000000u;return 0;}
static int wait_tick(void*v){struct timespec t={0,1000000};(void)v;return nanosleep(&t,0)&&errno!=EINTR?-1:0;}
int gba_scaler_linux_init(struct gba_scaler_linux*s,volatile void*g,size_t n,void*ctx,int (*owner)(void *),unsigned full,uint64_t timeout){struct gba_scaler_gpio_ops o;
 if(!s||!g||((uintptr_t)g&3u)||n<16||!owner||owner(ctx)!=1)return -1;
 memset(s,0,sizeof(*s));s->gpio=g;s->ctx=ctx;s->guard=owner;if(!guard(s))return -1;
 if(gba_scaler_status_init(&s->status,g,n,s,guard))return -1;
 o=(struct gba_scaler_gpio_ops){s,guard,rd,wr,ack,now,wait_tick};return gba_scaler_gpio_init(&s->policy,&o,full,timeout);
}
int gba_scaler_linux_apply(void*v,int enabled){struct gba_scaler_linux*s=v;int r;if(!s)return -1;r=gba_scaler_gpio_apply(&s->policy,enabled);if(r)s->fault=1;return r;}
