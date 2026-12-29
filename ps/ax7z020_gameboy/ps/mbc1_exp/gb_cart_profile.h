#ifndef AX7020_GB_CART_PROFILE_H
#define AX7020_GB_CART_PROFILE_H
#include "../gb_header.h"

/* Both cores share the 2 MiB read-only ROM aperture. Only volatile RAM
 * is supported. Return the MBC family, not the cartridge type byte. */
static inline int gb_cart_family(unsigned type, unsigned ram)
{
    switch (type) {
    case 0x00: return ram ? -1 : 0;
    case 0x01: return ram ? -1 : 1;
    case 0x11: return ram ? -1 : 3;
    case 0x19:
    case 0x1c: return ram ? -1 : 5; /* rumble output unconnected */
#ifdef AX7020_GB_CART_RAM
    case 0x05: return ram ? -1 : 2; /* internal 512 x 4 */
    case 0x08: return ram == 1 || ram == 2 ? 0 : -1;
    case 0x02: return ram >= 1 && ram <= 3 ? 1 : -1;
    case 0x12: return ram >= 1 && ram <= 3 ? 3 : -1;
    case 0x1a:
    case 0x1d: return ram >= 1 && ram <= 3 ? 5 : -1;
#endif
    default: return -1;
    }
}

static inline int gb_cart_parse(const uint8_t *h, size_t available, uint64_t size,
                                int color, struct gb_image_info *out)
{
    uint8_t sum = 0;
    if (!h || available < 0x150) return -1;
    for (unsigned i = 0x134; i <= 0x14c; ++i)
        sum = (uint8_t)(sum - h[i] - 1);
    if (sum != h[0x14d]) return -2;
    if (color ? (h[0x143] != 0x80 && h[0x143] != 0xc0)
              : (h[0x143] & 0xc0) == 0xc0) return -3;

    unsigned code = h[0x148], ram = h[0x149];
    int family = gb_cart_family(h[0x147], ram);
    if (family < 0 || code > 6 || (!family && code) ||
        (family == 2 && code > 3) || size != (32768u << code)) return -3;
    if (out) {
        static const uint32_t bytes[] = {0, 2048, 8192, 32768};
        out->rom_bytes = (uint32_t)size;
        /* One byte per addressable MBC2 nibble in the hardware backing. */
        out->ram_bytes = family == 2 ? 512u : bytes[ram];
        out->mapper = (uint8_t)family;
        out->battery = 0;
    }
    return 0;
}
#endif
