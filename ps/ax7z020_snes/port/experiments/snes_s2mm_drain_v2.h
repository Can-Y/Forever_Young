#ifndef SNES_S2MM_DRAIN_V2_H
#define SNES_S2MM_DRAIN_V2_H
#include <stdint.h>
/* Candidate requires v2 status, a quiesce request held through the lease,
 * stable DDR ownership and bounded ordered MMIO. 0=held, 1=pending, -1=fault. */
typedef struct {void *ctx;int (*guard)(void *,uint32_t *);int (*read)(void *,uint32_t,uint32_t *);int (*write)(void *,uint32_t,uint32_t);uint32_t epoch,vdma,capture;unsigned phase,polls,budget,terminal;} snes_s2mm_drain_v2;
int snes_s2mm_drain_v2_init(snes_s2mm_drain_v2 *,void *,int (*)(void *,uint32_t *),int (*)(void *,uint32_t,uint32_t *),int (*)(void *,uint32_t,uint32_t),uint32_t,uint32_t,unsigned);
int snes_s2mm_drain_v2_step(void *);
#endif
