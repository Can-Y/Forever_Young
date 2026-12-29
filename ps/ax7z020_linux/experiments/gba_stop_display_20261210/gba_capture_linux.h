#ifndef GBA_CAPTURE_LINUX_H
#define GBA_CAPTURE_LINUX_H
#include "gba_capture_poll.h"
#include <stddef.h>
#include <stdint.h>
struct gba_linux_capture {
 gba_capture_io io; uint32_t cap_base,vdma_base; volatile uint8_t *cap,*vdma;
 size_t cap_size,vdma_size; void *lease_ctx; int (*lease)(void *); int fault;
};
/* Use only with the matching ABI2 bitstream and exclusive core/DDR lease.
 * Callers must check fault after every capture poll, since gba_capture_io has
 * no error return. Sticky fault requires platform recovery; do not reinit a
 * running block merely to clear it. */
int gba_linux_capture_init(struct gba_linux_capture *,uint32_t,volatile void *,size_t,
 uint32_t,volatile void *,size_t,void *,int (*)(void *));
int gba_linux_capture_prepare(struct gba_linux_capture *,uint32_t,uint32_t,uint32_t);
int gba_linux_capture_arm(struct gba_linux_capture *,gba_capture_poll *);
int gba_linux_capture_step(struct gba_linux_capture *,gba_capture_poll *);
/* Only ABI4 control word at offset 8; invalid combinations latch fault. */
int gba_linux_capture_control(struct gba_linux_capture *,uint32_t);
#endif
