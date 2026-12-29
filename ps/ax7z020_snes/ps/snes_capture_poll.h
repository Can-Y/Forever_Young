#ifndef SNES_CAPTURE_POLL_H
#define SNES_CAPTURE_POLL_H
#include <stdint.h>
typedef struct { void *ctx; uint32_t (*read32)(void*,uint32_t); void (*write32)(void*,uint32_t,uint32_t); } snes_capture_io;
typedef struct { int release_sent; } snes_capture_poll;
enum { SNES_CAPTURE_OK=0, SNES_CAPTURE_PENDING=1, SNES_CAPTURE_FAULT=-2, SNES_CAPTURE_ABORTED=-3, SNES_CAPTURE_INVALID=-4 };
/* Experimental, nonblocking steps: caller must configure and reserve the VDMA
 * buffer, enforce cache coherence and stop any display access to that buffer. */
int snes_capture_prepare(const snes_capture_io *io, uint32_t vdma, uint32_t addr,
                         uint32_t reserved_begin, uint32_t reserved_end);
int snes_capture_reset_begin(const snes_capture_io *io,uint32_t vdma);
int snes_capture_reset_poll(const snes_capture_io *io,uint32_t vdma);
int snes_capture_arm(snes_capture_poll *p, const snes_capture_io *io, uint32_t regs);
int snes_capture_step(snes_capture_poll *p, const snes_capture_io *io, uint32_t regs, uint32_t vdma);
#endif
