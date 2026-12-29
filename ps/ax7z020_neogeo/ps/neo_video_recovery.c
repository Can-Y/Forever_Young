#include "neo_video_recovery.h"
static int fail(struct neo_video_recovery_state *s) {if(s)s->phase=5u;return -1;}
static int check(const struct neo_video_recovery_io *o,int (*fn)(void *)) {
 int r;
 if(o->lease(o->context)!=1)return -1;
 r=fn(o->context);
 if(o->lease(o->context)!=1 || r<0 || r>1)return -1;
 return r;
}
static int action(const struct neo_video_recovery_io *o,int (*fn)(void *)) {
 if(o->lease(o->context)!=1 || fn(o->context) || o->lease(o->context)!=1)return -1;
 return 0;
}
int neo_video_recovery_step(struct neo_video_recovery_state *s,const struct neo_video_recovery_io *o) {
 int r;
 if(!s || !o || !o->lease || !o->stop_source || !o->source_halted || !o->stop_dma ||
    !o->dma_halted || !o->system_drained || !o->clock_healthy || !o->reset_begin || !o->reset_done ||
    s->phase>4u || o->lease(o->context)!=1)return fail(s);
 if(s->phase==4u)return 1;
 if(s->phase==0u) {if(action(o,o->stop_source))return fail(s);s->phase=1u;return 0;}
 if(s->phase==1u) {
  r=check(o,o->source_halted);if(r<0)return fail(s);if(!r)return 0;
  if(action(o,o->stop_dma))return fail(s);
  s->phase=2u;return 0;
 }
 if(s->phase==2u) {
  r=check(o,o->source_halted);if(r<0)return fail(s);if(!r)return 0;
  r=check(o,o->dma_halted);if(r<0)return fail(s);if(!r)return 0;
  r=check(o,o->system_drained);if(r<0)return fail(s);if(!r)return 0;
  r=check(o,o->clock_healthy);if(r<0)return fail(s);if(!r)return 0;
  r=check(o,o->source_halted);if(r<0)return fail(s);if(!r)return 0;
  r=check(o,o->dma_halted);if(r<0)return fail(s);if(!r)return 0;
  r=check(o,o->system_drained);if(r<0)return fail(s);if(!r)return 0;
  r=check(o,o->clock_healthy);if(r<0)return fail(s);if(!r)return 0;
  if(action(o,o->reset_begin))return fail(s);
  s->phase=3u;return 0;
 }
 r=check(o,o->reset_done);if(r<0)return fail(s);if(!r)return 0;
 s->phase=4u;return 1;
}
