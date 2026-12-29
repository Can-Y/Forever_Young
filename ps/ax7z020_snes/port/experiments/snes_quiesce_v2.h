#ifndef SNES_QUIESCE_V2_H
#define SNES_QUIESCE_V2_H
#include "snes_capture_abort_v2.h"
/* display_drain must halt MM2S and prove ALL reads retired, not merely observe
 * park-pointer changes or an empty stream. discard must retain ownership of
 * the unpublished capture buffer until the abort completes. 0=complete,
 * positive=pending, negative=fault; no callbacks may fabricate evidence. */
typedef struct {snes_capture_abort_v2 abort;unsigned phase,budget,polls,frame_release_sent;void *ctx;int (*discard)(void *);int (*display_drain)(void *);int (*capture_drain)(void *);} snes_quiesce_v2;
/* Zero-init at cold start only. io must provide ordered MMIO and handle platform bus faults.
 * Request stays asserted on failure and after success until controlled release. */
int snes_quiesce_v2_start(snes_quiesce_v2 *,const snes_capture_io *,uint32_t qregs,uint32_t capture_regs,void *,int (*discard)(void *),int (*display_drain)(void *),int (*capture_drain)(void *));
/* Total poll budget, not a wall-clock deadline. MMIO/callbacks must themselves be bounded. */
int snes_quiesce_v2_start_bounded(snes_quiesce_v2 *,const snes_capture_io *,uint32_t,uint32_t,void *,int (*)(void *),int (*)(void *),int (*)(void *),unsigned);
int snes_quiesce_v2_step(snes_quiesce_v2 *,const snes_capture_io *,uint32_t qregs,uint32_t capture_regs,uint32_t vdma);
void snes_quiesce_v2_fail(snes_quiesce_v2 *);
#endif
