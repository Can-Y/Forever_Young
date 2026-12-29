#ifndef WS_TV11_SAVE_H
#define WS_TV11_SAVE_H
#include "ws_stage.h"

/* Lifetime is one resident game. No writes until the owner proves HALT,
 * DDR retirement and video quiescence. A failed commit keeps the session. */
typedef struct {
    char key[69];
    uint32_t length;
    unsigned loaded;
    uint8_t initial[524288];
} ws_save_state;

int ws_restore(ws_save_state *, const ws_lease *, const ws_cart_info *, const char *dir);
int ws_commit(ws_save_state *, const ws_lease *, const char *dir);
#endif
