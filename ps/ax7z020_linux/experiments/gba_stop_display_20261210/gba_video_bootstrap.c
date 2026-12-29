#include "gba_video_bootstrap.h"
#include <string.h>
enum {FRAME0=0x0e800000u,FRAME1=0x0e840000u,FRAME_BYTES=115200u,CAPTURE_ENABLE=0x10000000u};
static int fail(struct gba_video_bootstrap*v){if(v)v->failed=1;return -1;}
static int live(struct gba_video_bootstrap*v){return v&&v->ops.lease&&v->ops.lease(v->ops.ctx)==1&&!v->capture->fault;}
int gba_video_bootstrap_init(struct gba_video_bootstrap*v,struct gba_linux_capture*c,const struct gba_video_bootstrap_ops*o,uint64_t now,uint64_t timeout){
 if(!v||!c||!o||!o->lease||!o->stop_menu||!o->clean_frame||!o->gpio_read||!o->gpio_write||!o->write_retired||!timeout||c->fault||o->lease(o->ctx)!=1)return -1;
 memset(v,0,sizeof(*v));v->capture=c;v->ops=*o;v->start=now;v->timeout=timeout;
 if(nes_pl_mm2s_init_format(&v->display,&o->display,FRAME0,FRAME1,720,160))return fail(v);
 return 0;
}
int gba_video_bootstrap_step(struct gba_video_bootstrap*v,uint64_t now){int r;uint32_t ctl;
 if(!v||v->failed||!live(v)||now<v->start||(v->phase<5&&now-v->start>v->timeout))return fail(v);
 if(v->phase==0){r=v->ops.stop_menu(v->ops.ctx);if(r<0||r>1||!live(v))return fail(v);if(r)return 0;v->phase=1;}
 if(v->phase==1){if(v->ops.clean_frame(v->ops.ctx,FRAME0,FRAME_BYTES)||!live(v)||v->ops.gpio_read(v->ops.ctx,&ctl)||!live(v))return fail(v);
  v->gpio_base=ctl&~CAPTURE_ENABLE;
  if(gba_linux_capture_prepare(v->capture,FRAME0,FRAME0,FRAME0+FRAME_BYTES)||gba_linux_capture_arm(v->capture,&v->poll)||!live(v)||v->ops.gpio_write(v->ops.ctx,v->gpio_base|CAPTURE_ENABLE)||!live(v))return fail(v);
  v->phase=2;return 0;}
 if(v->phase==2){r=gba_linux_capture_step(v->capture,&v->poll);if(r<0||!live(v))return fail(v);if(r==GBA_CAPTURE_PENDING)return 0;
  if(v->ops.gpio_write(v->ops.ctx,v->gpio_base)||!live(v))return fail(v);
  v->phase=3;}
 if(v->phase==3){r=v->ops.write_retired(v->ops.ctx,FRAME0);if(r<0||r>1||!live(v))return fail(v);if(!r)return 0;v->phase=4;}
 if(v->phase==4){r=nes_pl_mm2s_start(&v->display,FRAME0);if(r<0||!live(v))return fail(v);if(r)return 0;v->phase=5;}
 return v->phase==5?1:fail(v);
}
