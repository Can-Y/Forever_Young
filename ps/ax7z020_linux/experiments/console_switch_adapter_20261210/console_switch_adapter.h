#ifndef CONSOLE_SWITCH_ADAPTER_H
#define CONSOLE_SWITCH_ADAPTER_H
#include "console_switch.h"
/* Adapts the cooperative transaction to the existing synchronous frontend.
 * The caller owns the platform lease; wait_tick must service/watchdog and wait
 * without touching PL or releasing ownership. It returns nonzero on abort.
 * Time must be monotonic and advancing even during wait_tick. */
struct console_switch_adapter {
 struct console_switch_ops ops;
 void *clock_ctx;
 int (*now_ms)(void *,uint64_t *);
 int (*wait_tick)(void *);
 uint64_t phase_timeout_ms,total_timeout_ms;
 int busy,quarantined;
};
int console_switch_adapter_run(struct console_switch_adapter *,unsigned,unsigned);
#endif
