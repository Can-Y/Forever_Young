#include "gb_cart_profile.h"

int gb_header_parse(const uint8_t *h, size_t available, uint32_t size,
                    struct gb_image_info *out)
{
    if (!out) return -1;
    out->rom_bytes = out->ram_bytes = out->mapper = out->battery = 0;
    return gb_cart_parse(h, available, size, 0, out);
}
