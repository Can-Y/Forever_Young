#ifndef AX7020_CORE_REGISTRY_H
#define AX7020_CORE_REGISTRY_H
#include "input_abi.h"
#include <stdint.h>

#define CORE_REGISTRY_MAX 32u

/* A core descriptor is intentionally metadata plus callbacks. New MiSTer
 * cores should be added by registering another descriptor, not by editing the
 * menu loop or the switch router. */
struct core_profile {
    unsigned id;                 /* stable nonzero core ID */
    const char *name;            /* user-facing long name */
    const char *short_name;      /* compact menu label */
    const char *rom_dir;         /* SD directory, e.g. /mnt/sd/games/GBA */
    const char *extension;       /* primary ROM suffix, e.g. .gba */
    uint32_t input_mask;         /* logical button bits consumed by the core */
    const struct input_abi_profile *input_profile; /* PL input transport */
    const char *pcap_name;       /* optional firmware image basename */
    uint8_t pcap_sha256[32];     /* zero when no PCAP is registered */
    int (*ready)(void *ctx);
    int (*load)(void *ctx, const char *rom);
    int (*save)(void *ctx);
    int (*stop)(void *ctx);
    int (*tick)(void *ctx, uint64_t now_ms);
    int (*select)(void *ctx, unsigned old_core, unsigned new_core);
    void *ctx;
};

struct core_registry {
    const struct core_profile *items[CORE_REGISTRY_MAX];
    unsigned count;
};

int core_registry_init(struct core_registry *);
int core_registry_add(struct core_registry *, const struct core_profile *);
const struct core_profile *core_registry_find(const struct core_registry *,
                                              unsigned id);
const struct core_profile *core_registry_at(const struct core_registry *,
                                            unsigned index);
unsigned core_registry_count(const struct core_registry *);
uint32_t core_registry_ready_mask(const struct core_registry *);
int core_registry_profile_ready(const struct core_profile *);

#endif
