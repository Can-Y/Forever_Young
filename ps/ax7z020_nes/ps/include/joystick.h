#ifndef AX7Z020_NES_JOYSTICK_H
#define AX7Z020_NES_JOYSTICK_H
#include "menu.h"
API void joystick_reset(void);
/* x/y: registers 0x10/0x11; a/b/c/d: 0x22/0x23/0x21/0x24. */
API uint32_t joystick_sample(uint8_t x, uint8_t y, uint8_t a, uint8_t b, uint8_t c, uint8_t d);
API uint32_t joystick_menu_buttons(void);
API uint32_t joystick_levels_to_menu(uint32_t nes_buttons);
#endif
