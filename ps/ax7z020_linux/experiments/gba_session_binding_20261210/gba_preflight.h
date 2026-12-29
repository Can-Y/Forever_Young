#ifndef GBA_PREFLIGHT_H
#define GBA_PREFLIGHT_H
#include <stdint.h>
/* Pure file validation before BIOS/PL mutation. Save kind/size must come from
 * trusted metadata: signature alone cannot distinguish EEPROM capacity. The
 * subsequent loader must independently revalidate while holding the lease. */
int gba_preflight(const char *,const char *,unsigned,unsigned,void *,int (*)(void *));
#endif
