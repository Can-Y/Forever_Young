#ifndef NROM_HEADER_H
#define NROM_HEADER_H
/* out[4] contains the mapper number and internal runtime timing flags. */
#define NROM_TIMING_PAL 0x200u
#define NROM_TIMING_DENDY 0x400u
#define NROM_BUS_CONFLICT 0x100u
#define NROM_MAPPER2_BUS_CONFLICT NROM_BUS_CONFLICT
#define NROM_MAPPER206_FIXED_PRG 0x800u
#ifdef NROM_TEST_EXPORT
__declspec(dllexport)
#endif
int nrom_parse_header(const unsigned char *h, unsigned int *out);
#endif
