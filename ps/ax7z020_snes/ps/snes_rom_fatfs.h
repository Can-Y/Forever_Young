#ifndef SNES_ROM_FATFS_H
#define SNES_ROM_FATFS_H
#include <stddef.h>
#include <stdint.h>
#include "snes_profile.h"
/* Experimental PS-side transaction. The platform owns static isolation,
 * reset, DDR reservation, cache policy and reliable mailbox completion. */
struct snes_rom_loader { int quarantined; };
struct snes_rom_ops {
 void *ctx;
 /* Stable exclusive, drained ownership lease, held for the entire load;
  * a momentary status sample cannot provide this guarantee. */
 int (*safe)(void *);
 int (*clean)(void *,void *,size_t); /* DDR data visible to PL */
 int (*empty_sram)(void *); /* 0 confirmed, 1 definite reject, other uncertain */
 /* 0 confirmed OK, 1 definite rejection, other = outcome uncertain. */
 int (*command)(void *,uint8_t,uint32_t,uint32_t);
 int (*address_valid)(void *,void *,size_t,uint32_t,uint32_t); /* owned DDR mapping/windows */
};
/* Cold start/recovery only. Never clear quarantine while ownership is unknown. */
void snes_rom_loader_init(struct snes_rom_loader *);
/* Caller supplies non-overlapping scratch and exact reserved DDR ROM window.
 * 0 success, -1 definite rejection, -2 uncertain/quarantined. */
int snes_rom_load_fatfs(struct snes_rom_loader *,const struct snes_rom_ops *,const char *path,
                        uint8_t *scratch,size_t scratch_capacity,uint8_t *rom_ddr,size_t rom_capacity,
                        uint32_t rom_phys,uint32_t wram_phys,snes_profile *accepted);
#endif
