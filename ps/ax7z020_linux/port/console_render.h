#ifndef AX7020_CONSOLE_RENDER_H
#define AX7020_CONSOLE_RENDER_H
#include "console_input.h"
#include <stdint.h>
/* 0: menu rendered; 1: game owns frame; negative: unsafe or invalid state.
 * Pixels are 0x00RRGGBB and stride is in pixels, matching the NES renderer. */
int console_render(const struct console_input *, uint32_t *, uint32_t width,
                   uint32_t height, uint32_t stride, unsigned highlight_phase);
#endif
