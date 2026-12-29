#ifndef AX7020_CONSOLE_LOOP_H
#define AX7020_CONSOLE_LOOP_H
#include "console_runtime.h"
#include <stdint.h>
struct console_loop_ops {
 void *ctx;
 int (*read_levels)(void *,uint32_t *);
 uint64_t (*now_ms)(void *);
 /* A nonzero result means the backend's frame/AXI state is uncertain. */
 int (*game_tick)(void *);
 /* Return 1 for a pending graceful shutdown, 0 otherwise, <0 on error. */
 int (*shutdown_requested)(void *);
};
/* Bounded iteration: 0 continue, 1 recoverable user/save failure, 2 safe
 * exit, -1 I/O error, -2 quarantined. On -2 the caller must retain the
 * platform lease and must not reset or reconfigure the PL blindly. */
int console_loop_step(struct console_runtime *,const struct console_loop_ops *);
#endif
