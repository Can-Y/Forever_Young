/* Private PSX backend. Only the capture thread touches VDMA or PL MMIO. */
#pragma once
#include <stddef.h>
#include <stdint.h>

typedef unsigned char psx_frame[480*640*3];
extern psx_frame *psx_latest;
#define psx_capture (*psx_latest)
void psx_scale_frame(unsigned char *screen, size_t stride, const unsigned char *src);
int psx_display_start(unsigned char *screen, size_t stride);
int psx_display_stop(void);
void psx_submit_frame(const unsigned char *completed,unsigned tag);
unsigned psx_display_count(void);
void psx_display_stats(void);
