#ifndef AX7020_NEOGEO_INPUT_MAP_H
#define AX7020_NEOGEO_INPUT_MAP_H
#include <stdint.h>
/* From the independent SNES-format snapshot: retain A/B, Select/Start and
 * directions. West/North map to C/D. AES ignores Mode. */
static inline uint32_t neogeo_input_map(uint32_t snapshot)
{
 return (snapshot & 0xffu) | ((snapshot & 0x1800u) >> 3);
}
#endif
