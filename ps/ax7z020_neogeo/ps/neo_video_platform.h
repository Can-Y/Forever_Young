#ifndef NEO_VIDEO_PLATFORM_H
#define NEO_VIDEO_PLATFORM_H
#include "neo_video_frontend.h"
/* Absolute, device-ordered MMIO. The platform owns these callbacks and must
 * reserve the window and all affected devices for the complete session.
 * rom_ready and first_frame must prove real image/frame validity and cache
 * ownership, not merely that a start register or frame IRQ was observed.
 * settled follows neo_vdma_quiesce.h, including its independent stopped-DMA
 * and running-clock requirements. Zero-initialize session before first use.
 * This adapter does not allocate DDR, load ROMs or implement recovery.
 */
struct neo_video_platform_io {
 int (*read)(void *,uint32_t,uint32_t *);
 int (*write)(void *,uint32_t,uint32_t);
 int (*lease)(void *);
 int (*rom_ready)(void *);
 int (*settled)(void *);
 int (*first_frame)(void *);
 void *context;
};
struct neo_video_platform {
 struct neo_video_frontend session;
 const struct neo_video_platform_io *io;
};
struct neo_video_reservation_properties;
/* Set up the candidate frame addresses before the first step. The caller
 * must supply authentic active device-tree data and a real exclusive lease;
 * this helper does not read device tree or manage cache ownership. */
int neo_video_platform_set_reservation(struct neo_video_platform *,const struct neo_video_reservation_properties *);
int neo_video_platform_step(struct neo_video_platform *);
#endif
