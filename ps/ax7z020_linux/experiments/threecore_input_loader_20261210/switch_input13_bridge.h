#ifndef AX7020_SWITCH_INPUT13_BRIDGE_H
#define AX7020_SWITCH_INPUT13_BRIDGE_H
#include "console_switch.h"
#include "input13_candidate.h"
/* The bridge binds the target through the core ID and derives its logical
 * mask from input_abi. The underlying ops own PL, drain transactions and
 * verify the target identity. */
struct switch_input13_bridge {struct console_switch_ops inner,wrapped;struct input13 *input;
 int released;unsigned saved_full,next_full;int next_full_valid;};
int switch_input13_bridge_init(struct switch_input13_bridge *,const struct console_switch_ops *,
 struct input13 *);
const struct console_switch_ops *switch_input13_bridge_ops(struct switch_input13_bridge *);
/* Supply the menu's desired FULL value before a switch; no GPIO write occurs
 * until the target is rebound while display DMA remains stopped. */
int switch_input13_bridge_set_next_full(struct switch_input13_bridge *,unsigned);
#endif

