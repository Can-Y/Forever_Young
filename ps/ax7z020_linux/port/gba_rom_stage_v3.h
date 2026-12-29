#ifndef GBA_ROM_STAGE_V3_H
#define GBA_ROM_STAGE_V3_H
#include "gba_rom_stage.h"
/* Experimental ABI-v3 loader. Call only after the target's save capability,
 * exact ROM save kind and size are independently identified. Kind 0 means no
 * save; 1 SRAM, 2 EEPROM, 3 Flash. Never guess an unknown EEPROM size. */
int gba_rom_stage_load_v3(struct gba_rom_stage *,uint8_t *destination,
 uint32_t rom_base,uint32_t rom_window,uint32_t rom_size,
 uint32_t data_base,uint32_t data_window,unsigned save_kind,unsigned save_size);
#endif
