#ifndef NEO_VDMA_QUIESCE_H
#define NEO_VDMA_QUIESCE_H
#include <stdint.h>
/* Candidate address map only. read() must perform ordered device MMIO.
 * The lease must exclude every concurrent writer of DMA/source control,
 * and source_stopped must be an independently established no-new-work
 * condition. settled() must return 1 only after the observer clock is proven
 * running and the GPIO input synchronizer has settled since the source and
 * both DMA channels were independently confirmed stopped;
 * 0 means pending, negative means unknown/fault. This checks only the observed VDMA; other masters, interconnect
 * reset and DDR/cache coherence require separate proof. Never treat a
 * pending or failed result as permission to reset or reconfigure.
 * Returns 1 for two consistent local snapshots, 0 while busy, -1 on fault,
 * revoked lease, source uncertainty, bad identity or MMIO failure.
 */
struct neo_vdma_quiesce_io {
 int (*read)(void *,uint32_t address,uint32_t *value);
 int (*lease)(void *);
 int (*source_stopped)(void *);
 int (*settled)(void *);
 void *context;
};
int neo_vdma_quiesce_check(const struct neo_vdma_quiesce_io *);
#endif
