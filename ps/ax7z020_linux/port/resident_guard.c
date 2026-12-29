#include "resident_guard.h"

void resident_guard_init(struct resident_guard *guard, uint32_t grace_ms)
{
    if (!guard)
        return;
    guard->deadline_ms = 0;
    guard->grace_ms = grace_ms;
    guard->pending = 0;
}

int resident_guard_guide(struct resident_guard *guard, int in_game,
                         uint64_t now_ms)
{
    if (!guard || !in_game || guard->pending)
        return 0;
    guard->pending = 1;
    guard->deadline_ms = now_ms + guard->grace_ms;
    return 1;
}

int resident_guard_child_state(struct resident_guard *guard, char state,
                               uint64_t now_ms)
{
    (void)now_ms;
    if (!guard || !guard->pending || state != 'M')
        return 0;
    guard->pending = 0;
    guard->deadline_ms = 0;
    return 1;
}

int resident_guard_tick(struct resident_guard *guard, uint64_t now_ms)
{
    if (!guard || !guard->pending || now_ms < guard->deadline_ms)
        return 0;
    guard->pending = 0;
    guard->deadline_ms = 0;
    return 2;
}
