#ifndef GBA_DISPLAY_DRAIN_H
#define GBA_DISPLAY_DRAIN_H
#include <stdint.h>
/* Calls for identical in-flight fence commands must poll, never resubmit.
 * 0 pending, 1 complete, negative failure. The active bitstream must be
 * known to constrain MM2S reads to the two listed frame windows. */
struct gba_display_drain_ops {void *ctx;int (*read)(void *,unsigned,uint32_t *);int (*write)(void *,unsigned,uint32_t);int (*fence)(void *,unsigned,uint32_t);int (*live)(void *);int (*held)(void *);};
struct gba_display_drain {struct gba_display_drain_ops ops;uint64_t start,timeout,verify_start;unsigned phase;int failed,verify_pending;};
int gba_display_drain_init(struct gba_display_drain *,const struct gba_display_drain_ops *,uint64_t,uint64_t);
/* 0 pending, 1 retired/held, -1 quarantined; no restore, reset or PCAP. */
int gba_display_drain_step(struct gba_display_drain *,uint64_t);
#endif
