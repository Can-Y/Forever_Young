#include "resident_game_tick.h"

int resident_game_tick(void *ctx, uint64_t (*now)(void *),
                       int (*tick)(void *, unsigned, uint64_t), unsigned core)
{
    if (!now || !tick || !core)
        return -1;
    return tick(ctx, core, now(ctx));
}
