#ifndef GBA_SCALER_GPIO_H
#define GBA_SCALER_GPIO_H
#include <stdint.h>
/* GBA ABI4 scaler consumes cart-control GPIO bits 30 (video) and 29 (full).
 * The USB output bit 12 is NOT connected to these pins in this bitstream.
 * Caller must serialize this read/modify/write with capture gate operations.
 * ACK must observe actual synchronized scaler mode/reset completion, not a
 * GPIO write echo or delay. It must return 1 ready, 0 pending, negative error. */
struct gba_scaler_gpio_ops {void *ctx;int (*guard)(void *);int (*read)(void *,uint32_t *);int (*write)(void *,uint32_t);int (*ack)(void *,unsigned,unsigned);int (*now)(void *,uint64_t *);int (*wait)(void *);};
struct gba_scaler_gpio {struct gba_scaler_gpio_ops ops;uint64_t timeout;unsigned full;int fault;};
int gba_scaler_gpio_init(struct gba_scaler_gpio *,const struct gba_scaler_gpio_ops *,unsigned,uint64_t);
int gba_scaler_gpio_apply(void *,int);
#endif
