#include "nrom_header.h"
#include "nes_profiles.h"

int nrom_parse_header(const unsigned char *h, unsigned int *out)
{
#ifdef CART_DDR
    const int ddr = 1;
#else
    const int ddr = 0;
#endif
    int rc = nes_check_header(h, ddr);
    if (!out) return -1;
    if (rc) return rc;

    unsigned mapper = (h[6] >> 4) | (h[7] & 0xf0);
    int nes2 = (h[7] & 0x0c) == 8;
    unsigned sub = nes2 ? h[8] >> 4 : 0;
    unsigned timing = nes2 ? h[12] & 3u : h[9] & 1u;
    out[0] = (unsigned)h[4] * 16384;
    out[1] = (unsigned)h[5] * 8192;
    out[2] = h[5] == 0;
    out[3] = h[6] & 3;
    out[4] = mapper;
    if (timing == 1) out[4] |= NROM_TIMING_PAL;
    if (timing == 3) out[4] |= NROM_TIMING_DENDY;
    if (sub == 2 && (mapper == 2 || mapper == 7 || mapper == 11))
        out[4] |= NROM_BUS_CONFLICT;
    if (mapper == 206 && sub == 1) out[4] |= NROM_MAPPER206_FIXED_PRG;
    return 0;
}
