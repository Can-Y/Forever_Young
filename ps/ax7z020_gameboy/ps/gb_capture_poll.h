#ifndef GB_CAPTURE_POLL_H
#define GB_CAPTURE_POLL_H
#include <stdint.h>
typedef struct { void *ctx; uint32_t (*read32)(void*,uint32_t); void (*write32)(void*,uint32_t,uint32_t); } gb_capture_io;
typedef struct { int release_sent; } gb_capture_poll;
enum { GB_CAPTURE_OK=0, GB_CAPTURE_PENDING=1, GB_CAPTURE_FAULT=-2, GB_CAPTURE_ABORTED=-3, GB_CAPTURE_INVALID=-4 };
/* Experimental, nonblocking steps: caller must configure and reserve the VDMA
 * buffer, enforce cache coherence and stop any display access to that buffer. */
int gb_capture_prepare(const gb_capture_io *io, uint32_t vdma, uint32_t addr,
                         uint32_t reserved_begin, uint32_t reserved_end);
/* Call only with source stopped and new writes blocked; writes_drained must
 * be a trustworthy hardware observation for this transaction, held through reset. */
int gb_capture_reset_begin(const gb_capture_io *io,uint32_t vdma,int writes_drained);
int gb_capture_reset_poll(const gb_capture_io *io,uint32_t vdma);
int gb_capture_arm(gb_capture_poll *p, const gb_capture_io *io, uint32_t regs);
int gb_capture_step(gb_capture_poll *p, const gb_capture_io *io, uint32_t regs, uint32_t vdma);
#endif
