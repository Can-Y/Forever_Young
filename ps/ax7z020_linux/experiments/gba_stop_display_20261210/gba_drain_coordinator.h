#ifndef GBA_DRAIN_COORDINATOR_H
#define GBA_DRAIN_COORDINATOR_H
#include "gba_linux_stop.h"
#include <stdint.h>
/* Called only after game save is durably committed and with an exclusive
 * generation lease. display_step owns its async command until completion.
 * other_proof must cover cart and every remaining HP master, clocks, ownership
 * and remain valid through programming. No proof callback may infer quiescence
 * solely from DMA halted or HP occupancy. */
struct gba_drain_coordinator {
 struct gba_linux_stop capture_stop;
 void *ctx;
 int (*display_step)(void *,uint64_t);
 int (*other_proof)(void *);
 uint64_t pending_since;int display_ready,failed,pending;
};
int gba_drain_coordinator_start(struct gba_drain_coordinator *,struct gba_linux_capture *,void *,int (*)(void *,uint64_t),int (*)(void *),uint64_t,uint64_t);
/* 1 means current checks pass, not an atomic authorization to program PL. */
int gba_drain_coordinator_step(struct gba_drain_coordinator *,uint64_t);
#endif
