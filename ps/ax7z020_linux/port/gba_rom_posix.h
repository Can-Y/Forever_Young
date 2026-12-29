#ifndef GBA_ROM_POSIX_H
#define GBA_ROM_POSIX_H
#include "gba_rom_stage.h"
/* Isolated experiment. Caller owns the platform/SD lease and must validate
 * firmware identity and the requested save type before touching hardware.
 * V3 additionally checks ROM signatures, rejects unknown/conflicting kinds,
 * and requires an independently established EEPROM capacity. */
int gba_rom_posix_load(const char *directory, const char *name,
 struct gba_rom_stage *hardware, uint8_t *destination,
 uint32_t rom_base, uint32_t rom_window, uint32_t data_base,
 uint32_t data_window, unsigned save_bytes);
int gba_rom_posix_load_v3(const char *directory, const char *name,
 struct gba_rom_stage *hardware, uint8_t *destination,
 uint32_t rom_base, uint32_t rom_window, uint32_t data_base,
 uint32_t data_window, unsigned save_kind,unsigned save_bytes);
#endif
