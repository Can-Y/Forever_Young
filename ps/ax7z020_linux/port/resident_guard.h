#ifndef AX7020_RESIDENT_GUARD_H
#define AX7020_RESIDENT_GUARD_H

#include <stdint.h>

/* The supervisor owns Guide handling so a game loop cannot swallow the exit
 * request. A graceful return gets a bounded grace period, then the supervisor
 * may force a child restart. */
struct resident_guard {
    uint64_t deadline_ms;
    uint32_t grace_ms;
    int pending;
};

void resident_guard_init(struct resident_guard *guard, uint32_t grace_ms);
/* Returns 1 when a new Guide request was accepted. Guide in a menu, or a
 * duplicate request already pending, returns 0. */
int resident_guard_guide(struct resident_guard *guard, int in_game,
                         uint64_t now_ms);
/* Child state is 'G' in game and 'M' in a menu. Returns 1 when the child
 * reports that a pending Guide request reached the menu. */
int resident_guard_child_state(struct resident_guard *guard, char state,
                               uint64_t now_ms);
/* Returns 2 when the child failed to return within the grace period. */
int resident_guard_tick(struct resident_guard *guard, uint64_t now_ms);

#endif
