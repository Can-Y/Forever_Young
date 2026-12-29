#ifndef AX7020_NES_G08_H
#define AX7020_NES_G08_H

#include "nes_rom_stage.h"
#include "fw_sha256.h"
#include <string.h>

#ifndef CART_DDR
#error "G08 requires the TV11 DDR mapper interface"
#endif

/* Called only after normal validation and both reads. Hash the exact bytes
 * that are about to be committed. Never reopen by filename or edit the ROM. */
static inline void nes_g08_select(const uint8_t header[16], uint32_t total,
                                  struct nes_rom_image *image)
{
    static const uint8_t original[16] = {
        0x4e,0x45,0x53,0x1a,0x04,0x10,0x60,0x40,0,0,0,0,0,0,0,0
    };
    static const uint8_t expected[32] = {
        0x0b,0x3b,0x4b,0x02,0x6b,0xd0,0x03,0x54,
        0xb0,0xb9,0xa6,0x03,0x97,0x46,0x97,0x90,
        0xae,0xf5,0x29,0x0c,0x0e,0x37,0x03,0xbb,
        0xaf,0xdf,0xc8,0x96,0xad,0x41,0x99,0xf5
    };
    uint8_t digest[32];
    fw_sha256 hash;
    if (total != 196624u || image->mapper != 70u || image->flags != 0 ||
        image->chr_ram || image->prg_size != 65536u || image->chr_size != 131072u ||
        memcmp(header, original, sizeof original) != 0)
        return;

    fw_sha256_init(&hash);
    fw_sha256_update(&hash, header, sizeof original);
    fw_sha256_update(&hash, image->prg, image->prg_size);
    fw_sha256_update(&hash, image->chr, image->chr_size);
    fw_sha256_finish(&hash, digest);
    if (memcmp(digest, expected, sizeof expected) == 0)
        image->mapper = 152u;
}
#endif

