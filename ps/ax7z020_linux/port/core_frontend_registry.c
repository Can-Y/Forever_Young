#include "core_frontend_registry.h"

static const struct core_profile *profile(
    struct core_frontend_registry *b, unsigned core)
{
    return b && b->registry ? core_registry_find(b->registry, core) : 0;
}

static int ready(void *ctx, unsigned core)
{
    return core_registry_profile_ready(profile(ctx, core));
}

static int switch_core(void *ctx, unsigned old_core, unsigned new_core)
{
    struct core_frontend_registry *b = ctx;
    const struct core_profile *next = profile(b, new_core);
    if (old_core == new_core)
        return 0;
    if (!next || !next->select)
        return -1;
    return next->select(next->ctx, old_core, new_core);
}

static int load(void *ctx, unsigned core, const char *rom)
{
    const struct core_profile *p = profile(ctx, core);
    if (!p || !p->load)
        return -1;
    return p->load(p->ctx, rom);
}

static int save(void *ctx, unsigned core)
{
    const struct core_profile *p = profile(ctx, core);
    if (!p || !p->save)
        return -1;
    return p->save(p->ctx);
}

static int stop(void *ctx, unsigned core)
{
    const struct core_profile *p = profile(ctx, core);
    if (!p || !p->stop)
        return -1;
    return p->stop(p->ctx);
}

int core_frontend_registry_init(struct core_frontend_registry *bridge,
                                const struct core_registry *registry)
{
    if (!bridge || !registry)
        return -1;
    bridge->registry = registry;
    bridge->ops.ready = ready;
    bridge->ops.switch_core = switch_core;
    bridge->ops.load = load;
    bridge->ops.save = save;
    bridge->ops.stop = stop;
    return 0;
}

const struct console_frontend_ops *core_frontend_registry_ops(
    struct core_frontend_registry *bridge)
{
    return bridge ? &bridge->ops : 0;
}

int core_frontend_registry_tick(struct core_frontend_registry *bridge,
                                unsigned core, uint64_t now_ms)
{
    const struct core_profile *p = profile(bridge, core);
    if (!p || !p->tick)
        return 0;
    return p->tick(p->ctx, now_ms);
}
