#include "fds_ddr.h"
#include <stdlib.h>

enum { LOAD = 1, CAPTURE, COMMIT, CANCEL, STOP };
enum { BUSY = 1, RUN = 2, DIRTY = 4, PAUSED = 8, ERROR_BIT = 16, CAPTURED = 32 };
#define TOGGLE UINT32_C(0x80000000)

static void barrier(void)
{
#if defined(__arm__) || defined(__aarch64__)
    __asm__ volatile("dsb sy" ::: "memory");
#else
    __sync_synchronize();
#endif
}

static int idle(struct fds_ddr *d, uint32_t *status)
{
    if (!d || !d->gpio || !d->window || !d->poll_limit || d->timed_out ||
        d->physical != FDS_DDR_BASE || d->bytes < FDS_DDR_BYTES ||
        (((uintptr_t)d->window | (uintptr_t)d->gpio) & 3))
        return -1;
    barrier();
    *status = d->gpio[2];
    if ((*status & 0x7fff0001u) != 0x46440000u ||
        ((*status ^ d->control) & TOGGLE))
        return -1;
    return 0;
}

static int issue(struct fds_ddr *d, unsigned op, unsigned sides, uint32_t *status)
{
    if (idle(d, status))
        return -1;
    uint32_t ctl = ((*status ^ TOGGLE) & TOGGLE) | (sides << 4) | op;
    if (op != LOAD && op != STOP)
        ctl |= d->control & 0x1ff00u;
    barrier();
    d->control = ctl;
    d->gpio[0] = ctl;
    barrier();
    for (unsigned n = 0; n < d->poll_limit; ++n) {
        if (d->progress)
            d->progress(d->context);
        uint32_t s = d->gpio[2];
        if (((s ^ ctl) & TOGGLE) || (s & BUSY) || (s & 0x7fff0000u) != 0x46440000u)
            continue;
        barrier();
        *status = s;
        return s & ERROR_BIT ? -1 : 0;
    }
    d->timed_out = 1;
    return FDS_DDR_TIMEOUT;
}

int fds_ddr_load(struct fds_ddr *d, const struct fds_media *m, const uint8_t *bios,
                 size_t bios_size, const char *save)
{
    uint32_t s;
    if (idle(d,&s) || (s & (RUN|DIRTY)) || !m || d->media.raw)
        return -1;
    /* Ordinary RAM for parsing/file I/O. Device memory gets aligned words only. */
    uint32_t *buf = malloc(FDS_DDR_BYTES);
    if (!buf)
        return -1;
    int rc = fds_prepare(m,bios,bios_size,save,(uint8_t *)buf,FDS_DDR_BYTES);
    if (!rc)
        for (size_t i=0; i<(FDS_BIOS+m->size)/4; ++i)
            d->window[i] = buf[i];
    free(buf);
    if (rc)
        return rc;
    rc = issue(d,LOAD,m->sides,&s);
    if (rc || !(s & RUN))
        return rc ? rc : -1;
    d->media = *m;
    return 0;
}

int fds_ddr_flush(struct fds_ddr *d, const char *save)
{
    uint32_t s;
    if (idle(d,&s) || !(s & RUN) || !d->media.raw)
        return -1;
    if (!(s & DIRTY))
        return 0;
    if (!save)
        return -1;
    uint32_t *buf = malloc(d->media.size);
    if (!buf)
        return -1;
    int rc = issue(d,CAPTURE,0,&s);
    if (!rc && (s & (PAUSED|DIRTY|CAPTURED)) == (PAUSED|DIRTY|CAPTURED)) {
        for (size_t i=0; i<d->media.size/4; ++i)
            buf[i] = d->window[FDS_BIOS/4+i];
        barrier();
        rc = fds_save(&d->media,(uint8_t *)buf,d->media.size,save);
    } else if (!rc) {
        rc = -1;
    }
    free(buf);
    if (rc) {
        // A failed DDR response retains pause. Failed file I/O also leaves dirty set.
        if (!d->timed_out && (s & PAUSED) && issue(d,CANCEL,0,&s)==FDS_DDR_TIMEOUT)
            return FDS_DDR_TIMEOUT;
        return rc;
    }
    rc = issue(d,COMMIT,0,&s);
    return rc ? rc : (s & (PAUSED|CAPTURED)) ? -1 : 0;
}

int fds_ddr_stop(struct fds_ddr *d)
{
    uint32_t s;
    if (idle(d,&s) || !(s & RUN) || (s & DIRTY) || !d->media.raw)
        return -1;
    int rc = issue(d,STOP,0,&s);
    if (rc || (s & (RUN|DIRTY)))
        return rc ? rc : -1;
    d->media = (struct fds_media){0};
    return 0;
}

int fds_ddr_buttons(struct fds_ddr *d, uint8_t buttons, int next_side)
{
    uint32_t s;
    if (idle(d,&s) || !(s & RUN) || !d->media.raw)
        return -1;
    d->control = (s & TOGGLE) | ((uint32_t)buttons << 8) | (next_side ? 0x10000u : 0);
    d->gpio[0] = d->control;
    barrier();
    return 0;
}
