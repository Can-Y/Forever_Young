#include "core_registry.h"
#include <string.h>

int core_registry_init(struct core_registry *r)
{
    if (!r)
        return -1;
    memset(r, 0, sizeof(*r));
    return 0;
}

int core_registry_add(struct core_registry *r, const struct core_profile *p)
{
    unsigned i;
    if (!r || !p || !p->id || p->id > CORE_REGISTRY_MAX ||
        r->count >= CORE_REGISTRY_MAX || !p->name || !p->short_name ||
        !p->rom_dir || !p->extension || !p->input_profile ||
        !input_abi_mask_valid(p->input_profile, p->input_mask))
        return -1;
    for (i = 0; i < r->count; i++)
        if (r->items[i]->id == p->id)
            return -1;
    r->items[r->count++] = p;
    return 0;
}

const struct core_profile *core_registry_find(const struct core_registry *r,
                                              unsigned id)
{
    unsigned i;
    if (!r)
        return 0;
    for (i = 0; i < r->count; i++)
        if (r->items[i]->id == id)
            return r->items[i];
    return 0;
}

const struct core_profile *core_registry_at(const struct core_registry *r,
                                            unsigned index)
{
    return r && index < r->count ? r->items[index] : 0;
}

unsigned core_registry_count(const struct core_registry *r)
{
    return r ? r->count : 0;
}

uint32_t core_registry_ready_mask(const struct core_registry *r)
{
    uint32_t mask = 0;
    unsigned i;
    if (!r)
        return 0;
    for (i = 0; i < r->count; i++)
        if (core_registry_profile_ready(r->items[i]) == 1)
            mask |= 1u << (r->items[i]->id - 1u);
    return mask;
}

int core_registry_profile_ready(const struct core_profile *p)
{
    if (!p || !p->ready)
        return 0;
    return p->ready(p->ctx) == 1;
}
