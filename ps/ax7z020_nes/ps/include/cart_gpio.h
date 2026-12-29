#ifndef CART_GPIO_H
#define CART_GPIO_H
#include <stdint.h>
#include "menu.h"
typedef uint32_t (*cart_read_fn)(void *ctx);
typedef void (*cart_write_fn)(void *ctx,uint32_t value);
typedef struct { void *ctx; cart_read_fn read; cart_write_fn write; uint32_t control; } cart_gpio;
void cart_gpio_init(cart_gpio *g, void *ctx, cart_read_fn read, cart_write_fn write);
int cart_gpio_pause(cart_gpio *g, unsigned timeout);
void cart_gpio_resume(cart_gpio *g);
int cart_gpio_hold_reset(cart_gpio *g, unsigned timeout);
void cart_gpio_release_reset(cart_gpio *g);
void cart_gpio_set_display(cart_gpio *g, unsigned menu, unsigned capture);
void cart_gpio_set_scaler(cart_gpio *g, unsigned enabled);
int cart_gpio_write(cart_gpio *g, uint16_t address, uint8_t value);
int cart_gpio_read(cart_gpio *g, uint16_t address, uint8_t *value);
int cart_gpio_set_page(cart_gpio *g, unsigned prg, unsigned chr);
int cart_gpio_set_options(cart_gpio *g, unsigned chr_ram, unsigned mirror, unsigned clear);
int cart_gpio_set_mapper(cart_gpio *g, unsigned mapper, unsigned prg, unsigned chr);
int cart_gpio_set_ddr_bases(cart_gpio *g, uint32_t prg_base, uint32_t chr_base);
#endif
