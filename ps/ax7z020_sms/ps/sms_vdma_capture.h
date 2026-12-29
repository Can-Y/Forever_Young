#ifndef SMS_VDMA_CAPTURE_H
#define SMS_VDMA_CAPTURE_H
#include <stdint.h>
typedef struct { void *ctx; uint32_t (*read32)(void*,uint32_t); void (*write32)(void*,uint32_t,uint32_t); uint32_t base; } sms_vdma_io;
/* Returns 1 on success, 0 while waiting, -1 on error. Caller must own the
   buffer and handle cache coherence; error recovery is coordinated globally. */
int sms_vdma_prepare_format(const sms_vdma_io*, uint32_t addr, uint32_t begin, uint32_t end, unsigned mega_drive);
int sms_vdma_prepare(const sms_vdma_io*, uint32_t addr, uint32_t begin, uint32_t end);
int sms_vdma_frame_done(const sms_vdma_io*);
#endif
