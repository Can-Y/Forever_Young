#include "snes_profile.h"
#include <string.h>
static uint16_t u16(const uint8_t *p) { return (uint16_t)(p[0] | ((uint16_t)p[1] << 8)); }
/* A smaller second chip repeats to fill the top half of the decoded span. */
static size_t split_base(size_t n)
{
    if (n == 0x140000u || n == 0x180000u) return 0x100000u;
    if (n == 0x280000u || n == 0x300000u) return 0x200000u;
    return 0;
}
static uint16_t image_checksum(const uint8_t *p, size_t n)
{
    size_t base = split_base(n), i;
    uint32_t lower = 0, upper = 0;
    for (i = 0; i < base; i++) lower += p[i];
    for (; i < n; i++) upper += p[i];
    return (uint16_t)(lower + upper * (base ? base / (n - base) : 1u));
}
static int plausible_header(const uint8_t *p, size_t n, size_t at)
{
    uint16_t sum, inverse, reset;
    if (at > n || n-at < 64) return 0;
    sum=u16(p+at+0x1e);inverse=u16(p+at+0x1c);reset=u16(p+at+0x3c);
    if ((uint16_t)(sum ^ inverse)!=0xffffu || reset<0x8000) return 0;
    if (sum && inverse) return 1;
    /* Distinguish a real boundary checksum from an unpatched placeholder. */
    return image_checksum(p,n)==sum;
}
static int supported_size(uint32_t mapper, size_t n)
{
    int power = n && !(n & (n-1));
    if (mapper == SNES_PROFILE_PLAIN_HIROM)
        return n >= 0x10000u && n <= 0x400000u && (power || split_base(n));
    if (mapper == SNES_PROFILE_PLAIN_LOROM || mapper == SNES_PROFILE_CX4_LOROM)
        return n >= 0x8000u && n <= 0x800000u &&
            (power || (mapper == SNES_PROFILE_PLAIN_LOROM && split_base(n) == 0x100000u));
    return 0;
}
int snes_profile_supported(const snes_profile *p)
{
    return p && p->metadata_verified == 1 && supported_size(p->mapper,p->image_bytes) &&
        p->region == SNES_REGION_NTSC && p->rom_window_bytes == 0x800000u &&
        p->wram_window_bytes == 0x20000u &&
        (p->copier_header_bytes == 0 || p->copier_header_bytes == 512);
}
int snes_profile_parse_image(const uint8_t *file, size_t length, snes_profile *out)
{
    size_t skip=0,n; const uint8_t *p,*h; uint8_t exponent,opcode;
    snes_profile v={0};
    if (!file || !out) return 0;
    memset(out,0,sizeof(*out));
    if (length % 0x8000u == 512u) skip=512;
    else if (length % 0x8000u != 0) return 0;
    if (length<skip) return 0;
    n=length-skip;
    if (n<0x8000u || n>0x800000u) return 0;
    p=file+skip;
    int lo=plausible_header(p,n,0x7fc0), hi=plausible_header(p,n,0xffc0);
    if (lo==hi || plausible_header(p,n,0x40ffc0)) return 0;
    h=p+(hi ? 0xffc0 : 0x7fc0);
    if(h[0x18]!=0 || h[0x19]>1) return 0;
    if (hi) {
        if ((h[0x15]!=0x21 && h[0x15]!=0x31) || h[0x16]!=0) return 0;
        v.mapper=SNES_PROFILE_PLAIN_HIROM;
    } else if(h[0x15]==0x20 && h[0x16]==0xf3) v.mapper=SNES_PROFILE_CX4_LOROM;
    else if((h[0x15]==0x20 || h[0x15]==0x30) && h[0x16]==0) v.mapper=SNES_PROFILE_PLAIN_LOROM;
    else return 0;
    if (!supported_size(v.mapper,n)) return 0;
    size_t base=split_base(n);
    exponent=h[0x17];
    if (exponent>13 || ((size_t)1024u<<exponent)!=(base ? 2*base : n)) return 0;
    if (base && image_checksum(p,n)!=u16(h+0x1e)) return 0;
    /* Bank 00 keeps A15 in HiROM. LoROM packs only the upper 32 KiB. */
    opcode=p[u16(h+0x3c) & (hi ? 0xffffu : 0x7fffu)];
    if(opcode==0x00 || opcode==0xff) return 0;
    v.region=SNES_REGION_NTSC;
    v.rom_window_bytes=0x800000u;v.wram_window_bytes=0x20000u;
    v.image_bytes=(uint32_t)n;v.copier_header_bytes=(uint32_t)skip;v.metadata_verified=1;
    if(!snes_profile_supported(&v)) return 0;
    *out=v;
    return 1;
}
int snes_profile_fill_rom_window(const uint8_t *file,size_t length,const snes_profile *p,uint8_t *dst,size_t dst_len)
{
    size_t pos; snes_profile parsed;
    if(!file || !dst || !snes_profile_supported(p) || dst_len!=p->rom_window_bytes ||
       length!=(size_t)p->copier_header_bytes+p->image_bytes ||
       !snes_profile_parse_image(file,length,&parsed) || parsed.mapper!=p->mapper ||
       parsed.region!=p->region || parsed.image_bytes!=p->image_bytes ||
       parsed.copier_header_bytes!=p->copier_header_bytes) return 0;
    const uint8_t *src = file + p->copier_header_bytes;
    size_t span = p->image_bytes;
    memcpy(dst,src,span);
    size_t base = split_base(span);
    if (base) {
        size_t tail = span - base;
        for (; span < 2*base; span += tail)
            memcpy(dst+span,src+base,tail);
    }
    for (pos=span; pos<dst_len; pos+=span) memcpy(dst+pos,dst,span);
    return 1;
}
