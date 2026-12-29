#ifndef NEO_VIDEO_FRONTEND_H
#define NEO_VIDEO_FRONTEND_H
#include "neo_vdma_start.h"
#include "neo_vdma_quiesce.h"
/* Experimental coordinator. Caller must zero-init the session, populate its
 * config and hold an exclusive lease over source, DMA and DDR throughout.
 * settled and source_stopped obey neo_vdma_quiesce's contract. start_source
 * starts the stopped video source once after capture is configured (0 means
 * success). It must preserve the lease and be ready for VDMA backpressure.
 * first_frame
 * must independently prove a complete valid frame, DDR write retirement and
 * cache ownership and keep that frame safe until the display starts; a frame
 * IRQ alone is not proof. No callback is supplied
 * by this module and it does not stop/reset/recover hardware.
 * read receives an absolute PS physical address; write receives a register
 * offset relative to the VDMA base 0x43c10000, not a physical address.
 * step: 0 pending, 1 display started, -1 quarantined; never reuse a failed
 * session until an independent system-wide drain/recovery has completed.
 */
struct neo_video_frontend_ops {
 int (*read)(void *,uint32_t,uint32_t *);
 int (*write)(void *,uint32_t,uint32_t);
 int (*lease)(void *);
 int (*source_stopped)(void *);
 int (*settled)(void *);
 int (*start_source)(void *);
 int (*first_frame)(void *);
 void *context;
};
struct neo_video_frontend {
 struct neo_vdma_state dma;
 struct neo_vdma_config config;
 uint32_t phase;
};
int neo_video_frontend_step(struct neo_video_frontend *,const struct neo_video_frontend_ops *);
#endif
