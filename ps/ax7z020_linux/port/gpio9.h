#ifndef AX7020_GPIO9_H
#define AX7020_GPIO9_H
#include <stdint.h>
/* The kernel owns AXI GPIO; callers must close the handle before PL reload. */
struct gpio9 {int fd;};
int gpio9_open(struct gpio9 *);
int gpio9_read(struct gpio9 *,uint32_t *levels);
void gpio9_close(struct gpio9 *);
#endif
