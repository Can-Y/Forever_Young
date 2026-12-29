#ifndef NEO_VIDEO_RECOVERY_H
#define NEO_VIDEO_RECOVERY_H
#include <stdint.h>
/* Experimental orchestration only: it does not itself prove a global drain.
 * lease covers all reset domains, masters, memory and control writers through
 * the whole operation. stop_source/stop_dma/reset_begin return 0 on success;
 * checks return 1 for true, 0 pending, negative on fault/unknown. The stop
 * callbacks initiate stopping only once and must be safe in a fault state.
 * system_drained must independently prove no present or future transactions
 * from every affected master, interconnect, CDC queue and DDR/cache owner;
 * a sticky/faulted VDMA observer alone is not that proof. This proof and the
 * stopped/clock conditions must remain true through reset_begin. reset_begin
 * must assert the correct common reset only after that proof and enforce all
 * vendor clock, pulse-width and reset-interval requirements. reset_done may
 * access hardware only when safe and must prove healthy clocks and
 * synchronized reset release.
 * Callback failure can occur after side effects: a failed state is poisoned.
 * Returns 0 pending, 1 recovered, -1 quarantined. Zero-init state before use.
 */
struct neo_video_recovery_io {
 int (*lease)(void *);
 int (*stop_source)(void *);
 int (*source_halted)(void *);
 int (*stop_dma)(void *);
 int (*dma_halted)(void *);
 int (*system_drained)(void *);
 int (*clock_healthy)(void *);
 int (*reset_begin)(void *);
 int (*reset_done)(void *);
 void *context;
};
struct neo_video_recovery_state {uint32_t phase;};
int neo_video_recovery_step(struct neo_video_recovery_state *,const struct neo_video_recovery_io *);
#endif
