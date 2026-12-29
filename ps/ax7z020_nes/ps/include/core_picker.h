#ifndef CORE_PICKER_H
#define CORE_PICKER_H
#include "menu.h"
struct core_picker { uint32_t previous, selected; };
#include "../../../common/core_count.h"
#define CORE_PICKER_COUNT AX7020_CORE_COUNT
#define CORE_PICKER_NEOGEO 6u
/* Return 1..CORE_PICKER_COUNT on a fresh confirm, or zero otherwise. */
int core_picker_input(struct core_picker *picker, uint32_t buttons);
void core_picker_sync(struct core_picker *picker, uint32_t buttons);
unsigned core_picker_selected(const struct core_picker *picker);
/* A count is unknown until a successful SD scan supplies it. */
void core_picker_set_rom_count(unsigned core, uint64_t count, int known);
void core_picker_set_highlight_phase(unsigned phase);
API void core_picker_set_versions(const char *linux_version, const char *fpga_version);
API void core_picker_set_ready_mask(uint32_t mask);
void core_picker_render(uint32_t *pixels, uint32_t width, uint32_t height, uint32_t stride, unsigned selected);
#endif
