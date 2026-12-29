#ifndef GBA_QUIESCE_SEQUENCE_H
#define GBA_QUIESCE_SEQUENCE_H
#include "gba_capture_boundary.h"
#include "gba_drain_coordinator.h"
/* Save is already durable; caller stops new capture arms before start, keeps
 * the real frame poll state and retains the platform lease through PCAP. */
struct gba_quiesce_sequence {struct gba_capture_boundary boundary;struct gba_drain_coordinator drain;struct gba_linux_capture *capture;void *ctx;int (*display)(void *,uint64_t);int (*other)(void *);uint64_t timeout;int phase,failed;};
int gba_quiesce_sequence_start(struct gba_quiesce_sequence *,struct gba_linux_capture *,gba_capture_poll *,void *,int (*)(void *,uint64_t),int (*)(void *),uint64_t,uint64_t);
int gba_quiesce_sequence_step(struct gba_quiesce_sequence *,uint64_t);
#endif
