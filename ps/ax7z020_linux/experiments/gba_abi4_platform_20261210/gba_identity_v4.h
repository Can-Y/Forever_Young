#ifndef GBA_IDENTITY_V4_H
#define GBA_IDENTITY_V4_H
#include "gba_full_identity.h"
/* Identity is necessary but not proof of trusted bitstream, DDR lease,
 * complete idle state, clock stability or safe reconfiguration. */
int gba_identify_v4(struct gba_dfx_exchange *);
#endif
