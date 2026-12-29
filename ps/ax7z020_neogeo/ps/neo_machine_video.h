#ifndef NEO_MACHINE_VIDEO_H
#define NEO_MACHINE_VIDEO_H
#include "neo_machine_boot.h"
#include "neo_video_platform.h"
/* Zero initialize, populate video.config and hold an exclusive lease over
 * both reservations and all MMIO. Keep configuration immutable until drain.
 * io->rom_ready validates the source bytes. io->first_frame must independently
 * prove retirement and cache ownership as specified by neo_video_frontend.
 * All platform MMIO callbacks take absolute physical addresses. */
struct neo_machine_video {
 struct neo_video_frontend video;
 const struct neo_video_platform_io *io;
 const struct neo_window *rom;
 const struct neo_payload *payload;
 struct neo_blob sprites;
};
int neo_machine_video_step(struct neo_machine_video *);
struct neo_video_dt_io;
int neo_machine_video_load_reservations(struct neo_machine_video *,const struct neo_video_dt_io *);
#endif
