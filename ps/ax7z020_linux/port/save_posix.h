#ifndef AX7020_SAVE_POSIX_H
#define AX7020_SAVE_POSIX_H
#include <stddef.h>
/* Caller supplies an existing backend-compatible save directory and filename,
 * freezes the core and validates the save type/size before invoking these.
 * commit: 0 durable, -1 failed before replacement, -2 replacement completed
 * but directory sync failed (outcome uncertain; keep the core dirty).
 * load: 0 exact-size data, 1 missing, -1 error or wrong size. */
int save_posix_commit(const char *directory, const char *filename, const void *data, size_t length);
int save_posix_load(const char *directory, const char *filename, void *data, size_t length);
#endif
