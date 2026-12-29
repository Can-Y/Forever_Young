#ifndef NEO_AES_SESSION_H
#define NEO_AES_SESSION_H
#include "neo_machine_video.h"
#include "neo_video_dt.h"
/* One cold boot per instance. The caller supplies ordered device I/O and
 * retains exclusive use of the bitstream, ROM, video and input registers.
 * No calls here open devices, reconfigure PL or request a hardware reset. */
struct neo_aes_session {
 struct neo_machine_video machine;
 uint32_t expected_stamp,frames,drops;
 uint64_t previous_ms,heartbeat_ms;
 unsigned initialized,failed,heartbeat;
};
/* Must run before any writes. Expected stamp comes from the selected bitstream. */
int neo_aes_prepare(struct neo_aes_session *,const struct neo_video_dt_io *);
/* Pass an independent published SNES snapshot, zero when disconnected.
 * Service frequently enough to drain the 1024-sample FIFO. Output is stereo
 * signed 16-bit, left in bits 15:0. Returns 0 waiting, 1 scanout started,
 * -1 quarantined. Failure is never permission to reset or reuse memory. */
int neo_aes_poll(struct neo_aes_session *,uint64_t,uint32_t,uint32_t *,size_t,size_t *);
#endif
