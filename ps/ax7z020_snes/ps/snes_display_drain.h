#ifndef SNES_DISPLAY_DRAIN_H
#define SNES_DISPLAY_DRAIN_H
#include "snes_capture_poll.h"
#include "snes_mm2s_mailbox.h"
typedef struct {snes_capture_io io;snes_mm2s_mailbox *mailbox;uint32_t vdma;unsigned phase;} snes_display_drain;
/* Before use the caller must own both capture buffers, prevent any restart of
 * MM2S or buffer reuse, and keep that ownership through the caller's switch.
 * The io transport must order MMIO and handle bus faults. Zero-init only at
 * cold startup / externally proved recovery. */
int snes_display_drain_init(snes_display_drain *,const snes_capture_io *,snes_mm2s_mailbox *,uint32_t vdma);
/* snes_quiesce_poll display_drain callback: 0=confirmed, 1=pending, <0=fault.
 * Clears RS, waits HALTED, clears old-frame fence, then asks mode guard to
 * retire all MM2S reads before it acknowledges mode exit. */
int snes_display_drain_step(void *);
#endif
