#ifndef RESIDENT_RESET_GATE_H
#define RESIDENT_RESET_GATE_H
#include <stdatomic.h>
/* Allocate in MAP_SHARED before fork. A child latches unsafe before any
 * operation that can start DMA or replace PL. Only a fresh supervisor may
 * initialize it; a latched state cannot be reopened by the child. This is a
 * process-failure gate, not evidence that hardware transactions are drained. */
struct resident_reset_gate { _Atomic unsigned state; };
void resident_reset_gate_init(struct resident_reset_gate *);
void resident_reset_gate_ready(struct resident_reset_gate *);
void resident_reset_gate_latch(struct resident_reset_gate *);
int resident_reset_gate_allowed(const struct resident_reset_gate *);
#endif
