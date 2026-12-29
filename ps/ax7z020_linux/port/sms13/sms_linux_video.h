#pragma once
#include "sms_capture_backend.h"
#include <stddef.h>
/* Caller holds the exclusive platform lease throughout, supplies ordered
 * MMIO, distinct uncached capture and screen mappings, and a fresh epoch.
 * Zero initialize only after cold start or verified platform recovery. */
typedef struct {
 sms_capture_backend backend;
 sms_capture_runtime run;
 sms_capture_stop stop;
 int (*owner)(void *,uint32_t *);
 void *ctx;
 uint32_t epoch,slot;
 const unsigned char *frames;
 unsigned char *screen;
 size_t stride;
#ifdef AX7020_CPS_TV11
 unsigned portrait;
#endif
 unsigned game_gear; /* Center 160x144 in the 256x192 capture. */
 unsigned published,discarded,failed,stopping;
} sms_linux_video;
int sms_video_init(sms_linux_video *,const sms_capture_backend *,
 int (*)(void *,uint32_t *),void *,const void *,size_t,void *,size_t,size_t,unsigned);
int sms_video_tick(sms_linux_video *);
int sms_video_stop(sms_linux_video *);
