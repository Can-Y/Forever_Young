#ifndef AX7020_GB_FRONTEND_LOADER_H
#define AX7020_GB_FRONTEND_LOADER_H
#include "gb_stage_mbc1.h"

/* Returns 0 on staged/start success, -1 if no hardware callback ran, and -2
 * if staging has begun but its outcome is not proven. Does not implement a
 * save path or prove video capture. The caller owns the hardware lease. */
int gb_frontend_load(const char *,const char *,uint8_t *,uint32_t,
                     const struct gb_stage_mbc1_ops *,gb_stage_progress,void *);
#endif
