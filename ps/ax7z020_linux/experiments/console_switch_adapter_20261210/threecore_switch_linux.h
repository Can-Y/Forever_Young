#ifndef THREECORE_SWITCH_LINUX_H
#define THREECORE_SWITCH_LINUX_H
#include "console_switch_adapter.h"
#include "console_switch_router.h"
#include "fpga_manager_switch.h"
#include <stdint.h>
struct threecore_target {const char *source_dir,*source_name,*firmware_name;uint8_t sha256[32];};
/* Core STOP/DRAIN, platform guard, verify, unbind/rebind, identity and display
 * callbacks must operate on real resources, not test stubs. They retain one
 * lease through the whole transaction. This wrapper supplies ordering only. */
struct threecore_switch_linux {
 struct console_switch_router router;struct console_switch_adapter adapter;struct fpga_manager_switch manager;
 struct console_switch_ops platform;struct console_core_ops core[8];struct threecore_target target[8];
 const char *firmware_dir,*manager_dir;void *ctx;int (*lease)(void *);int (*guard)(void *,unsigned,unsigned);
 int (*clock)(void *,uint64_t *);int (*wait_tick)(void *);uint64_t phase_timeout,total_timeout;unsigned staged;
};
int threecore_switch_linux_init(struct threecore_switch_linux *);
int threecore_switch_linux_select(void *,unsigned,unsigned);
#endif
