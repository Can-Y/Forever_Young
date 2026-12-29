#ifndef GB_MANUAL_CAPTURE_EXP_H
#define GB_MANUAL_CAPTURE_EXP_H
#include "gb_capture_poll.h"
/* Diagnostic only. Caller owns VDMA; capture and display buffers are separate;
 * discarded=1 refers only to the current completed frame. A READY result
 * proves no pixel completeness: do not publish without independent proof. */
typedef struct {unsigned phase,stable;} gb_manual_capture_exp;
int gb_manual_capture_step_exp(gb_manual_capture_exp *,const gb_capture_io *,uint32_t,uint32_t,uint32_t,uint32_t,uint32_t,int);
#endif
