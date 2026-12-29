#ifndef SMS_CAPTURE_RUNTIME_H
#define SMS_CAPTURE_RUNTIME_H
#include <stdint.h>

/* Experimental polling coordinator. status/control return 0 on success,
 * negative on error. Other callbacks are nonblocking and return 1 when
 * complete, 0 while pending, negative on error. The hardware guard must
 * independently gate release on actual VDMA state and AXI write drain. */
typedef struct {
 void *ctx;
 int (*status)(void *, uint32_t *);
 int (*control)(void *, uint32_t);
 int (*prepare)(void *);
 int (*frame_done)(void *);
 int (*abort_safe)(void *);
 int (*publish)(void *);
} sms_capture_ops;
typedef struct { sms_capture_ops ops; unsigned phase, ticks, limit; int error; } sms_capture_runtime;
enum { SMS_CAP_ARM_SEEN=1, SMS_CAP_FRAME_PENDING=2, SMS_CAP_ABORT_PENDING=4,
       SMS_CAP_ACTIVE=8, SMS_CAP_FAULT=16 };
int sms_capture_init(sms_capture_runtime *,const sms_capture_ops *,unsigned timeout_ticks);
/* 0 = progressing, 1 = frame published, -1 = fault/timeout (latched). */
int sms_capture_step(sms_capture_runtime *);
#endif
