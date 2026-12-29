#ifndef GB_SMOKE_FRAME_POLL_H
#define GB_SMOKE_FRAME_POLL_H
#include "gb_capture_poll.h"
/* Diagnostic one-frame controller. A closed producer and real write monitor
 * are prerequisites; samples are not an independent CDC or epoch proof. */
typedef struct {unsigned stable_idle;} gb_smoke_frame_poll;
int gb_smoke_frame_step(gb_smoke_frame_poll *,const gb_capture_io *,uint32_t,uint32_t);
#endif
