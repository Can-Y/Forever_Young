#pragma once
#include "sms_rom_stage.h"
/* The caller owns the lease, DDR and hardware callbacks. read_at is
 * supplied by this adapter. A failure leaves the core held. */
int sms_stage_file(int dir,const char *name,const sms_rom_stage_ops *ops,
 void *buffer,size_t capacity,uint32_t base,uint32_t *bytes,uint32_t *mask);
