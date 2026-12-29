#pragma once
#include "sms_linux_video.h"
#include "sms_full_stop.h"
#include "sms_read_stop.h"
/* Candidate 14 normal shutdown only. The caller issues HOLD while servicing
 * stop_step, then confirms its sequenced mailbox response via hold_ack.
 * A clock fault requires separate global recovery with all workers stopped. */
typedef struct {
 sms_linux_video *video;
 sms_read_stop reads;
 sms_full_stop full;
 uint32_t epoch;
} sms_linux_stop;
int sms_linux_stop_begin(sms_linux_stop *,sms_linux_video *,const sms_read_stop *,unsigned);
int sms_linux_hold_ack(sms_linux_stop *);
int sms_linux_stop_step(sms_linux_stop *);
