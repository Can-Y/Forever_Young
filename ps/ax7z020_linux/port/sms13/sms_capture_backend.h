#ifndef SMS_CAPTURE_BACKEND_H
#define SMS_CAPTURE_BACKEND_H
#include "sms_capture_runtime.h"
#include "sms_vdma_capture.h"
#include "sms_capture_stop.h"
/* Board integration supplies ordered, synchronous MMIO and owns frame memory.
   This backend never attempts an unsafe automatic abort/reset. */
typedef struct {
 sms_vdma_io io;
 uint32_t capture_regs,mailbox_regs,frame,window_begin,window_end;
 void *publish_ctx;
 int (*publish)(void*,uint32_t);
 /* Must unpublish the partial buffer and return 1 only when discarded. */
 int (*discard)(void*,uint32_t);
#ifdef AX7020_CPS_TV11
 unsigned psx;
 unsigned cps; /* 640x480 RGB24, two 1 MiB slots. */
#endif
 unsigned mega_drive; /* ROM1 MD uses 320x224 instead of 256x192. */
} sms_capture_backend;
int sms_capture_backend_ops(sms_capture_backend*,sms_capture_ops*);
int sms_capture_backend_stop_ops(sms_capture_backend*,sms_capture_stop_ops*);
#endif
