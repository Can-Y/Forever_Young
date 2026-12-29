#ifndef AX7020_FDS_DDR_H
#define AX7020_FDS_DDR_H

#include "fds.h"

enum { FDS_DDR_BASE = 0x0a000000, FDS_DDR_BYTES = FDS_BIOS + FDS_SIDE * 4,
       FDS_DDR_TIMEOUT = -2 };

/* Single owner. Supply an exclusive, uncached, aligned PS data window and
 * the mapped dual AXI GPIO (channel 1 output, channel 2 input). Zero-initialize
 * media, control and timed_out. Keep both mappings and the original image alive until
 * clean unmount. A timed-out link must retain its lease until hardware drain. */
struct fds_ddr {
    volatile uint32_t *gpio, *window;
    uint32_t physical;
    size_t bytes;
    unsigned poll_limit;
    void (*progress)(void *); /* optional event loop yield, must not reenter */
    void *context;
    struct fds_media media;
    uint32_t control;  /* shadow, AXI GPIO output readback is not required */
    int timed_out;
};

int fds_ddr_load(struct fds_ddr *, const struct fds_media *, const uint8_t *bios,
                 size_t bios_size, const char *save);
int fds_ddr_flush(struct fds_ddr *, const char *save);
int fds_ddr_stop(struct fds_ddr *);
int fds_ddr_buttons(struct fds_ddr *, uint8_t buttons, int next_side);
#endif
