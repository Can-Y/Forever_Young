#ifndef AX7020_CORE_ROM_COUNT_POSIX_H
#define AX7020_CORE_ROM_COUNT_POSIX_H

#include "core_registry.h"
#include <stdint.h>

/* Count ROM files without changing the active menu index. Directory I/O
 * errors are negative; a missing directory is a known count of zero. */
int core_rom_count_posix_profile(const struct core_profile *profile,
                                 uint64_t *count);

typedef int (*core_rom_count_filter)(unsigned core, const char *path,
                                     void *ctx);

int core_rom_count_posix_profile_filtered(const struct core_profile *profile,
                                          core_rom_count_filter filter,
                                          void *filter_ctx, uint64_t *count);

#endif
