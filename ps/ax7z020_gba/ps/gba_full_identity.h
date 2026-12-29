#ifndef GBA_FULL_IDENTITY_H
#define GBA_FULL_IDENTITY_H
#include "gba_dfx_exchange.h"
enum {GBA_ID_OK=0,GBA_ID_INVALID=-1,GBA_ID_IO=-2,GBA_ID_NOT_READY=-3,GBA_ID_MISMATCH=-4,GBA_ID_UNCERTAIN=-5};
/* Single-owner target with an ordered MMIO transport. IDs identify the wrapper
 * but do not by themselves establish DDR/video/SD lease or core readiness. */
int gba_full_identify(struct gba_dfx_exchange *);
#endif
