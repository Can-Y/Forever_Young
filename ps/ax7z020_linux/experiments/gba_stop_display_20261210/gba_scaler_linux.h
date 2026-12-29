#ifndef GBA_SCALER_LINUX_H
#define GBA_SCALER_LINUX_H
#include "gba_scaler_gpio.h"
#include "gba_scaler_status.h"
/* Only use after exact ACK-capable bitstream identity is verified. The caller
 * serializes access with video/capture, maps GPIO uncacheably and supplies an
 * ownership/clock guard. Old GBA GPIO2 is undriven and unsupported. */
struct gba_scaler_linux {volatile uint8_t *gpio;void *ctx;int (*guard)(void *);struct gba_scaler_status status;struct gba_scaler_gpio policy;int fault;};
int gba_scaler_linux_init(struct gba_scaler_linux *,volatile void *,size_t,void *,int (*)(void *),unsigned,uint64_t);
int gba_scaler_linux_apply(void *,int);
#endif
