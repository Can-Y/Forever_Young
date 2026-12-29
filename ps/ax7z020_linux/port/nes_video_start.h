#ifndef NES_VIDEO_START_H
#define NES_VIDEO_START_H
#include <stdint.h>
struct nes_video_start_ops {void *ctx;int (*release)(void *);int (*held)(void *);int (*arm)(void *);int (*enable)(void *);};
struct nes_video_start {struct nes_video_start_ops ops;uint64_t deadline;unsigned state;};
/* -2 indicates uncertain hardware state: caller must quarantine the core. */
int nes_video_start_begin(struct nes_video_start *,const struct nes_video_start_ops *,uint64_t);
int nes_video_start_step(struct nes_video_start *,uint64_t);
#endif
