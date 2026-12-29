#ifndef GBA_SAVE_LAYOUT_H
#define GBA_SAVE_LAYOUT_H
#include <stddef.h>
#include <stdint.h>
/* ABI4 flash candidate stores each logical save byte in a 32-bit word.
 * SRAM/Flash start at DATA+0x40000, EEPROM at DATA+0xc0000. Caller must
 * independently verify mapping, cache attributes, identity and lease. */
int gba_save_layout(void *,size_t,unsigned,size_t,uint32_t **,size_t *);
#endif
