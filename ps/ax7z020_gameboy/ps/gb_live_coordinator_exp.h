#ifndef GB_LIVE_COORDINATOR_EXP_H
#define GB_LIVE_COORDINATOR_EXP_H
#include "gb_manual_capture_exp.h"
/* Single PS owner. The swap callback returns 0 only after the new frame is
 * selected and old MM2S reads have retired; >0 means pending, <0 fault. */
typedef struct {
 gb_manual_capture_exp capture;
 uint32_t front,back,begin,end;
 unsigned phase,initial;
 void *ctx;
 int (*swap)(void *,uint32_t,uint32_t);
} gb_live_coordinator_exp;
int gb_live_coordinator_step_exp(gb_live_coordinator_exp *,const gb_capture_io *,uint32_t,uint32_t);
/* Retain a completed frame with the capture DMA halted before local return. */
int gb_live_coordinator_park_step_exp(gb_live_coordinator_exp *,const gb_capture_io *,uint32_t,uint32_t);
#endif
