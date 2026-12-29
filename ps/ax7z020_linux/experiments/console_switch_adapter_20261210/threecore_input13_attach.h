#ifndef THREECORE_INPUT13_ATTACH_H
#define THREECORE_INPUT13_ATTACH_H
#include "threecore_switch_linux.h"
#include "switch_input13_bridge.h"
/* Attach before the first switch; bridge/input must outlive the switch. The
 * caller initializes input13 and must independently verify each target's GPIO
 * hardware ABI before identity succeeds. 0=no error; -1=refused. */
int threecore_input13_attach(struct threecore_switch_linux *,struct switch_input13_bridge *,struct input13 *);
/* Pass menu FULL setting explicitly; it is not written until target bind. */
int threecore_input13_select(struct threecore_switch_linux *,struct switch_input13_bridge *,unsigned,unsigned,unsigned);
#endif
