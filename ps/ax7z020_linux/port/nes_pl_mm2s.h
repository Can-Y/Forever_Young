#ifndef NES_PL_MM2S_H
#define NES_PL_MM2S_H
#include <stdint.h>
enum {NES_FENCE_ENTER,NES_FENCE_PREPARE,NES_FENCE_RETIRE,NES_FENCE_EXIT};
struct nes_pl_mm2s_ops {void *ctx;uint32_t (*read)(void *,unsigned);int (*write)(void *,unsigned,uint32_t);
 int (*fence)(void *,unsigned,uint32_t); /* 0 complete, 1 pending, <0 uncertain */
 int (*scaler)(void *,int);int (*restore_menu)(void *);};
struct nes_pl_mm2s {struct nes_pl_mm2s_ops ops;uint32_t frame[2];unsigned start_phase,swap_phase,stop_phase,target,stop_kind,line_bytes,height;int failed;};
int nes_pl_mm2s_init(struct nes_pl_mm2s *,const struct nes_pl_mm2s_ops *,uint32_t,uint32_t);
/* Current supported formats: NES RGB24 768x240 bytes/lines or GBA RGB24
 * 720x160. The caller must verify the corresponding PL scaler and GPIO ABI. */
int nes_pl_mm2s_init_format(struct nes_pl_mm2s *,const struct nes_pl_mm2s_ops *,uint32_t,uint32_t,unsigned,unsigned);
int nes_pl_mm2s_start(void *,uint32_t);
int nes_pl_mm2s_swap(void *,uint32_t,uint32_t);
int nes_pl_mm2s_stop(void *,uint32_t,uint32_t);
/* Stops and retires display DMA without restarting the menu framebuffer.
 * It does not prove capture or cartridge traffic has drained. */
int nes_pl_mm2s_quiesce(void *,uint32_t,uint32_t);
#endif
