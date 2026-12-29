#ifndef AX7020_FDS_H
#define AX7020_FDS_H

#include <stddef.h>
#include <stdint.h>

enum { FDS_SIDE = 65500, FDS_BIOS = 8192, FDS_MAX_SIDES = 4 };

struct fds_side {
    uint8_t disk, face, boot_id, declared;
    size_t files, used;  /* includes complete hidden files */
};

struct fds_media {
    const uint8_t *raw;  /* borrows the immutable input buffer, without header */
    size_t size;
    unsigned sides;
    struct fds_side side[FDS_MAX_SIDES];
};

/* Zero on success. No state is published on validation failure. */
int fds_parse(struct fds_media *out, const uint8_t *image, size_t size);

/* Build an upload stream in caller-owned PS memory. Image and BIOS must not
 * overlap dst. NULL save disables restore. An absent save means clean media. */
int fds_prepare(const struct fds_media *media, const uint8_t *bios, size_t bios_size,
                const char *save, uint8_t *dst, size_t capacity);

/* snapshot excludes the BIOS and container header. Use a dedicated .fdp path.
 * Only acknowledge saved to the PL on success. Never update the original. */
int fds_save(const struct fds_media *media, const uint8_t *snapshot, size_t size,
             const char *save);

#endif
