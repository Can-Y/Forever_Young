#ifndef GBA_FRAME_RETIREMENT_H
#define GBA_FRAME_RETIREMENT_H
#include "gba_capture_linux.h"
#include <stdint.h>
/* ABI4 capture-release witness, not a generic DMA IRQ check. guard returns 1
 * only while the exact bitstream/epoch, clocks, reset, exclusive ownership,
 * low capture gate and no new arm are verified. Call only after capture_step
 * returned OK for this poll object and the given frame. */
struct gba_frame_retirement {struct gba_linux_capture *capture;gba_capture_poll *poll;void *ctx;int (*guard)(void *,uint64_t);uint64_t generation;int failed;};
int gba_frame_retirement_init(struct gba_frame_retirement *,struct gba_linux_capture *,gba_capture_poll *,void *,int (*)(void *,uint64_t),uint64_t);
/* 1 = retired; negative = stale, fault or uncertain. */
int gba_frame_retirement_check(void *,uint32_t);
#endif
