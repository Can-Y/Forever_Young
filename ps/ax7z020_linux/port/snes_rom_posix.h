#ifndef SNES_ROM_POSIX_H
#define SNES_ROM_POSIX_H
#include "../../ax7z020_snes/ps/snes_rom_fatfs.h"
/* Caller supplies a continuously held lease, reserved DDR mapping and actual
 * hardware operations. -2 quarantines uncertain ownership or commands. */
int snes_rom_load_posix(struct snes_rom_loader *, const struct snes_rom_ops *,
                        const char *directory, const char *filename,
                        uint8_t *rom, size_t capacity, uint32_t rom_phys,
                        uint32_t wram_phys, snes_profile *accepted);
#endif
