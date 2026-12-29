#define _POSIX_C_SOURCE 200809L
#include "fds.h"
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

static uint16_t le16(const uint8_t *p)
{
    return p[0] | (uint16_t)p[1] << 8;
}

static int parse_side(struct fds_side *s, const uint8_t *p)
{
    if (memcmp(p, "\x01*NINTENDO-HVC*", 15) || p[56] != 2)
        return -1;
    s->face = p[21];
    s->disk = p[22];
    s->boot_id = p[25];
    s->declared = p[57];
    s->used = 58;
    /* Keep the tail byte-for-byte even if it isn't another standard file. */
    while (FDS_SIDE - s->used >= 17) {
        const uint8_t *h = p + s->used;
        if (h[0] != 3 || h[16] != 4)
            break;
        size_t block = 17u + le16(h + 13);
        if (block > FDS_SIDE - s->used)
            break;
        s->used += block;
        s->files++;
    }
    return s->files >= s->declared ? 0 : -1;
}

int fds_parse(struct fds_media *out, const uint8_t *image, size_t size)
{
    if (!out || !image || size < 16)
        return -1;
    struct fds_media m = {0};
    int header = !memcmp(image, "FDS\x1a", 4);
    m.raw = image + (header ? 16 : 0);
    m.size = size - (header ? 16 : 0);
    if (m.size != FDS_SIDE && m.size != 2 * FDS_SIDE && m.size != 4 * FDS_SIDE)
        return -1;
    m.sides = m.size / FDS_SIDE;
    if (header && image[4] != m.sides)
        return -1;
    for (unsigned i = 0; i < m.sides; ++i)
        if (parse_side(&m.side[i], m.raw + i * FDS_SIDE))
            return -1;
    *out = m;
    return 0;
}

/* FDP1: raw size, base CRC32, records CRC32, then ascending LE32 records.
 * Each packs an absolute raw offset in bits 31:8 and the new byte in 7:0. */
enum { HEADER = 16 };

static uint32_t crc32(const uint8_t *p, size_t n)
{
    uint32_t crc = UINT32_MAX;
    while (n--) {
        crc ^= *p++;
        for (int bit = 0; bit < 8; ++bit)
            crc = (crc >> 1) ^ ((crc & 1) ? UINT32_C(0xedb88320) : 0);
    }
    return ~crc;
}

static uint32_t get32(const uint8_t *p)
{
    return le16(p) | ((uint32_t)le16(p + 2) << 16);
}

static void put32(uint8_t *p, uint32_t v)
{
    for (unsigned i = 0; i < 4; ++i)
        p[i] = (uint8_t)(v >> (i * 8));
}

static int valid_media(const struct fds_media *m)
{
    return m && m->raw && (m->sides == 1 || m->sides == 2 || m->sides == 4)
        && m->size == m->sides * FDS_SIDE;
}

static int read_patch(const struct fds_media *m, const char *path, uint8_t **patch, size_t *size)
{
    *patch = NULL;
    *size = 0;
    if (!path)
        return 0;
    FILE *fp = fopen(path, "rb");
    if (!fp)
        return errno == ENOENT ? 0 : -1;
    size_t limit = HEADER + m->size * 4;
    uint8_t *buf = malloc(limit + 1);
    if (!buf) {
        fclose(fp);
        return -1;
    }
    size_t n = fread(buf, 1, limit + 1, fp);
    int error = ferror(fp);
    if (fclose(fp) || error || n < HEADER || n > limit || n % 4 ||
        memcmp(buf, "FDP1", 4) || get32(buf + 4) != m->size ||
        get32(buf + 8) != crc32(m->raw, m->size) ||
        get32(buf + 12) != crc32(buf + HEADER, n - HEADER))
        goto invalid;
    size_t next = 0;
    for (size_t i = HEADER; i < n; i += 4) {
        size_t off = get32(buf + i) >> 8;
        if (off < next || off >= m->size)
            goto invalid;
        next = off + 1;
    }
    *patch = buf;
    *size = n;
    return 0;
invalid:
    free(buf);
    return -1;
}

int fds_prepare(const struct fds_media *m, const uint8_t *bios, size_t bios_size,
                const char *save, uint8_t *dst, size_t capacity)
{
    if (!valid_media(m) || !dst || capacity < FDS_BIOS + m->size ||
        !bios || bios_size != FDS_BIOS || le16(bios + 0x1ffc) < 0xe000 ||
        le16(bios + 0x1ffc) == 0xffff)
        return -1;
    uint8_t *patch;
    size_t n;
    if (read_patch(m, save, &patch, &n))
        return -1;
    memcpy(dst, bios, FDS_BIOS);
    memcpy(dst + FDS_BIOS, m->raw, m->size);
    for (size_t i = HEADER; i < n; i += 4)
        dst[FDS_BIOS + (get32(patch + i) >> 8)] = patch[i];
    free(patch);
    return 0;
}

static int commit(const char *path, const uint8_t *buf, size_t size)
{
    char *tmp = malloc(strlen(path) + sizeof(".XXXXXX"));
    if (!tmp)
        return -1;
    strcpy(tmp, path);
    strcat(tmp, ".XXXXXX");
    int fd = mkstemp(tmp);
    int rc = -1;
    if (fd >= 0) {
        while (size) {
            ssize_t n = write(fd, buf, size);
            if (n < 0 && errno == EINTR)
                continue;
            if (n <= 0)
                break;
            buf += n;
            size -= (size_t)n;
        }
        int error = size || fsync(fd);
        if (!close(fd) && !error && !rename(tmp, path))
            rc = 0;
        else
            unlink(tmp);
    }
    free(tmp);
    return rc;
}

int fds_save(const struct fds_media *m, const uint8_t *snapshot, size_t size,
             const char *save)
{
    if (!valid_media(m) || !snapshot || size != m->size || !save ||
        strlen(save) <= 4 || strcmp(save + strlen(save) - 4, ".fdp"))
        return -1;
    /* Refuse to replace an unrelated, damaged or wrong-base file. */
    uint8_t *old;
    size_t old_size;
    if (read_patch(m, save, &old, &old_size))
        return -1;
    free(old);
    uint8_t *buf = malloc(HEADER + size * 4);
    if (!buf)
        return -1;
    size_t n = HEADER;
    for (size_t i = 0; i < size; ++i) {
        if (m->raw[i] == snapshot[i])
            continue;
        put32(buf + n, ((uint32_t)i << 8) | snapshot[i]);
        n += 4;
    }
    memcpy(buf, "FDP1", 4);
    put32(buf + 4, (uint32_t)size);
    put32(buf + 8, crc32(m->raw, size));
    put32(buf + 12, crc32(buf + HEADER, n - HEADER));
    int rc = commit(save, buf, n);
    free(buf);
    return rc;
}
