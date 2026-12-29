#ifndef AX7020_GBC_HEADER_H
#define AX7020_GBC_HEADER_H
#include "../../ax7z020_gameboy/ps/mbc1_exp/gb_cart_profile.h"

static inline int gbc_header_valid(const uint8_t *h, size_t available, uint64_t size)
{
    return gb_cart_parse(h, available, size, 1, NULL) == 0;
}
#endif
