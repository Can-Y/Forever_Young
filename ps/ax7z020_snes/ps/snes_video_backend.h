#ifndef SNES_VIDEO_BACKEND_H
#define SNES_VIDEO_BACKEND_H
#include "snes_capture_poll.h"
/* Callbacks must provide actual cache maintenance and MM2S frame-boundary
 * swap confirmation. swap returns 1 while pending, 0 only once the new
 * buffer is used and the old buffer is no longer read, negative on failure. */
typedef struct {
 void *ctx;
 int (*cache_before_capture)(void*,uint32_t,uint32_t);
 int (*cache_after_capture)(void*,uint32_t,uint32_t);
 int (*swap)(void*,uint32_t,uint32_t);
} snes_video_ops;
typedef struct {
 snes_capture_io io;snes_video_ops ops;snes_capture_poll poll;
 uint32_t regs,vdma,front,back,begin,end;int phase;
} snes_video_backend;
/* Initial front must already be owned by MM2S; both buffers must be disjoint,
 * 64-byte aligned and entirely inside the caller's exclusive lease. Before the
 * first step, the caller must verify no capture/DDR writes are in flight. */
int snes_video_init(snes_video_backend *b,const snes_capture_io *io,const snes_video_ops *ops,
 uint32_t regs,uint32_t vdma,uint32_t front,uint32_t back,uint32_t begin,uint32_t end);
/* Call periodically; OK means one verified swap, PENDING means keep polling;
 * on error retain both buffer leases until platform recovery. */
int snes_video_step(snes_video_backend *b);
#endif
