#ifndef SMS_READ_STOP_H
#define SMS_READ_STOP_H
#include <stdint.h>
typedef struct {
 void *ctx;uint32_t mm2s_base,capture_regs;
 uint32_t (*read32)(void *,uint32_t);void (*write32)(void *,uint32_t,uint32_t);
 int (*valid)(void *);int (*core_held)(void *);
 /* Must remain 0 until endpoint accounting, reset, CDC and clock-loss
  * behavior are validated for the actual built image and board. */
 int (*hardware_proof_ready)(void *);
 int hold_completed;unsigned mm_samples,rom_samples;
} sms_read_stop;
int sms_read_stop_begin(sms_read_stop *);
int sms_read_stop_hold_completed(sms_read_stop *);
int sms_read_stop_mm2s(sms_read_stop *);
int sms_read_stop_rom(sms_read_stop *);
#endif
