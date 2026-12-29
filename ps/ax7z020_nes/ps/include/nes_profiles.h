#ifndef NES_PROFILES_H
#define NES_PROFILES_H

/* PRG in 16 KiB units, CHR in 8 KiB units (zero means RAM).
 * Bit n of submask admits NES 2.0 submapper n. iNES uses bit 0.
 * BRAM uses mapper bit 7 for Dendy timing. */
struct nes_profile {
    unsigned char id, submask, min_prg, max_prg, min_chr, max_chr, ddr_only, wram;
};

static const struct nes_profile nes_profiles[] = {
    /* id, submask, PRG,    CHR,   DDR, WRAM */
    {  0, 0x01,  1,  2,  0,  1,  0, 1 },
    {  1, 0x01,  1, 32,  0, 32,  0, 1 },
    {  2, 0x07,  1, 32,  0, 32,  0, 1 },
    {  3, 0x05,  1,  2,  1,  4,  0, 1 },
    {  4, 0x01,  1, 32,  0, 32,  0, 1 },
    {  7, 0x07,  2, 16,  0,  0,  0, 0 }, /* AxROM */
    { 11, 0x07,  2,  8,  1, 16,  0, 0 }, /* Color Dreams */
    { 18, 0x01,  1, 32,  0, 32,  1, 1 },
    { 30, 0x01,  2, 32,  0,  0,  0, 0 }, /* UNROM 512, no flash */
    { 33, 0x01,  2, 32,  1, 32,  0, 0 },
    { 34, 0x05,  2, 32,  0,  0,  0, 0 }, /* BNROM only */
    { 48, 0x01,  2, 32,  1, 32,  0, 0 },
    { 66, 0x01,  2,  8,  1,  4,  0, 0 },
    { 70, 0x01,  2,  8,  1, 16,  0, 0 },
    { 76, 0x01,  2,  8,  1, 16,  0, 0 },
    { 78, 0x08,  2,  8,  1, 16,  0, 0 }, /* H/V wiring only */
    { 87, 0x01,  1,  2,  1,  4,  0, 0 },
    { 88, 0x01,  2,  8,  1, 16,  0, 0 },
    { 94, 0x01,  2,  8,  0,  0,  0, 0 },
    { 95, 0x01,  2,  8,  1,  4,  0, 0 },
    { 97, 0x01,  2, 16,  0,  0,  0, 0 },
    {118, 0x01,  2, 32,  1, 16,  0, 1 },
    {140, 0x01,  2,  8,  1, 16,  1, 0 },
    {152, 0x01,  2,  8,  1, 16,  1, 0 },
    {180, 0x01,  2, 16,  0,  0,  1, 0 },
    {206, 0x03,  1, 32,  0, 32,  1, 1 }
};

/* Shared by Linux menu filtering and both cartridge loaders. */
static inline int nes_check_header(const unsigned char *h, int ddr)
{
    unsigned i, mapper, sub, limit = ddr ? 32u : 16u;
    int nes2;
    const struct nes_profile *p;
    if (!h || h[0]!='N' || h[1]!='E' || h[2]!='S' || h[3]!=0x1a) return -1;
    mapper = (h[6] >> 4) | (h[7] & 0xf0);
    nes2 = (h[7] & 0x0c) == 8;
    sub = nes2 ? h[8] >> 4 : 0;
    if (h[6] & 0x0c) return -3; /* trainer or four-screen */
    if (nes2) {
        unsigned pr = h[10] & 15, pn = h[10] >> 4, cr = h[11] & 15;
        if ((h[7] & 3) || (h[8] & 15) || h[9] || pr > 7 || pn > 7 ||
            (pr && pn) || cr > 7 || (h[11] >> 4) || (h[5] && cr) ||
            (!h[5] && !cr) || (h[12] & 0xfc) || h[13] || (h[14] & 3) ||
            h[15] > 1) return -3;
    } else if ((h[7] & 15) || h[8] > 1) return -3;

    for (i = 0; i < sizeof(nes_profiles)/sizeof(nes_profiles[0]); ++i)
        if (nes_profiles[i].id == mapper) break;
    if (i == sizeof(nes_profiles)/sizeof(nes_profiles[0])) return -3;
    p = &nes_profiles[i];
    if ((!ddr && p->ddr_only) || !(p->submask & (1u << sub))) return -3;
    if (!p->wram && ((h[6] & 2) || (nes2 && h[10]))) return -3;
    /* Legacy mapper 30 does not specify how much banked CHR RAM is needed. */
    if (mapper == 30 && (!nes2 || h[11] != 7)) return -3;
    if (h[4] < p->min_prg || h[4] > p->max_prg || h[4] > limit ||
        (h[4] & (h[4]-1)) || h[5] < p->min_chr || h[5] > p->max_chr ||
        h[5] > limit || (h[5] & (h[5]-1))) return -2;
    if (mapper == 206 && sub == 1 && h[4] != 2) return -2;
    return 0;
}
#endif
