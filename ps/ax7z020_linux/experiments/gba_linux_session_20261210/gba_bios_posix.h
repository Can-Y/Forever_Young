#ifndef GBA_BIOS_POSIX_H
#define GBA_BIOS_POSIX_H
#include "gba_rom_stage.h"
/* Stages an externally provided 16 KiB BIOS. Caller must validate BIOS
 * provenance, platform identity, exclusive ownership and safe target state. */
int gba_bios_posix_load(const char *,const char *,struct gba_rom_stage *,uint8_t *,size_t);
#endif
