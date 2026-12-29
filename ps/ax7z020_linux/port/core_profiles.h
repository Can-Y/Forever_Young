#ifndef AX7020_CORE_PROFILES_H
#define AX7020_CORE_PROFILES_H
#include "core_registry.h"

#include "../../common/core_count.h"

/* A backend supplies only real operations. A missing ready callback is
 * exposed as not-ready, never as a guessed ready state. */
struct core_backend_ops {
    void *ctx;
    int (*ready)(void *ctx);
    int (*load)(void *ctx, const char *rom);
    int (*save)(void *ctx);
    int (*stop)(void *ctx);
    int (*tick)(void *ctx, uint64_t now_ms);
    int (*select)(void *ctx, unsigned old_core, unsigned new_core);
};

struct core_standard_profiles {
    struct core_profile profiles[AX7020_CORE_COUNT];
};

/* IDs are fixed to the six menu slots:
 *   1 NES, 2 GB, 3 GBA, 4 SNES, 5 SMS, 6 Neo Geo.
 * Adding another MiSTer family means extending this table and the menu slot
 * contract, not editing the console loop. */
int core_standard_profiles_init(struct core_registry *registry,
                                struct core_standard_profiles *storage,
                                const struct core_backend_ops *backends);

#endif
