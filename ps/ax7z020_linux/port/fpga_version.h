#ifndef FPGA_VERSION_H
#define FPGA_VERSION_H
#include <stddef.h>
#include <stdint.h>
/* Same AXI GPIO data register in every version-capable FPGA core. */
#define FPGA_VERSION_PHYS 0x41240000u
int fpga_timestamp_format(uint32_t stamp, char *out, size_t capacity);
#endif
