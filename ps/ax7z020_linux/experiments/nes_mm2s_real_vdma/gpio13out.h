#ifndef AX7020_GPIO13OUT_H
#define AX7020_GPIO13OUT_H
#include <stdint.h>
/* The actual line count is discovered from the matched DT GPIO chip. This
 * fallback carries the complete packed ABI13 word; core masks only select
 * logical bits inside it. */
struct gpio13out {int fd;unsigned width;};
int gpio13out_open(struct gpio13out *);
int gpio13out_write(struct gpio13out *,uint32_t word);
void gpio13out_close(struct gpio13out *);
#endif


