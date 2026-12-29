#ifndef SNES_CAPTURE_POLL_V2_H
#define SNES_CAPTURE_POLL_V2_H
#include "snes_capture_poll.h"
/* Only for the v2 register block. The caller owns the buffer, performs cache
 * maintenance and enforces a deadline. WRITE_IDLE is a local hardware signal;
 * it is not a proof of system-wide DDR isolation or safe PL reconfiguration. */
int snes_capture_arm_v2(snes_capture_poll *,const snes_capture_io *,uint32_t);
int snes_capture_step_v2(snes_capture_poll *,const snes_capture_io *,uint32_t,uint32_t);
#endif
