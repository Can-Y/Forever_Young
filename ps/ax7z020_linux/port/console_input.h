#ifndef AX7020_CONSOLE_INPUT_H
#define AX7020_CONSOLE_INPUT_H
#include "console_frontend.h"
#include "core_picker.h"
#include <stdint.h>
/* Inputs are normalized MENU_* levels and a separate physical OK level.
 * Hardware access, frame presentation and game execution remain backend work. */
struct console_input {
    struct console_frontend *frontend;
    struct core_picker picker;
    unsigned ok_previous;
};
int console_input_init(struct console_input *, struct console_frontend *, uint32_t buttons, unsigned ok);
int console_input_step(struct console_input *, uint32_t buttons, unsigned ok);
/* Existing PL joystick GPIO ABI: bits 0..7 are FC levels, bit 8 is OK. */
int console_input_step_levels(struct console_input *, uint32_t levels);
#endif
