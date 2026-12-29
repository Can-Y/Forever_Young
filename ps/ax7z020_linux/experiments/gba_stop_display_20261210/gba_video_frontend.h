#ifndef GBA_VIDEO_FRONTEND_H
#define GBA_VIDEO_FRONTEND_H
#include "gba_video_bootstrap.h"
/* Use as gba_session_binding's start_video callback. wait_tick must service
 * required input/watchdog work, never rearm capture, release lease or reset. */
struct gba_video_frontend {struct gba_video_bootstrap bootstrap;struct gba_linux_capture *capture;struct gba_video_bootstrap_ops ops;void *clock_ctx;int (*clock)(void *,uint64_t *);int (*wait_tick)(void *);uint64_t timeout;int failed;};
int gba_video_frontend_start(void *);
#endif
