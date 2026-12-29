#ifndef SMS_ROM_STAGE_H
#define SMS_ROM_STAGE_H
#include <stddef.h>
#include <stdint.h>
#include "../../common/sega_media.h"

/* Restricted NTSC SMS/GG/SG-1000 ROM staging experiment. Caller owns reset, exclusive
 * DDR allocation and file lifetime; no platform MMIO or SD driver here. */
#include "../../common/rom_window.h"
typedef rom_window_ops sms_rom_stage_ops;

/* File length congruent to 512 mod 1024 is treated as a copier header and
 * stripped before copying. On every error leave core held; caller quarantines
 * the partially modified buffer and must not start the game. */
int sms_rom_stage(const sms_rom_stage_ops *ops, uint32_t file_bytes,
                  int mode, void *buffer, size_t capacity, uint32_t ddr_base,
                  uint32_t *image_bytes, uint32_t *rom_mask);
#endif
