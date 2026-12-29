#ifndef AX7020_LYNX_STAGE_H
#define AX7020_LYNX_STAGE_H

#include <string.h>
#include "../common/rom_window.h"

enum { LNX_HEADER = 64, LNX_BOOT = 512, LNX_BASE = 0x08000000 };
enum lnx_result {
    LNX_OK, LNX_ARGUMENT, LNX_MAGIC, LNX_VERSION, LNX_GEOMETRY,
    LNX_LENGTH, LNX_ROTATION, LNX_EXTENSION, LNX_IO, LNX_UPLOAD
};

struct lnx_info {
    uint16_t page[2], version;
    uint8_t rotation, audin, eeprom;
    char title[33], maker[17];
    uint32_t bytes, mask;
    uint8_t config;
};

static inline unsigned lnx_le16(const uint8_t *p) {
    return p[0] | ((unsigned)p[1] << 8);
}

/* Return log2(page size) - 8. Bank 1 absence has its own enable bit. */
static inline int lnx_page_code(unsigned size) {
    switch (size) {
    case 256: return 0;
    case 512: return 1;
    case 1024: return 2;
    case 2048: return 3;
    default: return -1;
    }
}

static inline enum lnx_result lnx_parse(const uint8_t *h, size_t available,
                                        uint32_t file_size, struct lnx_info *out) {
    if (!out) return LNX_ARGUMENT;
    *out = (struct lnx_info){0};
    if (!h || available < LNX_HEADER || file_size < LNX_HEADER) return LNX_LENGTH;
    if (memcmp(h, "LYNX", 4)) return LNX_MAGIC;
    struct lnx_info info = {
        .page = {lnx_le16(h + 4), lnx_le16(h + 6)}, .version = lnx_le16(h + 8),
        .rotation = h[58], .audin = h[59], .eeprom = h[60]
    };
    if (info.version != 1) return LNX_VERSION;
    if (info.rotation > 2) return LNX_ROTATION;
    if (info.audin || info.eeprom || h[61] || h[62] || h[63]) return LNX_EXTENSION;
    int p0 = lnx_page_code(info.page[0]);
    int p1 = info.page[1] ? lnx_page_code(info.page[1]) : 0;
    if (p0 < 0 || p1 < 0) return LNX_GEOMETRY;
    info.bytes = 256u * (info.page[0] + info.page[1]);
    if (file_size - LNX_HEADER != info.bytes) return LNX_LENGTH;
    memcpy(info.title, h + 10, 32);
    memcpy(info.maker, h + 42, 16);
    info.config = p0 | (p1 << 2) | (!!info.page[1] << 4) | (info.rotation << 5);
    uint32_t span = 1;
    while (span < info.bytes) span <<= 1;
    info.mask = span - 1;
    *out = info;
    return LNX_OK;
}

/* read_at uses the same file as file_size. begin and bios_write return 0
 * only after PL acceptance. Caller holds HALT throughout and owns RUN. */
struct lnx_loader {
    rom_window_ops rom;
    int (*begin)(void *ctx, uint8_t config);
    int (*bios_write)(void *ctx, uint16_t addr, uint8_t byte);
};

static inline enum lnx_result lnx_stage(const struct lnx_loader *loader, uint32_t file_size,
                                       const uint8_t *bios, size_t bios_size,
                                       void *window, size_t capacity, struct lnx_info *out) {
    if (!out) return LNX_ARGUMENT;
    *out = (struct lnx_info){0};
    if (!loader || !loader->begin || !loader->bios_write || !bios ||
        bios_size != LNX_BOOT || !window) return LNX_ARGUMENT;
    const rom_window_ops *ops = &loader->rom;
    uint8_t header[LNX_HEADER];
    struct lnx_info info;
    if (file_size < LNX_HEADER) return LNX_LENGTH;
    if (!ops->read_at || ops->read_at(ops->ctx, 0, header, sizeof header)) return LNX_IO;
    enum lnx_result rc = lnx_parse(header, sizeof header, file_size, &info);
    if (rc) return rc;
    uint32_t bytes, mask;
    if (rom_window_stage(ops, LNX_HEADER, info.bytes, 0, window, capacity,
                         LNX_BASE, &bytes, &mask) || mask != info.mask || bytes != info.bytes)
        return LNX_IO;
    if (loader->begin(ops->ctx, info.config)) return LNX_UPLOAD;
    for (unsigned i = 0; i < LNX_BOOT; ++i) {
        if (ops->held_and_drained(ops->ctx) != 1 || loader->bios_write(ops->ctx, i, bios[i]))
            return LNX_UPLOAD;
    }
    if (ops->held_and_drained(ops->ctx) != 1) return LNX_UPLOAD;
    *out = info;
    return LNX_OK;
}

#endif
