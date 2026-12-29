#include "gba_video_live.h"
#include <string.h>
enum { BYTES=115200u,ENABLE=0x10000000u,FRAME0=0x0e800000u,FRAME1=0x0e840000u };
static int healthy(struct gba_video_live*l){return l&&!l->failed&&l->boot&&!l->boot->failed&&l->boot->capture&&l->boot->ops.lease&&!l->boot->capture->fault&&l->boot->ops.lease(l->boot->ops.ctx)==1;}
static int start(void*v,uint32_t a){struct gba_video_live*l=v;return healthy(l)&&a==FRAME0&&l->boot->phase==5?0:-1;}
static int arm(void*v,uint32_t a){struct gba_video_live*l=v;struct gba_video_bootstrap*b=l->boot;uint32_t ctl;
 if(!healthy(l)||(a!=FRAME0&&a!=FRAME1)||b->ops.clean_frame(b->ops.ctx,a,BYTES)||!healthy(l)||b->ops.gpio_read(b->ops.ctx,&ctl)||!healthy(l))return -1;
 l->gpio_base=ctl&~ENABLE;l->capture_addr=a;l->frame_done=0;memset(&l->poll,0,sizeof l->poll);
 if(gba_linux_capture_prepare(b->capture,a,a,a+BYTES)||gba_linux_capture_arm(b->capture,&l->poll)||!healthy(l)||b->ops.gpio_write(b->ops.ctx,l->gpio_base|ENABLE)||!healthy(l))return -1;
 return 0;
}
static int poll(void*v){struct gba_video_live*l=v;struct gba_video_bootstrap*b=l->boot;int r;
 if(!healthy(l))return -1;
 if(!l->frame_done){r=gba_linux_capture_step(b->capture,&l->poll);if(r<0||!healthy(l))return -1;if(r==GBA_CAPTURE_PENDING)return 0;
  if(b->ops.gpio_write(b->ops.ctx,l->gpio_base)||!healthy(l))return -1;
  l->frame_done=1;}
 r=l->write_retired(l->ctx,l->capture_addr);if(r<0||r>1||!healthy(l))return -1;return r;
}
static int release(void*v){struct gba_video_live*l=v;return healthy(l)&&l->frame_done?0:-1;}
static int swap(void*v,uint32_t n,uint32_t o){struct gba_video_live*l=v;int r;if(!healthy(l))return -1;r=nes_pl_mm2s_swap(&l->boot->display,n,o);return healthy(l)?r:-1;}
static int stop(void*v,uint32_t f,uint32_t b){struct gba_video_live*l=v;int r;if(!healthy(l))return -1;r=nes_pl_mm2s_stop(&l->boot->display,f,b);return healthy(l)?r:-1;}
static int quiesce(void*v,uint32_t f,uint32_t b){struct gba_video_live*l=v;int r;if(!healthy(l))return -1;r=nes_pl_mm2s_quiesce(&l->boot->display,f,b);return healthy(l)?r:-1;}
int gba_video_live_init(struct gba_video_live*l,struct gba_video_bootstrap*b,void*ctx,int (*retired)(void *,uint32_t)){struct nes_frame_ops o;
 if(!l||!b||b->failed||b->phase!=5||!retired)return -1;
 memset(l,0,sizeof(*l));l->boot=b;l->ctx=ctx;l->write_retired=retired;if(!healthy(l))return -1;
 o=(struct nes_frame_ops){l,start,arm,poll,release,swap,stop};return nes_frame_pipeline_init(&l->pipeline,&o,FRAME0,FRAME1);
}
int gba_video_live_step(struct gba_video_live*l){int r;if(!healthy(l)){if(l)l->failed=1;return -1;}r=nes_frame_pipeline_step(&l->pipeline);if(r<0)l->failed=1;return r;}
int gba_video_live_quiesce(struct gba_video_live*l){if(!healthy(l)){if(l)l->failed=1;return -1;}return nes_frame_pipeline_quiesce(&l->pipeline,quiesce);}
static int handoff(void*v,uint32_t f,uint32_t b){struct gba_video_live*l=v;(void)f;(void)b;return healthy(l)?0:-1;}
int gba_video_live_park(struct gba_video_live*l){if(!healthy(l)){if(l)l->failed=1;return -1;}return nes_frame_pipeline_quiesce(&l->pipeline,handoff);}
