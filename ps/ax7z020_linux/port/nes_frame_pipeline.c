#include "nes_frame_pipeline.h"
#include <string.h>
enum {DISPLAY,ARM,CAPTURE,SWAP,STOP,STOPPED,FAILED};
int nes_frame_pipeline_init(struct nes_frame_pipeline *p,const struct nes_frame_ops *o,uint32_t a,uint32_t b){
 if(!p||!o||!o->start_display||!o->arm_capture||!o->poll_capture||!o->release_capture||!o->swap||!o->stop_display||
    !a||!b||a==b||(a&63u)||(b&63u))return -1;
 memset(p,0,sizeof(*p));p->ops=*o;p->front=a;p->back=b;return 0;
}
void nes_frame_pipeline_stop(struct nes_frame_pipeline *p){if(p)p->stopping=1;}
int nes_frame_pipeline_quiesce(struct nes_frame_pipeline *p,int (*fn)(void *,uint32_t,uint32_t)){
 if(!p||!fn||p->stopping||p->phase==STOP||p->phase==STOPPED||p->phase==FAILED)return -1;
 p->ops.stop_display=fn;p->stopping=1;return 0;
}
int nes_frame_pipeline_stopped(const struct nes_frame_pipeline *p){return p&&p->phase==STOPPED;}
int nes_frame_pipeline_step(struct nes_frame_pipeline *p){int r;uint32_t old;
 if(!p||p->phase==FAILED)return -1;
 if(p->phase==STOPPED)return 1;
 if(p->phase==DISPLAY){
  r=p->ops.start_display(p->ops.ctx,p->front);if(r<0)goto fail;if(r>0)return 0;
  p->phase=p->stopping?STOP:ARM;return 0;
 }
 if(p->phase==ARM){
  if(p->stopping){p->phase=STOP;return 0;}
  if(p->ops.arm_capture(p->ops.ctx,p->back))goto fail;
  p->phase=CAPTURE;return 0;
 }
 if(p->phase==CAPTURE){
  r=p->ops.poll_capture(p->ops.ctx);if(r<0)goto fail;if(!r)return 0;
  if(p->ops.release_capture(p->ops.ctx))goto fail;
  p->phase=p->stopping?STOP:SWAP;return 0;
 }
 if(p->phase==SWAP){
  /* A pending swap must finish even when stop is requested; ownership cannot
   * be inferred until the acknowledged park and retirement have completed. */
  r=p->ops.swap(p->ops.ctx,p->back,p->front);if(r<0)goto fail;if(r>0)return 0;
  old=p->front;p->front=p->back;p->back=old;p->frames++;p->phase=p->stopping?STOP:ARM;return 1;
 }
 if(p->phase==STOP){
  r=p->ops.stop_display(p->ops.ctx,p->front,p->back);if(r<0)goto fail;if(r>0)return 0;
  p->phase=STOPPED;return 1;
 }
fail:p->phase=FAILED;return -1;
}
