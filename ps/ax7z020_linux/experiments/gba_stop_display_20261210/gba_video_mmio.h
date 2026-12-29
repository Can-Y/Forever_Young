#ifndef GBA_VIDEO_MMIO_H
#define GBA_VIDEO_MMIO_H
#include "gba_video_bootstrap.h"
#include "gba_frame_retirement.h"
#include "gb_mm2s_mailbox.h"
/* All pointers must map the verified GBA bitstream and be bus-accessible.
 * guard proves identity, reset/clock health and exclusive lease; cache/stop/
 * scaler/restore are platform callbacks and must provide their stated safety. */
struct gba_video_mmio {volatile uint8_t *gpio,*dma,*mb;size_t gpio_size,dma_size,mb_size;void *ctx;int (*guard)(void *);int (*clean)(void *,uint32_t,uint32_t);int (*stop_menu)(void *);int (*scaler)(void *,int);int (*restore_menu)(void *);struct gba_frame_retirement *witness;struct dfx_cmd_device dev;gb_mm2s_mailbox mailbox;int fault;};
int gba_video_mmio_init(struct gba_video_mmio *,volatile void *,size_t,volatile void *,size_t,volatile void *,size_t,void *,int (*)(void *),int (*)(void *,uint32_t,uint32_t),int (*)(void *),int (*)(void *,int),int (*)(void *));
int gba_video_mmio_ops(struct gba_video_mmio *,struct gba_video_bootstrap_ops *);
#endif
