#ifndef GBA_FRONTEND_LOAD_H
#define GBA_FRONTEND_LOAD_H
#include <stdint.h>
struct gba_rom_stage;
/* Isolated adapter. Caller owns the core, DMA and DDR lease; save metadata
 * must be independently resolved. A failed start requires recovery. */
struct gba_frontend_loader {
 const char *directory; struct gba_rom_stage *hw; uint8_t *destination;
 uint32_t rom_base,rom_window,data_base,data_window;
 unsigned save_kind,save_bytes; void *ctx; int (*start_video)(void *);
 int (*bios_ready)(void *); int (*start_core)(void *);
};
/* 0 started, -1 rejected without hardware mutation, -2 quarantine. */
int gba_frontend_load(struct gba_frontend_loader *,unsigned core,const char *name);
#endif
