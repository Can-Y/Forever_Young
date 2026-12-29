#ifndef GBA_VIDEO_BACKEND_LINUX_H
#define GBA_VIDEO_BACKEND_LINUX_H
#include "gba_video_mmio.h"
#include "gba_scaler_linux.h"
/* Exact ACK-capable GBA image, reserved memory and exclusive ownership must
 * be established before init. These hooks are actual application services,
 * not evidence supplied by this adapter. */
struct gba_video_backend_linux {struct gba_video_mmio mmio;struct gba_scaler_linux scale;void *ctx;int (*guard)(void *);int (*clean)(void *,uint32_t,uint32_t);int (*stop_menu)(void *);int (*restore_menu)(void *);int fault;};
int gba_video_backend_linux_init(struct gba_video_backend_linux *,volatile void *,size_t,volatile void *,size_t,volatile void *,size_t,void *,int (*)(void *),int (*)(void *,uint32_t,uint32_t),int (*)(void *),int (*)(void *),unsigned,uint64_t);
#endif
