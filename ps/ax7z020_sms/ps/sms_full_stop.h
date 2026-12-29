#ifndef SMS_FULL_STOP_H
#define SMS_FULL_STOP_H
typedef struct {
 void *ctx;
 int (*valid)(void *);
 int (*s2mm_begin)(void *);int (*s2mm_step)(void *);
 int (*mm2s_begin)(void *);int (*mm2s_drained)(void *);
 int (*rom_drained)(void *);
} sms_full_stop_ops;
typedef struct {sms_full_stop_ops ops;unsigned ticks,limit;int started,failed;} sms_full_stop;
/* Callbacks return 1 only for real independently observed drain, 0 while
 * pending and negative on error. No ready/idle flag by itself is a proof. */
int sms_full_stop_begin(sms_full_stop *,const sms_full_stop_ops *,unsigned limit);
int sms_full_stop_step(sms_full_stop *);
#endif
