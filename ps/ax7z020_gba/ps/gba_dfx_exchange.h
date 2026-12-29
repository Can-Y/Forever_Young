#ifndef GBA_DFX_EXCHANGE_H
#define GBA_DFX_EXCHANGE_H
#include <stdint.h>
#include "dfx_cmd_driver.h"
struct gba_dfx_exchange {
 struct dfx_cmd_device *device;
 uint32_t (*now)(void *);void *clock_context;
 uint32_t timeout_ticks;unsigned max_polls;
};
/* Compatible with gba_save_service exchange callback. The device and
 * transport are single-owner and must remain live until the mailbox has
 * completed or platform recovery. 0 = completed success, 1 = definite
 * rejection, 2 = unknown/in flight. Timeout never cancels or retries.
 * now is monotonic modulo 2^32; timeout_ticks must be < 2^31. */
int gba_dfx_exchange_command(void *,unsigned,unsigned,unsigned *);
int gba_dfx_exchange_command_addr(void *,uint8_t,uint32_t,uint32_t,uint32_t *);
#endif
