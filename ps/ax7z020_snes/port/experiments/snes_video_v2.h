#ifndef SNES_VIDEO_V2_H
#define SNES_VIDEO_V2_H
#include "snes_video_backend.h"
/* Experimental v2 register backend. Use snes_video_init to allocate the
 * buffers, and enforce a deadline externally. Not yet connected to mainline. */
int snes_video_step_v2(snes_video_backend *);
#endif
