#ifndef GBA_ROM_STAGE_H
#define GBA_ROM_STAGE_H
#include <stddef.h>
#include <stdint.h>
/* Single owner, caller supplies verified static drain/exclusive lease.
 * Callbacks return 0 success; exchange returns 1 definite rejection or 2
 * uncertain/in flight. Once begin has been attempted, every failure requires
 * platform recovery; this layer never retries or resets the mailbox. */
struct gba_rom_stage {
 void *ctx;
 int (*lease)(void *);
 int (*read_rom)(void *,uint32_t,void *,size_t);
 int (*clean_rom)(void *,const void *,size_t);
 int (*exchange)(void *,uint8_t,uint32_t,uint32_t,uint32_t *);
 int (*restore_save)(void *);
 int quarantined;
};
enum {GBA_STAGE_OK=0,GBA_STAGE_INVALID=-1,GBA_STAGE_UNSAFE=-2,GBA_STAGE_FAILED=-3,GBA_STAGE_UNKNOWN=-4,GBA_STAGE_UNSUPPORTED_SAVE=-5,GBA_STAGE_UNKNOWN_SAVE=-6};
/* CPU destination is platform-mapped to the same physical ROM window. The
 * caller must reserve and map padded window, prevent concurrent access and
 * ensure that all range/cache assumptions hold for the duration of lease. */
int gba_rom_stage_load(struct gba_rom_stage *,uint8_t *destination,
 uint32_t rom_base,uint32_t rom_window,uint32_t rom_size,
 uint32_t data_base,uint32_t data_window,unsigned save_bytes);
/* BIOS must be supplied by the user with rights to use it. Exactly 16 KiB,
 * decoded little endian; failure quarantines this object until recovery. */
int gba_rom_stage_bios(struct gba_rom_stage *,const uint8_t *,size_t);
#endif
