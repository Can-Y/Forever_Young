#ifndef AX7020_CORE_FRONTEND_REGISTRY_H
#define AX7020_CORE_FRONTEND_REGISTRY_H
#include "console_frontend.h"
#include "core_registry.h"

/* Bridges the six-slot console frontend to registered core profiles. The menu
 * loop never needs a core-specific switch statement. Adding a MiSTer core is
 * a descriptor registration plus its real backend callbacks. */
struct core_frontend_registry {
    const struct core_registry *registry;
    struct console_frontend_ops ops;
};

int core_frontend_registry_init(struct core_frontend_registry *bridge,
                                const struct core_registry *registry);
const struct console_frontend_ops *core_frontend_registry_ops(
                                struct core_frontend_registry *bridge);
int core_frontend_registry_tick(struct core_frontend_registry *bridge,
                                unsigned core, uint64_t now_ms);

#endif
