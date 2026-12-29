#ifndef FPGA_MANAGER_SWITCH_H
#define FPGA_MANAGER_SWITCH_H
#include "fpga_manager_program.h"
/* PROGRAM-phase adapter. guard must verify the exact old/new pair, live drain
 * evidence, compatibility and the staged target hash; lease remains valid
 * through later identity/bind phases. This cannot itself prove those facts. */
struct fpga_manager_switch {const char *manager_dir,*firmware[8];void *ctx;int (*lease)(void *);int (*guard)(void *,unsigned,unsigned);unsigned old_core,new_core;int active,done,failed;};
int fpga_manager_switch_program(void *,unsigned,unsigned);
#endif
