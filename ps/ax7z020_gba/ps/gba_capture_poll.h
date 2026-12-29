#ifndef GBA_CAPTURE_POLL_H
#define GBA_CAPTURE_POLL_H
#include <stdint.h>
typedef struct { void *ctx; uint32_t (*read32)(void*,uint32_t); void (*write32)(void*,uint32_t,uint32_t); } gba_capture_io;
typedef struct { int release_sent; } gba_capture_poll;
enum { GBA_CAPTURE_OK=0, GBA_CAPTURE_PENDING=1, GBA_CAPTURE_FAULT=-2, GBA_CAPTURE_ABORTED=-3, GBA_CAPTURE_INVALID=-4 };
/* For the ABI2 capture-control block, write32 at regs+0 must issue an 8-bit
 * bus write (WSTRB=1); a full-width store returns SLVERR. VDMA accesses remain
 * 32-bit. Experimental, nonblocking steps: caller must configure and reserve the VDMA
 * buffer, enforce cache coherence and stop any display access to that buffer. */
int gba_capture_prepare(const gba_capture_io *io, uint32_t vdma, uint32_t addr,
                         uint32_t reserved_begin, uint32_t reserved_end);
/* Call only with source stopped and new writes blocked; writes_drained must
 * be a trustworthy hardware observation for this transaction, held through reset. */
int gba_capture_reset_begin(const gba_capture_io *io,uint32_t vdma,int writes_drained);
int gba_capture_reset_poll(const gba_capture_io *io,uint32_t vdma);
int gba_capture_arm(gba_capture_poll *p, const gba_capture_io *io, uint32_t regs);
int gba_capture_step(gba_capture_poll *p, const gba_capture_io *io, uint32_t regs, uint32_t vdma);
#endif
