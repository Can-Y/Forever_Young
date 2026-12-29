#ifndef GBA_VIDEO_BOOTSTRAP_H
#define GBA_VIDEO_BOOTSTRAP_H
#include "gba_capture_linux.h"
#include "nes_pl_mm2s.h"
#include <stdint.h>
/* Start after ABI4 identity, ROM/BIOS and core start are verified. All
 * callbacks own live hardware and return 0 success, 1 pending, negative
 * uncertain. clean_frame covers DMA coherency of the whole 115200-byte frame;
 * gpio callbacks exclusively own verified GBA cart-control channel 1.
 * stop_menu must retire MM2S reads before it reports success. write_retired
 * returns 1 only when the frame's S2MM write responses have retired, 0 pending,
 * negative on uncertainty; DMA interrupt alone is not sufficient. */
struct gba_video_bootstrap_ops {void *ctx;int (*lease)(void *);int (*stop_menu)(void *);int (*clean_frame)(void *,uint32_t,uint32_t);int (*gpio_read)(void *,uint32_t *);int (*gpio_write)(void *,uint32_t);int (*write_retired)(void *,uint32_t);struct nes_pl_mm2s_ops display;};
struct gba_video_bootstrap {struct gba_linux_capture *capture;struct gba_video_bootstrap_ops ops;struct nes_pl_mm2s display;gba_capture_poll poll;uint64_t start,timeout;uint32_t gpio_base;unsigned phase;int failed;};
int gba_video_bootstrap_init(struct gba_video_bootstrap *,struct gba_linux_capture *,const struct gba_video_bootstrap_ops *,uint64_t,uint64_t);
/* 0 pending, 1 first captured frame displayed, -1 quarantined. */
int gba_video_bootstrap_step(struct gba_video_bootstrap *,uint64_t);
#endif
