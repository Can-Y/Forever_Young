#ifndef SMS_CAPTURE_STOP_H
#define SMS_CAPTURE_STOP_H
#include <stdint.h>
typedef struct {
 void *ctx;
 int (*status)(void *,uint32_t *);
 int (*control)(void *,uint32_t);
 int (*reset_begin)(void *);
 /* 1 only when reset has finished and the S2MM channel is halted. */
 int (*reset_stopped)(void *);
 /* 1 only when the partial capture buffer is removed from publication. */
 int (*discard)(void *);
} sms_capture_stop_ops;
typedef struct {sms_capture_stop_ops ops;unsigned phase,ticks,limit;int failed;} sms_capture_stop;
/* Requires a fresh observed ABORT_PENDING. Never infer drain merely because
 * capture_active is zero; completion relies on the hardware release guard. */
int sms_capture_stop_init(sms_capture_stop *,const sms_capture_stop_ops *,unsigned limit);
/* 1: guarded abort completed; 0: pending; -1: failed/uncertain. */
int sms_capture_stop_step(sms_capture_stop *);
/* Convenience adapter for a nonblocking serviced mailbox wait. */
int sms_capture_stop_service(void *);
#endif
