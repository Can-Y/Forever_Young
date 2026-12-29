#ifndef GBA_VIDEO_SESSION_H
#define GBA_VIDEO_SESSION_H
#include "gba_video_frontend.h"
#include "gba_video_live.h"
#include "gba_video_mmio.h"
/* Application remains responsible for valid device mappings, DMA cache
 * coherence, immutable bitstream identity and an exclusive hardware lease. */
struct gba_video_session {struct gba_video_frontend *front;struct gba_video_mmio *mmio;struct gba_linux_capture *capture;struct gba_frame_retirement witness;struct gba_video_live live;void *ctx;int (*guard)(void *,uint64_t);uint64_t generation,last_frame,frame_timeout;int started,stopping,failed;};
int gba_video_session_init(struct gba_video_session *,struct gba_video_frontend *,struct gba_video_mmio *,struct gba_linux_capture *,void *,int (*)(void *,uint64_t),uint64_t,uint64_t);
/* Frontend start callback: captures and displays first frame, then enables the
 * continuously serviced double-buffer pipeline. */
int gba_video_session_start(void *);
/* Reuse only after the complete local return has retired all frames. */
int gba_video_session_rearm(struct gba_video_session *,int return_complete);
/* 0 pending, 1 frame published or quiesced, negative uncertain. */
int gba_video_session_step(struct gba_video_session *,uint64_t);
int gba_video_session_quiesce(struct gba_video_session *);
/* Caller must serialize this with the regular video scheduler and then give
 * the display and capture exclusively to the switch drain. */
int gba_video_session_park(struct gba_video_session *);
#endif
