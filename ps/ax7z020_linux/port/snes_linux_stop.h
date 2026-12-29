#ifndef SNES_LINUX_STOP_H
#define SNES_LINUX_STOP_H
#include "snes_stop_platform_v2.h"
#include "snes_display_drain.h"
/* Device mappings, ordered as 43c50000,43c30000,43010000,43000000,43c40000.
 * Caller holds the lease and both video buffers, and stops publishing frames
 * before beginning. No outstanding PS mailbox submission is allowed. */
struct snes_linux_io {
 void *ctx;
 int (*owner)(void *,uint32_t *);
 volatile uint32_t *quiesce,*capture,*s2mm,*mm2s,*mailbox;
};
struct snes_linux_stop {
 struct snes_linux_io io;
 snes_stop_platform_v2 platform;
 snes_display_drain display;
 struct dfx_cmd_device dev;
 snes_mm2s_mailbox mb;
 uint64_t deadline;
 uint32_t epoch;
 int failed,discarded,done;
};
int snes_linux_stop_begin(struct snes_linux_stop *,const struct snes_linux_io *,unsigned timeout_ms);
int snes_linux_stop_poll(struct snes_linux_stop *);
int snes_linux_release_aborted(const struct snes_linux_io *);
#endif
