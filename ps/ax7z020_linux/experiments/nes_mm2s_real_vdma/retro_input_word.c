#include "retro_input_word.h"
int retro_input_word_profile(const struct input_abi_profile *profile,
                             uint32_t button_mask,uint32_t buttons,
                             unsigned heartbeat,unsigned full,uint32_t *word)
{
 return input_abi_pack_legacy(profile,button_mask,buttons,heartbeat,full,word);
}
