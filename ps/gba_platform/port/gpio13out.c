#define _GNU_SOURCE
#include "gpio13out.h"
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <sys/mman.h>
#include <sys/types.h>
#include <unistd.h>

static volatile uint32_t *mapped_base;

int gpio13out_open(struct gpio13out *g) {
    if (!g) {
        errno = EINVAL;
        return -1;
    }
    g->fd = -1;
    mapped_base = MAP_FAILED;
    g->fd = open("/dev/mem", O_RDWR | O_SYNC | O_CLOEXEC);
    if (g->fd < 0)
        return -1;
    mapped_base = mmap(NULL, 0x1000u, PROT_READ | PROT_WRITE, MAP_SHARED,
                       g->fd, (off_t)0x41220000u);
    if (mapped_base == MAP_FAILED) {
        int err = errno;
        close(g->fd);
        g->fd = -1;
        errno = err;
        return -1;
    }
    return 0;
}

int gpio13out_write(struct gpio13out *g, uint32_t word) {
    if (!g || g->fd < 0 || mapped_base == MAP_FAILED || word > 0x0fffu) {
        errno = EINVAL;
        return -1;
    }
    *mapped_base = word;
    __sync_synchronize();
    return 0;
}

void gpio13out_close(struct gpio13out *g) {
    if (!g)
        return;
    if (g->fd >= 0 && mapped_base != MAP_FAILED) {
        (void)gpio13out_write(g, 0);
        (void)munmap((void *)mapped_base, 0x1000u);
        mapped_base = MAP_FAILED;
    }
    if (g->fd >= 0)
        close(g->fd);
    g->fd = -1;
}
