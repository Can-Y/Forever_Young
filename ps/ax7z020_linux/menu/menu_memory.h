#ifndef AX7020_MENU_MEMORY_H
#define AX7020_MENU_MEMORY_H
#include "console_input.h"
void menu_memory_open(const char *directory, struct console_input *input);
void menu_memory_step(struct console_input *input, unsigned old_state, uint64_t now);
void menu_memory_flush(void);
#endif
