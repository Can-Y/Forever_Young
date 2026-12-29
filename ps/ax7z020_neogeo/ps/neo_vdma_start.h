#ifndef NEO_VDMA_START_H
#define NEO_VDMA_START_H
#include <stdint.h>

/* Experimental 640x480 RGB24 VDMA configuration for the candidate BD.
 * The caller must zero-initialize state, own the complete reserved window, ensure both channels and
 * all affected AXI traffic are already quiescent, and use device-ordered MMIO.
 * A write error leaves state poisoned: only external stop/drain/recovery can
 * permit constructing a fresh state. This API does not reset or stop DMA.
 * first_frame_proven must independently mean one complete valid S2MM frame
 * has reached DDR, with required cache maintenance and write retirement.
 * This API does not itself establish that proof or reserve Linux memory.
 */
struct neo_vdma_io { int (*write)(void *, uint32_t offset, uint32_t value); void *context; };
struct neo_vdma_config { uint32_t window_base, window_size, frame[3]; };
struct neo_vdma_state { uint32_t phase; struct neo_vdma_config saved; };
int neo_vdma_start_capture(struct neo_vdma_state *, const struct neo_vdma_io *,
                           const struct neo_vdma_config *, int exclusive_window, int all_stopped);
int neo_vdma_start_display(struct neo_vdma_state *, const struct neo_vdma_io *,
                           const struct neo_vdma_config *, int first_frame_proven);
#endif
