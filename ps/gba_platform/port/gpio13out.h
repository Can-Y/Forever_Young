#ifndef AX7020_GPIO13OUT_H
#define AX7020_GPIO13OUT_H
#include <stdint.h>
/* This candidate's PL exposes 12 USB GPIO lines:
 * 11 game inputs plus heartbeat bit 11. Scaler mode stays on 41210000.gpio. */
struct gpio13out {
    int fd;
};
int gpio13out_open(struct gpio13out *);
int gpio13out_write(struct gpio13out *, uint32_t word);
void gpio13out_close(struct gpio13out *);
#endif
