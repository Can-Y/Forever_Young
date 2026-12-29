#ifndef GBA_SWITCH_STOP_LINUX_H
#define GBA_SWITCH_STOP_LINUX_H
#include "gba_switch_game_stop.h"
#include "gba_abi4_platform.h"
#include "gba_save_linux.h"
/* Glue only: mappings, cache maintenance, file names and resource lease must
 * already have been verified. No hardware access is performed by init beyond
 * a platform check. Never fabricate no-save metadata. */
struct gba_switch_stop_linux {struct gba_switch_game_stop stop;struct gba_abi4_platform *platform;struct gba_linux_save *save;const uint32_t *save_words;uint8_t *scratch;size_t save_size;void *clock_ctx;int (*clock)(void *,uint64_t *);};
int gba_switch_stop_linux_init(struct gba_switch_stop_linux *,struct gba_abi4_platform *,struct gba_linux_capture *,gba_capture_poll *,struct gba_linux_save *,const uint32_t *,uint8_t *,size_t,void *,int (*)(void *,uint64_t *),uint64_t,unsigned);
/* Bounds-checked ABI4 DATA mapping; scratch_capacity is in bytes. */
int gba_switch_stop_linux_init_mapped(struct gba_switch_stop_linux *,struct gba_abi4_platform *,struct gba_linux_capture *,gba_capture_poll *,struct gba_linux_save *,void *,size_t,unsigned,size_t,uint8_t *,size_t,void *,int (*)(void *,uint64_t *),uint64_t);
int gba_switch_stop_linux_step(void *,unsigned,unsigned);
#endif
