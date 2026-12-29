#ifndef SNES_STOP_PLATFORM_V2_H
#define SNES_STOP_PLATFORM_V2_H
#include "snes_quiesce_v2.h"
#include "snes_s2mm_drain_v2.h"
/* Inject real, bounded MMIO and a platform-owned nonzero generation guard.
 * This adapter does not itself provide isolation, a reset supervisor, cache
 * ownership, or a wall-clock timeout. The transport must catch bus faults. */
typedef struct {
 void *ctx;int (*guard)(void *,uint32_t *);int (*read)(void *,uint32_t,uint32_t *);int (*write)(void *,uint32_t,uint32_t);
 int (*discard)(void *);int (*display)(void *);uint32_t epoch,qregs,capture,vdma;unsigned budget,initialized,failed;
 snes_capture_io io;snes_quiesce_v2 q;snes_s2mm_drain_v2 s2mm;
} snes_stop_platform_v2;
int snes_stop_platform_v2_start(snes_stop_platform_v2 *,void *,int (*)(void *,uint32_t *),int (*)(void *,uint32_t,uint32_t *),int (*)(void *,uint32_t,uint32_t),int (*)(void *),int (*)(void *),uint32_t,uint32_t,uint32_t,unsigned);
int snes_stop_platform_v2_step(snes_stop_platform_v2 *);
#endif
