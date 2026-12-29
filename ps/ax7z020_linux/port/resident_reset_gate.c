#include "resident_reset_gate.h"
_Static_assert(ATOMIC_INT_LOCK_FREE == 2, "cross-process gate requires lock-free atomics");
enum { STARTUP=0, MENU_READY=1, LATCHED=2 };
void resident_reset_gate_init(struct resident_reset_gate *g)
{ if(g)atomic_init(&g->state,STARTUP); }
void resident_reset_gate_ready(struct resident_reset_gate *g)
{ unsigned prior=STARTUP;if(g)(void)atomic_compare_exchange_strong(&g->state,&prior,MENU_READY); }
void resident_reset_gate_latch(struct resident_reset_gate *g)
{ if(g)atomic_store(&g->state,LATCHED); }
int resident_reset_gate_allowed(const struct resident_reset_gate *g)
{ return g && atomic_load(&g->state)==MENU_READY; }
