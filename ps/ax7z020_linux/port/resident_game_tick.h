#ifndef RESIDENT_GAME_TICK_H
#define RESIDENT_GAME_TICK_H
#include <stdint.h>

/* Call only after the menu/load step returns: loading can block long enough
 * for a previously sampled timestamp to precede the video session start. */
int resident_game_tick(void *ctx, uint64_t (*now)(void *),
                       int (*tick)(void *, unsigned, uint64_t), unsigned core);
#endif
