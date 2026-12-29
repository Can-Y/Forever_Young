#ifndef GBA_VIDEO_LIVE_H
#define GBA_VIDEO_LIVE_H
#include "gba_video_bootstrap.h"
#include "nes_frame_pipeline.h"
/* write_retired must prove the captured frame's write responses retired, not
 * merely an IRQ; it returns 1 proven, 0 pending, negative uncertain. The
 * display fence must prevent reuse until all old-frame reads are retired. */
struct gba_video_live {struct gba_video_bootstrap *boot;struct nes_frame_pipeline pipeline;gba_capture_poll poll;void *ctx;int (*write_retired)(void *,uint32_t);uint32_t gpio_base,capture_addr;int frame_done,failed;};
int gba_video_live_init(struct gba_video_live *,struct gba_video_bootstrap *,void *,int (*)(void *,uint32_t));
int gba_video_live_step(struct gba_video_live *);
/* Request finishing the current frame, then stopping display without restart. */
int gba_video_live_quiesce(struct gba_video_live *);
/* Finish any in-flight frame and hand display ownership to the drain code. */
int gba_video_live_park(struct gba_video_live *);
#endif
