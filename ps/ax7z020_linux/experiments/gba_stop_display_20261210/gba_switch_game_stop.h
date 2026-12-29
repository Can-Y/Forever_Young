#ifndef GBA_SWITCH_GAME_STOP_H
#define GBA_SWITCH_GAME_STOP_H
#include "gba_capture_boundary.h"
/* STOP callback: caller stops scheduling new frames before first call and
 * retains the exclusive platform/DDR lease. command returns 0 acknowledged,
 * 1 definitely rejected, 2 unknown; save returns 0 committed, 1 clean, else
 * failure. Save must be the real durable implementation; no-save is permitted
 * only when validated ROM metadata proves the cartridge has no save device. */
struct gba_switch_game_stop {struct gba_capture_boundary boundary;struct gba_linux_capture *capture;gba_capture_poll *poll;void *ctx;int (*now_ms)(void *,uint64_t *);int (*live)(void *);int (*command)(void *,uint8_t,uint32_t,uint32_t,uint32_t *);int (*save)(void *);uint64_t timeout;unsigned has_save,phase,failed,expected_old,allow_local;};
int gba_switch_game_stop_step(void *,unsigned,unsigned);
#endif
