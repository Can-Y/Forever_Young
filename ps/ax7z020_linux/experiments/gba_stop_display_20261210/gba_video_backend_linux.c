#include "gba_video_backend_linux.h"
#include <string.h>
static int live(void*v){struct gba_video_backend_linux*b=v;return b&&!b->fault&&b->guard&&b->guard(b->ctx)==1;}
static int clean(void*v,uint32_t a,uint32_t n){struct gba_video_backend_linux*b=v;if(!live(b)||b->clean(b->ctx,a,n)||!live(b)){if(b)b->fault=1;return -1;}return 0;}
static int stop(void*v){struct gba_video_backend_linux*b=v;int r;if(!live(b))return -1;r=b->stop_menu(b->ctx);if(r<0||r>1||!live(b)){b->fault=1;return -1;}return r;}
static int scale(void*v,int en){struct gba_video_backend_linux*b=v;if(!live(b)||gba_scaler_linux_apply(&b->scale,en)||!live(b)){if(b)b->fault=1;return -1;}return 0;}
static int restore(void*v){struct gba_video_backend_linux*b=v;if(!live(b)||b->restore_menu(b->ctx)||!live(b)){if(b)b->fault=1;return -1;}return 0;}
int gba_video_backend_linux_init(struct gba_video_backend_linux*b,volatile void*gpio,size_t gs,volatile void*dma,size_t ds,volatile void*mb,size_t ms,void*ctx,int (*guard)(void *),int (*clean_fn)(void *,uint32_t,uint32_t),int (*stop_fn)(void *),int (*restore_fn)(void *),unsigned full,uint64_t timeout){
 if(!b||!guard||!clean_fn||!stop_fn||!restore_fn||guard(ctx)!=1)return -1;
 memset(b,0,sizeof(*b));b->ctx=ctx;b->guard=guard;b->clean=clean_fn;b->stop_menu=stop_fn;b->restore_menu=restore_fn;
 if(gba_scaler_linux_init(&b->scale,gpio,gs,b,live,full,timeout)||gba_video_mmio_init(&b->mmio,gpio,gs,dma,ds,mb,ms,b,live,clean,stop,scale,restore)){b->fault=1;return -1;}return 0;
}
