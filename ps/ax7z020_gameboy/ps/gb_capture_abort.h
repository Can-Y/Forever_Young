#ifndef GB_CAPTURE_ABORT_H
#define GB_CAPTURE_ABORT_H
#include "gb_capture_poll.h"
typedef struct {unsigned phase;} gb_capture_abort;
/* Zero-initialize only at cold startup or proven platform recovery. Caller
 * must block the source, stop S2MM, own/discard the unpublished buffer, and
 * supply an authoritative, continuously held write-retirement proof before
 * invoking start. HALTED is independently checked; it alone does not prove
 * AXI B responses retired. A timeout never implies completion. */
int gb_capture_abort_start(gb_capture_abort *,const gb_capture_io *,uint32_t regs,uint32_t vdma,int discarded,int writes_drained);
int gb_capture_abort_step(gb_capture_abort *,const gb_capture_io *,uint32_t regs,uint32_t vdma);
#endif
