#include "neo_video_frontend.h"
struct write_guard {const struct neo_video_frontend_ops *ops;};
static int checked_write(void *context,uint32_t offset,uint32_t value) {
 const struct neo_video_frontend_ops *o=((struct write_guard *)context)->ops;
 if(o->lease(o->context)!=1 || o->write(o->context,offset,value) || o->lease(o->context)!=1) return -1;
 return 0;
}
static int fail(struct neo_video_frontend *s) {if(s)s->phase=4;return -1;}
int neo_video_frontend_step(struct neo_video_frontend *s,const struct neo_video_frontend_ops *o) {
 int r;
 struct write_guard guard;
 struct neo_vdma_io wr;
 struct neo_vdma_quiesce_io check;
 if(!s || !o || !o->read || !o->write || !o->lease || !o->source_stopped ||
    !o->settled || !o->start_source || !o->first_frame || s->phase>3 || o->lease(o->context)!=1) return fail(s);
 if(s->phase==3) return 1;
 guard.ops=o;wr.write=checked_write;wr.context=&guard;
 if(s->phase==0) {
  check.read=o->read;check.lease=o->lease;check.source_stopped=o->source_stopped;
  check.settled=o->settled;check.context=o->context;
  r=neo_vdma_quiesce_check(&check);
  if(r<0) return fail(s);
  if(!r) return 0;
  if(o->lease(o->context)!=1 || neo_vdma_start_capture(&s->dma,&wr,&s->config,1,1)) return fail(s);
  s->phase=1;
  return 0;
 }
 if(s->phase==1) {
  r=o->start_source(o->context);
  if(r || o->lease(o->context)!=1) return fail(s);
  s->phase=2;
  return 0;
 }
 r=o->first_frame(o->context);
 if(o->lease(o->context)!=1 || r<0 || r>1) return fail(s);
 if(!r) return 0;
 if(neo_vdma_start_display(&s->dma,&wr,&s->config,1)) return fail(s);
 s->phase=3;
 return 1;
}
