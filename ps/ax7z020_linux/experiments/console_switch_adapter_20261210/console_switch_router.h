#ifndef CONSOLE_SWITCH_ROUTER_H
#define CONSOLE_SWITCH_ROUTER_H
#include "console_switch.h"
/* The common ops and per-core STOP/DRAIN providers must hold the same lease.
 * Missing core providers fail verification before mutation; this router does
 * not itself prove that providers are safe or program the FPGA. */
struct console_core_ops {void *ctx;console_switch_op stop,drain;};
struct console_switch_router {struct console_switch_ops common,wrapped;struct console_core_ops core[8];};
int console_switch_router_init(struct console_switch_router *,const struct console_switch_ops *,const struct console_core_ops core[4]);
int console_switch_router_init5(struct console_switch_router *,const struct console_switch_ops *,const struct console_core_ops core[6]);
int console_switch_router_init6(struct console_switch_router *,const struct console_switch_ops *,const struct console_core_ops core[7]);
int console_switch_router_init7(struct console_switch_router *,const struct console_switch_ops *,const struct console_core_ops core[8]);
int console_switch_router_init4(struct console_switch_router *,const struct console_switch_ops *,const struct console_core_ops core[5]);
#endif
