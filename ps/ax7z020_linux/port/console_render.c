#include "../../common/core_count.h"
#include "console_render.h"
#include "menu.h"
#include "menu_covers.h"
#include <stdint.h>

int console_render(const struct console_input *input, uint32_t *pixels,
                   uint32_t width, uint32_t height, uint32_t stride, unsigned phase) {
    const struct console_frontend *f;
    uint32_t mask = 0;
    unsigned core;
    if (!input || !(f=input->frontend) || !f->ops || !f->ops->ready || !pixels ||
        !width || !height || stride < width || stride > UINT32_MAX / height) return -1;
    if (f->state == CONSOLE_GAME) return 1;
    if (f->state == CONSOLE_CORE_MENU) {
        for (core=1; core<=AX7020_CORE_COUNT; ++core)
            if (f->ops->ready(f->ctx, core)==1) mask |= 1u << (core-1u);
        core_picker_set_ready_mask(mask);
        core_picker_set_highlight_phase(phase);
        core_picker_render(pixels,width,height,stride,core_picker_selected(&input->picker));
        return 0;
    }
    if (f->state == CONSOLE_GAME_LIST) {
        menu_render(pixels,width,height,stride);
        menu_draw_covers(pixels,width,height,stride);
        return 0;
    }
    return -2; /* Hardware is uncertain: do not overwrite a potentially live frame. */
}
