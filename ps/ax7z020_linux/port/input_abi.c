#include "input_abi.h"

const struct input_abi_profile input_abi_legacy13 = {
    1u, 11u, 0x7ffu, 2u, 1
};

const struct input_abi_profile input_abi_split32 = {
    2u, 32u, UINT32_MAX, 8u, 0
};

int input_abi_valid(const struct input_abi_profile *profile)
{
    return profile && profile->id && profile->button_bits > 0u &&
           profile->button_bits <= AX7020_INPUT_MAX_BUTTONS &&
           profile->control_bits > 0u &&
           profile->control_bits <= AX7020_INPUT_MAX_CONTROL_BITS &&
           profile->button_mask;
}

int input_abi_mask_valid(const struct input_abi_profile *profile,
                         uint32_t mask)
{
    return mask && input_abi_valid(profile) &&
           (mask & ~profile->button_mask) == 0u;
}

int input_abi_default_core_profile(unsigned core,
                                   const struct input_abi_profile **profile,
                                   uint32_t *mask)
{
    static const struct {
        unsigned id;
        const struct input_abi_profile *profile;
        uint32_t mask;
    } table[] = {
        /* NES/GB PCAPs currently carry the packed ABI13 transport. The GBA
         * ABI32 candidate and future cores use the split frame. */
#ifdef AX7020_INPUT_ABI_ALL32
        {1u, &input_abi_split32, 0x1ffu}, /* NES ABI32 candidate */
        {2u, &input_abi_split32, 0x1ffu}, /* GB ABI32 candidate */
#else
        {1u, &input_abi_legacy13, 0x1ffu}, /* NES */
        {2u, &input_abi_legacy13, 0x1ffu}, /* GB */
#endif
        {3u, &input_abi_split32, 0x7ffu},  /* GBA */
        {4u, &input_abi_split32, 0x1fffu}, /* SNES: Home plus 12 game buttons */
        {5u, &input_abi_split32, 0x1ffu},  /* SMS */
#ifdef AX7020_GBC_IMAGE
        {7u, &input_abi_split32, 0x1ffu}, /* GBC */
#endif
        {6u, &input_abi_split32, 0x3ffu}   /* Neo Geo AES, no coin */
    };
    unsigned i;
    if (!profile || !mask)
        return -1;
    for (i = 0; i < sizeof(table) / sizeof(table[0]); ++i)
        if (table[i].id == core) {
            if (!input_abi_mask_valid(table[i].profile, table[i].mask))
                return -1;
            *profile = table[i].profile;
            *mask = table[i].mask;
            return 0;
        }
    return -1;
}

int input_abi_default_core_mask(unsigned core, uint32_t *mask)
{
    const struct input_abi_profile *profile;
    return input_abi_default_core_profile(core, &profile, mask);
}

static uint32_t low_mask(unsigned bits)
{
    return bits >= 32u ? UINT32_MAX : ((1u << bits) - 1u);
}

int input_abi_pack_legacy(const struct input_abi_profile *profile,
                          uint32_t mask, uint32_t buttons,
                          unsigned heartbeat, unsigned full, uint32_t *word)
{
    unsigned hb_bit, full_bit;
    if (!word || !input_abi_mask_valid(profile, mask) ||
        !profile->packed_control || profile->button_bits + 2u > 32u ||
        heartbeat > 1u || full > 1u)
        return -1;
    hb_bit = profile->button_bits;
    full_bit = hb_bit + 1u;
    *word = (buttons & mask & low_mask(hb_bit)) |
            ((uint32_t)heartbeat << hb_bit) |
            ((uint32_t)full << full_bit);
    return 0;
}

int input_abi_pack_control(const struct input_abi_profile *profile,
                           unsigned heartbeat, unsigned full, uint32_t *word)
{
    if (!word || !input_abi_valid(profile) || profile->packed_control ||
        profile->control_bits < 4u || heartbeat > 1u || full > 1u)
        return -1;
    /* control[0]=heartbeat, [1]=FULL, [2]=valid, [7:4]=ABI version. */
    *word = (uint32_t)heartbeat | ((uint32_t)full << 1u) |
            (1u << 2u) | ((uint32_t)profile->id << 4u);
    return 0;
}
