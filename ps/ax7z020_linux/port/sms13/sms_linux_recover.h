#pragma once
#include "sms_linux_video.h"
/* Candidate 14, workers suspended, no outstanding control accesses.
 * On success the old video object stays sealed. Both VDMAs need fresh
 * configuration. Does not authorize PCAP or resume emulated state. */
typedef struct {
 sms_linux_video *video;
 uint32_t epoch;
 unsigned step,remaining,failed,done,reset_capture;
} sms_linux_recovery;
int sms_linux_recover_begin(sms_linux_recovery *,sms_linux_video *,unsigned);
int sms_linux_recover_step(sms_linux_recovery *);
