#define _POSIX_C_SOURCE 200809L
#include "core_compat.h"
#include "../../ax7z020_nes/ps/include/nes_profiles.h"
#include "../../ax7z020_gameboy/ps/mbc1_exp/gb_cart_profile.h"
#include "sms13/sms_rom_posix.h"
#include "gba_save_policy_posix.h"
#include "../../ax7z020_snes/ps/snes_profile.h"
#include <errno.h>
#include <fcntl.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

struct mapper_capability {
    unsigned core;
    const uint32_t *mappers;
    size_t count;
    int any;
};

/* Keep these lists aligned with the PL profile currently on the board.
 * NES uses the shared DDR header check in core_compat_supported.
 * GB/GBC: gb_cart_parse checks exact type, RAM, color mode and size.
 * GBA: save-class compatibility (SRAM, EEPROM, Flash).
 * SNES: plain LoROM/HiROM and CX4 LoROM (requires matching PL).
 */
static const uint32_t gb_mappers[] = {0u, 1u, 2u, 3u, 5u};
static const uint32_t gba_mappers[] = {1u, 2u, 3u};
static const uint32_t snes_mappers[] = {
    SNES_PROFILE_PLAIN_LOROM, SNES_PROFILE_CX4_LOROM, SNES_PROFILE_PLAIN_HIROM
};
static const uint32_t sms_mappers[] = {0u};
static const uint32_t neo_mappers[] = {0u};

static const struct mapper_capability capabilities[] = {
    {2u, gb_mappers, sizeof(gb_mappers) / sizeof(gb_mappers[0]), 0},
    {3u, gba_mappers, sizeof(gba_mappers) / sizeof(gba_mappers[0]), 0},
    {4u, snes_mappers, sizeof(snes_mappers) / sizeof(snes_mappers[0]), 0},
    {5u, sms_mappers, sizeof(sms_mappers) / sizeof(sms_mappers[0]), 0},
#ifdef AX7020_GBC_IMAGE
    {7u, gb_mappers, sizeof(gb_mappers) / sizeof(gb_mappers[0]), 0},
#endif
    {6u, neo_mappers, sizeof(neo_mappers) / sizeof(neo_mappers[0]), 0},
};

static int read_prefix(const char *path, uint8_t *buf, size_t size)
{
    int fd;
    size_t done = 0;
    if (!path || !buf || !size) {
        errno = EINVAL;
        return -1;
    }
    fd = open(path, O_RDONLY | O_CLOEXEC | O_NOFOLLOW);
    if (fd < 0)
        return -1;
    while (done < size) {
        ssize_t n = read(fd, buf + done, size - done);
        if (n < 0 && errno == EINTR)
            continue;
        if (n <= 0) {
            close(fd);
            if (n == 0)
                errno = EIO;
            return -1;
        }
        done += (size_t)n;
    }
    if (close(fd)) {
        errno = EIO;
        return -1;
    }
    return 0;
}

static int snes_mapper(const char *path, uint32_t *mapper)
{
    struct stat st;
    snes_profile profile;
    void *image;
    int fd, ok;
    fd = open(path, O_RDONLY | O_CLOEXEC | O_NOFOLLOW);
    if (fd < 0) return -1;
    if (fstat(fd, &st) || !S_ISREG(st.st_mode) || st.st_size < 0x8000 ||
        st.st_size > 0x800000 + 512) { close(fd); return -1; }
    image = mmap(NULL, (size_t)st.st_size, PROT_READ, MAP_PRIVATE, fd, 0);
    if (image == MAP_FAILED) { close(fd); return -1; }
    ok = snes_profile_parse_image(image, (size_t)st.st_size, &profile);
    munmap(image, (size_t)st.st_size);
    close(fd);
    if (!ok) return -1;
    *mapper = profile.mapper;
    return 0;
}

int core_compat_classify(unsigned core, const char *path, uint32_t *mapper)
{
    uint8_t h[0x150];
    struct gba_save_policy p;
    if (!mapper || !path || !*path)
        return -1;
    *mapper = UINT32_MAX;
    switch (core) {
    case 1u:
        if (read_prefix(path, h, 16u) || memcmp(h, "NES\x1a", 4u))
            return -1;
        *mapper = (uint32_t)(h[6] >> 4) | (uint32_t)(h[7] & 0xf0u);
        if ((h[7] & 0x0cu) == 8u)
            *mapper |= (uint32_t)(h[8] & 0x0fu) << 8;
        return 0;
#ifdef AX7020_GBC_IMAGE
    case 7u:
#endif
    case 2u: {
        struct stat st;
        struct gb_image_info info;
        if (lstat(path, &st) || !S_ISREG(st.st_mode) || read_prefix(path, h, sizeof h) ||
            gb_cart_parse(h, sizeof h, st.st_size, core == 7u, &info)) return -1;
        *mapper = info.mapper;
        return 0;
    }
    case 3u:
        if (gba_save_policy_path(path, &p))
            return -1;
        *mapper = p.kind;
        return 0;
    case 4u:
        return snes_mapper(path, mapper);
    case 5u: {
        uint32_t length;
        int fd = sms_open_image(AT_FDCWD, path, &length);
        if (fd < 0) return -1;
        close(fd);
        *mapper = 0u;
        return 0;
    }
    case 6u:
        if (read_prefix(path, h, 1u))
            return -1;
        *mapper = 0u;
        return 0;
    default:
        return -1;
    }
}

int core_compat_supported(unsigned core, const char *path)
{
    uint32_t mapper;
    const struct mapper_capability *cap = NULL;
    size_t i;
    if (core == 1u) {
        uint8_t h[16];
        return path && *path && !read_prefix(path, h, sizeof h) && !nes_check_header(h, 1);
    }
    for (i = 0; i < sizeof(capabilities) / sizeof(capabilities[0]); ++i)
        if (capabilities[i].core == core) {
            cap = &capabilities[i];
            break;
        }
    if (!cap)
        return 0;
    if (core_compat_classify(core, path, &mapper))
        return 0;
    if (cap->any)
        return 1;
    for (i = 0; i < cap->count; ++i)
        if (cap->mappers[i] == mapper)
            return 1;
    return 0;
}

const char *core_compat_name(unsigned core)
{
    switch (core) {
    case 1u: return "NES";
    case 2u: return "GB";
    case 3u: return "GBA";
    case 4u: return "SNES";
    case 5u: return "SMS";
    case 6u: return "NEOGEO";
    case 7u: return "GBC";
    default: return "UNKNOWN";
    }
}
