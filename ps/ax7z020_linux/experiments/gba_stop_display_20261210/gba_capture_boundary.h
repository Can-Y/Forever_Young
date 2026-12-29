#ifndef GBA_CAPTURE_BOUNDARY_H
#define GBA_CAPTURE_BOUNDARY_H
#include "gba_capture_linux.h"
#include <stdint.h>
/* Caller must stop scheduling capture arms and pass the exact poll state of
 * the current frame while maintaining exclusive ownership throughout. */
struct gba_capture_boundary {struct gba_linux_capture *capture;gba_capture_poll *poll;uint64_t start,timeout;int failed,done;};
int gba_capture_boundary_init(struct gba_capture_boundary *,struct gba_linux_capture *,gba_capture_poll *,uint64_t,uint64_t);
/* 0 pending, 1 frame released and capture control inactive, -1 quarantined. */
int gba_capture_boundary_step(struct gba_capture_boundary *,uint64_t);
#endif
