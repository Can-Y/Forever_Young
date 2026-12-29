#ifndef GB_QUIESCE_ABORT_EXP_H
#define GB_QUIESCE_ABORT_EXP_H
#include "gb_capture_abort.h"
/* Called while QUIESCE response is pending. Caller must own VDMA control,
 * exclude other writers, retain all leases, and permanently discard frame.
 * Timeout/fault means quarantine; no automatic reset or recovery. */
typedef struct {gb_capture_abort abort;unsigned phase,stable;} gb_quiesce_abort_exp;
int gb_quiesce_abort_step_exp(gb_quiesce_abort_exp *,const gb_capture_io *,uint32_t,uint32_t,int);
int gb_quiesce_abort_finish_exp(gb_quiesce_abort_exp *,const gb_capture_io *,uint32_t,int);
#endif
