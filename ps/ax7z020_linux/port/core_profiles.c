#include "core_profiles.h"
#include <string.h>

static int never_ready(void *ctx)
{
    (void)ctx;
    return 0;
}

static const struct {
    const char *name;
    const char *short_name;
    const char *rom_dir;
    const char *extension;
    const char *pcap_name;
} descriptors[AX7020_CORE_COUNT] = {
    /* Transport selection is centralized in input_abi_default_core_profile().
     * NES/GB stay on ABI13 until their PCAPs are rebuilt with the ABI32
     * bridge; GBA and future cores use the split ABI32 profile. */
    {"Nintendo Entertainment System", "NES", "/mnt/sd", ".nes", "nes.bin"},
    {"Nintendo Game Boy", "GB", "/mnt/sd/games/GB", ".gb", "gb.bin"},
    {"Game Boy Advance", "GBA", "/mnt/sd/games/GBA", ".gba", "gba.bin"},
    {"Super Nintendo", "SNES", "/mnt/sd/games/SNES", ".sfc", 0},
    {"Sega Master System", "SMS", "/mnt/sd/games/SMS", ".sms", 0},
    {"SNK Neo Geo", "NEOGEO", "/mnt/sd/assets/NEOGEO", ".neo", 0},
#ifdef AX7020_GBC_IMAGE
    {"Game Boy Color", "GBC", "/mnt/sd/games/GBC", ".gbc", "gbc.bin"},
#endif
};

int core_standard_profiles_init(struct core_registry *registry,
                                struct core_standard_profiles *storage,
                                const struct core_backend_ops *backends)
{
    unsigned i;
    if (!registry || !storage || !backends)
        return -1;
    if (core_registry_init(registry))
        return -1;
    memset(storage, 0, sizeof(*storage));
    for (i = 0; i < AX7020_CORE_COUNT; ++i) {
        struct core_profile *p = &storage->profiles[i];
        const struct core_backend_ops *b = &backends[i];
        p->id = i + 1u;
        p->name = descriptors[i].name;
        p->short_name = descriptors[i].short_name;
        p->rom_dir = descriptors[i].rom_dir;
        p->extension = descriptors[i].extension;
        if (input_abi_default_core_profile(p->id, &p->input_profile,
                                           &p->input_mask))
            return -1;
        p->pcap_name = descriptors[i].pcap_name;
        p->ready = b->ready ? b->ready : never_ready;
        p->load = b->load;
        p->save = b->save;
        p->stop = b->stop;
        p->tick = b->tick;
        p->select = b->select;
        p->ctx = b->ctx;
        if (core_registry_add(registry, p))
            return -1;
    }
    return 0;
}
