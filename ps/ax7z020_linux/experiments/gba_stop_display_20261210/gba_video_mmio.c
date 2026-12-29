#include "gba_video_mmio.h"
#include <string.h>
static int live(struct gba_video_mmio*m){if(!m||m->fault||!m->guard||m->guard(m->ctx)!=1){if(m)m->fault=1;return 0;}return 1;}
static uint32_t load(volatile uint8_t*p,unsigned o){uint32_t v;__sync_synchronize();v=*(volatile uint32_t *)(p+o);__sync_synchronize();return v;}
static void store(volatile uint8_t*p,unsigned o,uint32_t x){__sync_synchronize();*(volatile uint32_t *)(p+o)=x;__sync_synchronize();}
static int mread(void*v,unsigned o,unsigned*out){struct gba_video_mmio*m=v;if(!live(m)||!out||(o!=0x30&&o!=0x34&&o!=0x50&&o!=0x54)||(load(m->mb,0x38)&3u)!=2u){if(m)m->fault=1;return -1;}*out=load(m->mb,o);if(!live(m)||(load(m->mb,0x38)&3u)!=2u){m->fault=1;return -1;}return 0;}
static int mwrite(void*v,unsigned o,unsigned x){struct gba_video_mmio*m=v;if(!live(m)||(o!=0x20&&o!=0x24&&o!=0x28&&o!=0x2c&&o!=0x30&&o!=0x3c)||(load(m->mb,0x38)&3u)!=2u){if(m)m->fault=1;return -1;}store(m->mb,o,x);if(!live(m)||(load(m->mb,0x38)&3u)!=2u){m->fault=1;return -1;}return 0;}
static int lease(void*v){return live(v);}
static int gpio_read(void*v,uint32_t*out){struct gba_video_mmio*m=v;if(!live(m)||!out)return -1;*out=load(m->gpio,0);return live(m)?0:-1;}
static int gpio_write(void*v,uint32_t x){struct gba_video_mmio*m=v;if(!live(m))return -1;store(m->gpio,0,x);return live(m)?0:-1;}
static uint32_t dma_read(void*v,unsigned o){struct gba_video_mmio*m=v;uint32_t r;if(!live(m)||(o!=0&&o!=4&&o!=0x28)){if(m)m->fault=1;return 0;}r=load(m->dma,o);return live(m)?r:0;}
static int dma_write(void*v,unsigned o,uint32_t x){struct gba_video_mmio*m=v;if(!live(m)||(o!=0&&o!=0x28&&o!=0x50&&o!=0x54&&o!=0x58&&o!=0x5c&&o!=0x60&&o!=0x64)){if(m)m->fault=1;return -1;}store(m->dma,o,x);return live(m)?0:-1;}
static int fence(void*v,unsigned op,uint32_t frame){struct gba_video_mmio*m=v;int r;if(!live(m))return -1;
 if(op==NES_FENCE_ENTER)r=gb_mm2s_mailbox_enter(&m->mailbox);else if(op==NES_FENCE_PREPARE)r=gb_mm2s_mailbox_prepare(&m->mailbox,frame);else if(op==NES_FENCE_RETIRE)r=gb_mm2s_mailbox_retire(&m->mailbox,frame);else if(op==NES_FENCE_EXIT)r=gb_mm2s_mailbox_exit(&m->mailbox);else return -1;
 if(r<0||!live(m)){m->fault=1;return -1;}return r?0:1;
}
static int clean(void*v,uint32_t a,uint32_t n){struct gba_video_mmio*m=v;if(!live(m)||m->clean(m->ctx,a,n)||!live(m))return -1;return 0;}
static int stop_menu(void*v){struct gba_video_mmio*m=v;int r;if(!live(m))return -1;r=m->stop_menu(m->ctx);return live(m)?r:-1;}
static int scaler(void*v,int x){struct gba_video_mmio*m=v;if(!live(m)||m->scaler(m->ctx,x)||!live(m))return -1;return 0;}
static int restore(void*v){struct gba_video_mmio*m=v;if(!live(m)||m->restore_menu(m->ctx)||!live(m))return -1;return 0;}
static int retired(void*v,uint32_t a){struct gba_video_mmio*m=v;int r;if(!live(m)||!m->witness)return -1;r=gba_frame_retirement_check(m->witness,a);if(r<0||!live(m)){m->fault=1;return -1;}return r;}
int gba_video_mmio_init(struct gba_video_mmio*m,volatile void*gpio,size_t gs,volatile void*dma,size_t ds,volatile void*mb,size_t ms,void*ctx,int (*guard)(void*),int (*clean_fn)(void*,uint32_t,uint32_t),int (*stop_fn)(void*),int (*scale_fn)(void*,int),int (*restore_fn)(void*)){
 if(!m||!gpio||!dma||!mb||((uintptr_t)gpio&3u)||((uintptr_t)dma&3u)||((uintptr_t)mb&3u)||gs<4||ds<0x68||ms<0x58||!guard||!clean_fn||!stop_fn||!scale_fn||!restore_fn||guard(ctx)!=1)return -1;
 memset(m,0,sizeof(*m));m->gpio=gpio;m->dma=dma;m->mb=mb;m->gpio_size=gs;m->dma_size=ds;m->mb_size=ms;m->ctx=ctx;m->guard=guard;m->clean=clean_fn;m->stop_menu=stop_fn;m->scaler=scale_fn;m->restore_menu=restore_fn;
 if((load(m->mb,0x38)&3u)!=2u||!live(m))return -1;
 dfx_cmd_init(&m->dev,m,mread,mwrite);if(gb_mm2s_mailbox_init(&m->mailbox,&m->dev,0x0e800000u,0x0e840000u))return -1;return 0;
}
int gba_video_mmio_ops(struct gba_video_mmio*m,struct gba_video_bootstrap_ops*o){if(!m||!o||!live(m)||!m->witness)return -1;
 memset(o,0,sizeof(*o));o->ctx=m;o->lease=lease;o->stop_menu=stop_menu;o->clean_frame=clean;o->gpio_read=gpio_read;o->gpio_write=gpio_write;o->write_retired=retired;
 o->display=(struct nes_pl_mm2s_ops){m,dma_read,dma_write,fence,scaler,restore};return 0;
}
