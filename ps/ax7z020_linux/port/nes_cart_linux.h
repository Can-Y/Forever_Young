#ifndef AX7020_NES_CART_LINUX_H
#define AX7020_NES_CART_LINUX_H
#include "nes_save_linux.h"

/* MMIO callbacks return zero only when the access completed. The caller must
 * map the verified NES cart GPIO exclusively and hold the global PL lease.
 * Attaching never changes GPIO direction or control state. */
typedef int (*nes_cart_read32)(void *,unsigned,unsigned *);
typedef int (*nes_cart_write32)(void *,unsigned,unsigned);
struct nes_cart_linux {
 void *ctx;int (*lease)(void *);nes_cart_read32 read32;nes_cart_write32 write32;
 unsigned control,options,limit;int uncertain;
};
enum nes_cart_gpio_mode {
 NES_CART_GPIO_CONFIGURABLE = 0,
 /* Caller MUST first verify the loaded bitstream and its design metadata
    show channel 1 fixed-output and channel 2 input. This is not detected
    from TRI readback and must not be assumed for an unknown bitstream. */
 NES_CART_GPIO_FIXED_OUTPUT_VERIFIED = 1
};
int nes_cart_linux_attach(struct nes_cart_linux *,void *,int (*)(void *),
 nes_cart_read32,nes_cart_write32,unsigned chr_ram,unsigned mirror,unsigned limit);
int nes_cart_linux_attach_mode(struct nes_cart_linux *,void *,int (*)(void *),
 nes_cart_read32,nes_cart_write32,unsigned chr_ram,unsigned mirror,unsigned limit,
 enum nes_cart_gpio_mode mode);
void nes_cart_linux_save_ops(struct nes_cart_linux *,struct nes_save_ops *);
#endif
