#ifndef AX7020_CONSOLE_SWITCH_H
#define AX7020_CONSOLE_SWITCH_H
#include <stdint.h>
/* Each callback: 0 complete, 1 pending, -1 definitely refused without a
 * new side effect, -2 unknown. Caller holds one exclusive platform lease
 * through the whole transaction. stop must save before releasing the core;
 * drain must prove all relevant AXI/DDR/display traffic has retired. A
 * callback returning 1 owns its in-flight operation: subsequent calls in the
 * same phase must poll it, never submit a second copy. */
typedef int (*console_switch_op)(void *,unsigned old_core,unsigned new_core);
struct console_switch_ops {
 void *ctx;console_switch_op verify,stop,drain,unbind,program,identity,reset,bind,display;
};
struct console_switch {struct console_switch_ops ops;unsigned old_core,new_core,phase,changed;uint64_t phase_start,timeout;};
int console_switch_init(struct console_switch *,const struct console_switch_ops *,unsigned old_core,unsigned new_core,uint64_t now_ms,uint64_t timeout_ms);
/* 0 pending, 1 complete, -1 refused with prior state intact, -2 quarantine.
 * On -2 keep ownership: never silently reset, reconfigure or reuse DDR. */
int console_switch_step(struct console_switch *,uint64_t now_ms);
#endif
