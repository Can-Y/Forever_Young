#ifndef AX7020_CORE_COMPAT_H
#define AX7020_CORE_COMPAT_H

#include <stdint.h>

/* PS-side compatibility table for the currently loaded PL profile.
 * A core's mapper class is derived from the ROM header/contract; the table
 * below is the single place to update when a PL build gains a mapper. */
int core_compat_classify(unsigned core, const char *path, uint32_t *mapper);
int core_compat_supported(unsigned core, const char *path);
const char *core_compat_name(unsigned core);

#endif
