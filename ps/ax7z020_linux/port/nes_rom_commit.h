#ifndef AX7020_NES_ROM_COMMIT_H
#define AX7020_NES_ROM_COMMIT_H
#include "nes_rom_stage.h"
#include <stdint.h>
/* All operations are synchronous and return zero only after completion.
 * Preflight must verify the matching PL, exclusive lease, reset/status and
 * reserved DDR; no callback may rely on this function to drain DMA. */
struct nes_rom_commit_ops {
 void *ctx;
 int (*preflight)(void *,const struct nes_rom_image *);
 int (*hold)(void *);
 int (*options)(void *,unsigned chr_ram,unsigned flags);
 int (*mapper)(void *,unsigned mapper,unsigned prg_size,unsigned chr_size);
 int (*prg)(void *,const uint8_t *,unsigned);
 int (*chr)(void *,const uint8_t *,unsigned,unsigned chr_ram);
 int (*sram)(void *,const uint8_t *,unsigned);
 int (*publish)(void *);
 int (*release)(void *);
};
/* 0 success, -1 refused before mutation, -2 hardware outcome uncertain:
 * retain the lease and quarantine; do not reset or reconfigure blindly. */
int nes_rom_commit(const struct nes_rom_image *,const uint8_t *sram,unsigned sram_size,const struct nes_rom_commit_ops *);
#endif
