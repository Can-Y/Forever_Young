#ifndef AX7Z020_GB_HEADER_H
#define AX7Z020_GB_HEADER_H
#include <stddef.h>
#include <stdint.h>

/* gb_header.c serves the 32 KiB bring-up design. The banked GB/GBC
 * loaders use mbc1_exp/gb_cart_profile.h and report the mapper family. */
struct gb_image_info {
    uint32_t rom_bytes;
    uint32_t ram_bytes;
    uint8_t mapper;
    uint8_t battery;
};
#ifdef _WIN32
__declspec(dllexport)
#endif
int gb_header_parse(const uint8_t *header, size_t available,
                    uint32_t file_size, struct gb_image_info *out);
#endif
