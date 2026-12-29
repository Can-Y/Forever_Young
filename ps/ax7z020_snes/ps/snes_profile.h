#ifndef SNES_PROFILE_H
#define SNES_PROFILE_H
#include <stdint.h>
#include <stddef.h>
/* Mailbox command 0x30 uses mapper IDs, not raw ROM header modes. */
enum { SNES_PROFILE_PLAIN_LOROM = 0, SNES_PROFILE_PLAIN_HIROM = 1, SNES_PROFILE_CX4_LOROM = 0x40, SNES_REGION_NTSC = 0 };
typedef struct {
    uint32_t mapper, region, rom_window_bytes, wram_window_bytes;
    uint32_t image_bytes, copier_header_bytes;
    int metadata_verified;
} snes_profile;
/* Returns 1 only for the narrow hardware candidate. The caller must obtain
 * metadata from a verified, fail-closed image parser and pad/map ROM safely.
 * metadata_verified is not an authentication mechanism. */
int snes_profile_supported(const snes_profile *p);
/* Accepts a conservative LoROM/HiROM subset with a plausible header, exact image
 * length, no SRAM and Japan/USA region; rejects ambiguous cases. */
int snes_profile_parse_image(const uint8_t *file, size_t length, snes_profile *out);
/* Destination is the reserved 8 MiB ROM window. Caller controls coherence and
 * ensures no PL access during mutation; never call on overlapping buffers. */
int snes_profile_fill_rom_window(const uint8_t *file, size_t length,
                                  const snes_profile *p, uint8_t *dst, size_t dst_len);
#endif
