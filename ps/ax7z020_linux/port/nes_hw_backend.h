#ifndef NES_HW_BACKEND_H
#define NES_HW_BACKEND_H
#include "cart_gpio.h"
#include "nes_rom_commit.h"
#include <stddef.h>
/* permit must check exclusive PL ownership, bitstream identity, reserved DDR,
 * halted capture and current core-reset acknowledgement on every call. */
struct nes_hw_backend {cart_gpio *cart;volatile unsigned char *ddr;size_t size;int (*permit)(void *);void *permit_ctx;int (*start)(void *);void *start_ctx;};
int nes_hw_backend_init(struct nes_hw_backend *,cart_gpio *,volatile unsigned char *,size_t,int (*)(void *),void *,int (*)(void *),void *);
void nes_hw_backend_ops(struct nes_hw_backend *,struct nes_rom_commit_ops *);
#endif
