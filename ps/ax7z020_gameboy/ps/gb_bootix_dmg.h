#ifndef AX7Z020_GB_BOOTIX_DMG_H
#define AX7Z020_GB_BOOTIX_DMG_H
#include <stdint.h>

#ifdef AX7020_EXTERNAL_BOOTIX
int load_bootix(uint8_t destination[256]);
#else
extern const uint8_t gb_bootix_dmg[256];
#endif
#endif
