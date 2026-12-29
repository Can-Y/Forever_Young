#ifndef AX7020_INPUT_ABI_H
#define AX7020_INPUT_ABI_H

#include <stdint.h>

/* One logical button map is shared by all cores.  The transport profile only
 * describes how that map is carried to PL; it never changes a core's button
 * bit positions.  New cores therefore add a mask, not another USB driver. */
#define AX7020_INPUT_MAX_BUTTONS 32u
#define AX7020_INPUT_MAX_CONTROL_BITS 8u

struct input_abi_profile {
    unsigned id;
    unsigned button_bits;       /* width of the button field */
    uint32_t button_mask;       /* valid button bits in that field */
    unsigned control_bits;
    int packed_control;         /* heartbeat/FULL follow buttons in one word */
};

/* Existing board profile: buttons [10:0], heartbeat bit 11, FULL bit 12. */
extern const struct input_abi_profile input_abi_legacy13;
/* New profile: 32-bit buttons word plus an independent control word. */
extern const struct input_abi_profile input_abi_split32;

int input_abi_valid(const struct input_abi_profile *profile);
int input_abi_mask_valid(const struct input_abi_profile *profile,
                         uint32_t mask);
int input_abi_default_core_profile(unsigned core,
                                   const struct input_abi_profile **profile,
                                   uint32_t *mask);
int input_abi_default_core_mask(unsigned core, uint32_t *mask);
int input_abi_pack_legacy(const struct input_abi_profile *profile,
                          uint32_t mask, uint32_t buttons,
                          unsigned heartbeat, unsigned full, uint32_t *word);
int input_abi_pack_control(const struct input_abi_profile *profile,
                           unsigned heartbeat, unsigned full, uint32_t *word);

#endif
