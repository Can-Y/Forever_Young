#ifndef RETRO_INPUT_WORD_H
#define RETRO_INPUT_WORD_H
#include <stdint.h>
#include "input_abi.h"

int retro_input_word_profile(const struct input_abi_profile *profile,
                             uint32_t button_mask,uint32_t buttons,
                             unsigned heartbeat,unsigned full,uint32_t *word);
#endif
