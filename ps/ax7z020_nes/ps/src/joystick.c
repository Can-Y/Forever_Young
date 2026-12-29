#include "joystick.h"
static uint32_t state;

API void joystick_reset(void) { state = 0; }
static void event(unsigned bit, uint8_t value) {
    if (value == 0 || value == 5 || value == 6) state |= 1u << bit;
    else if (value == 1) state &= ~(1u << bit);
}
static void axis(unsigned bit, int held) {
    if (held) state |= 1u << bit; else state &= ~(1u << bit);
}
API uint32_t joystick_sample(uint8_t x, uint8_t y, uint8_t a, uint8_t b, uint8_t c, uint8_t d) {
    /* Module C is physical A; module A is physical Y. */
    event(0,c); event(1,b); event(2,a); event(3,d);
    axis(6, (state & 64u) ? x < 96 : x < 64);
    axis(7, (state & 128u) ? x > 160 : x > 192);
    axis(4, (state & 16u) ? y > 160 : y > 192);
    axis(5, (state & 32u) ? y < 96 : y < 64);
    return state;
}
API uint32_t joystick_levels_to_menu(uint32_t levels) {
    return ((levels & 16u) ? MENU_UP : 0) | ((levels & 32u) ? MENU_DOWN : 0) |
           ((levels & 4u) ? MENU_PAGE_PREV : 0) | ((levels & 8u) ? MENU_PAGE_NEXT : 0) |
           ((levels & 1u) ? MENU_CONFIRM : 0) | ((levels & 2u) ? MENU_BACK : 0) |
           ((levels & 64u) ? MENU_LEFT : 0) | ((levels & 128u) ? MENU_RIGHT : 0);
}
API uint32_t joystick_menu_buttons(void) { return joystick_levels_to_menu(state); }
