#ifndef AX7020_NES_ROM_STAGE_H
#define AX7020_NES_ROM_STAGE_H
#include <stdint.h>
struct nes_rom_image {
 uint8_t *prg,*chr;
 unsigned prg_size,chr_size,chr_ram,flags,mapper;
};
/* Read and validate the whole ROM before any PL mutation. Initialize the
 * image to zero before use; the caller owns the returned buffers. */
int nes_rom_stage(const char *directory,const char *name,struct nes_rom_image *image);
void nes_rom_release(struct nes_rom_image *image);
#endif
