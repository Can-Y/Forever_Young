#ifndef GBA_LINUX_STOP_H
#define GBA_LINUX_STOP_H
#include "gba_capture_linux.h"
#include <stdint.h>
/* Proof callback must independently cover MM2S, all HP0/HP1 transactions,
 * other masters and software owners, and remain true through reconfiguration.
 * 1=drained, 0=pending, negative=unknown. It must not infer proof merely from
 * DMA halted. Caller has already committed saves and keeps exclusive lease. */
struct gba_linux_stop {struct gba_linux_capture *capture;void *proof_ctx;int (*proof)(void *);uint64_t start_ms,timeout_ms;int failed,done;};
int gba_linux_stop_start(struct gba_linux_stop *,struct gba_linux_capture *,void *,int (*)(void *),uint64_t,uint64_t);
/* 0 pending, 1 held with proof, -1 quarantined; never resets hardware. */
int gba_linux_stop_step(struct gba_linux_stop *,uint64_t);
#endif
