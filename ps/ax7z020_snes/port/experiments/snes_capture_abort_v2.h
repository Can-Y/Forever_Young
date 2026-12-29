#ifndef SNES_CAPTURE_ABORT_V2_H
#define SNES_CAPTURE_ABORT_V2_H
#include "snes_capture_poll.h"
typedef struct {unsigned phase,terminal;} snes_capture_abort_v2;
/* Requires v2 status registers, an asserted quiesce request, a discarded
 * buffer, and platform ownership held throughout. On success STOPPED remains
 * asserted until the caller safely retires quiesce; a timeout is not success. */
int snes_capture_abort_v2_start(snes_capture_abort_v2 *,const snes_capture_io *,uint32_t,uint32_t,int);
int snes_capture_abort_v2_step(snes_capture_abort_v2 *,const snes_capture_io *,uint32_t,uint32_t);
#endif
