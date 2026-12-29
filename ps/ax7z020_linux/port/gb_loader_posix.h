#ifndef AX7020_GB_LOADER_POSIX_H
#define AX7020_GB_LOADER_POSIX_H
#include <stdint.h>
#include "gb_stage_mbc1.h"
/* The caller owns the scratch region and hardware/DDR leases until the
 * backend proves all transactions retired. Unsupported save types are
 * rejected before any hardware callback; this is not a battery-save path. */
int gb_loader_posix_load(const char *directory,const char *name,uint8_t *scratch,
                         uint32_t capacity,const struct gb_stage_mbc1_ops *ops,
                         gb_stage_progress progress,void *progress_context);
#endif
