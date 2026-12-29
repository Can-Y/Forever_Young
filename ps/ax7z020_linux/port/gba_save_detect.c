#include "gba_save_detect.h"
#include <string.h>
enum {SRAM=1,EEPROM=2,FLASH64=4,FLASH128=8};
void gba_save_detect_init(struct gba_save_detect *s){if(s)memset(s,0,sizeof(*s));}
static int ends(const struct gba_save_detect *s,const char *tag,unsigned n){unsigned i;
 if(s->seen<n)return 0;
 for(i=0;i<n;i++)if(s->ring[(s->next+16u-n+i)&15u]!=(uint8_t)tag[i])return 0;
 return 1;
}
/* The longest tag is ten bytes. Only the final 16 bytes before a
 * candidate 'V' can affect the matcher, including across read boundaries. */
static void remember(struct gba_save_detect *s,const uint8_t *p,size_t n){
 if(n>=16){
  memcpy(s->ring,p+n-16,16);
  s->seen=16;
  s->next=0;
  return;
 }
 for(size_t i=0;i<n;i++){
  s->ring[s->next]=p[i];
  s->next=(s->next+1u)&15u;
  if(s->seen<16)s->seen++;
 }
}
void gba_save_detect_feed(struct gba_save_detect *s,const void *data,size_t n){
 const uint8_t *p=data;
 if(!s||(!p&&n))return;
 while(n){
  const uint8_t *v=memchr(p,'V',n);
  if(!v){remember(s,p,n);return;}
  size_t k=(size_t)(v-p)+1;
  remember(s,p,k);
  p+=k;
  n-=k;
  if(ends(s,"SRAM_V",6)||ends(s,"SRAM_F_V",8))s->flags|=SRAM;
  if(ends(s,"EEPROM_V",8))s->flags|=EEPROM;
  if(ends(s,"FLASH_V",7)||ends(s,"FLASH512_V",10))s->flags|=FLASH64;
  if(ends(s,"FLASH1M_V",9))s->flags|=FLASH128;
 }
}
int gba_save_detect_result(const struct gba_save_detect *s){if(!s)return GBA_DETECT_CONFLICT;
 switch(s->flags){case 0:return GBA_DETECT_UNKNOWN;case SRAM:return GBA_DETECT_SRAM;
 case EEPROM:return GBA_DETECT_EEPROM;case FLASH64:return GBA_DETECT_FLASH64;
 case FLASH128:return GBA_DETECT_FLASH128;default:return GBA_DETECT_CONFLICT;}
}

/* Save hardware by exact game code, cross-checked with
 * https://github.com/mgba-emu/mgba/blob/master/src/gba/overrides.c
 * Keep GPIO/RTC and other peripheral-dependent titles out of the fallback.
 * The existing 8 KiB EEPROM backing covers both serial address modes. */
int gba_save_resolve(const struct gba_save_detect *scan, const uint8_t header[192])
{
    static const struct { char code[5]; int type; } profiles[] = {
        {"AREE", GBA_DETECT_SRAM}, {"AZCE", GBA_DETECT_SRAM},
        {"AC8E", GBA_DETECT_EEPROM}, {"AC8J", GBA_DETECT_EEPROM},
        {"AC8P", GBA_DETECT_EEPROM}, {"BDKJ", GBA_DETECT_EEPROM},
        {"ALGP", GBA_DETECT_EEPROM}, {"ALFJ", GBA_DETECT_EEPROM},
        {"ALFE", GBA_DETECT_EEPROM}, {"ALFP", GBA_DETECT_EEPROM},
        {"BDBE", GBA_DETECT_EEPROM}, {"BDBP", GBA_DETECT_EEPROM},
        {"BSME", GBA_DETECT_EEPROM}, {"AR8E", GBA_DETECT_EEPROM},
        {"AROP", GBA_DETECT_EEPROM}, {"AA2J", GBA_DETECT_EEPROM},
        {"AA2E", GBA_DETECT_EEPROM}, {"A3AJ", GBA_DETECT_EEPROM},
        {"A3AE", GBA_DETECT_EEPROM}, {"A3AP", GBA_DETECT_EEPROM},
        {"ALUE", GBA_DETECT_EEPROM}, {"ALUP", GBA_DETECT_EEPROM},
        {"BUHJ", GBA_DETECT_EEPROM},
        {"AWRE", GBA_DETECT_FLASH64}, {"AWRP", GBA_DETECT_FLASH64},
        {"AW2E", GBA_DETECT_FLASH64}, {"AW2P", GBA_DETECT_FLASH64},
        {"AFXE", GBA_DETECT_FLASH64}, {"AGFE", GBA_DETECT_FLASH64},
        {"BFTJ", GBA_DETECT_FLASH128}, {"BGWJ", GBA_DETECT_FLASH128},
        {"B24E", GBA_DETECT_FLASH128}, {"B24P", GBA_DETECT_FLASH128},
        {"AX4J", GBA_DETECT_FLASH128}, {"AX4E", GBA_DETECT_FLASH128},
        {"AX4P", GBA_DETECT_FLASH128},
        {"BPRJ", GBA_DETECT_FLASH128}, {"BPRE", GBA_DETECT_FLASH128},
        {"BPRP", GBA_DETECT_FLASH128}, {"BPRI", GBA_DETECT_FLASH128},
        {"BPRS", GBA_DETECT_FLASH128}, {"BPRD", GBA_DETECT_FLASH128},
        {"BPRF", GBA_DETECT_FLASH128}, {"BPGJ", GBA_DETECT_FLASH128},
        {"BPGE", GBA_DETECT_FLASH128}, {"BPGP", GBA_DETECT_FLASH128},
        {"BPGI", GBA_DETECT_FLASH128}, {"BPGS", GBA_DETECT_FLASH128},
        {"BPGD", GBA_DETECT_FLASH128}, {"BPGF", GBA_DETECT_FLASH128}
    };
    int result = gba_save_detect_result(scan);
    if (result != GBA_DETECT_UNKNOWN || !header || header[0xb2] != 0x96)
        return result;
    unsigned sum = 0x19;
    for (unsigned i = 0xa0; i <= 0xbd; ++i) sum += header[i];
    if (sum & 255u) return GBA_DETECT_UNKNOWN;
    for (size_t i = 0; i < sizeof profiles / sizeof profiles[0]; ++i)
        if (!memcmp(header + 0xac, profiles[i].code, 4)) return profiles[i].type;
    return GBA_DETECT_UNKNOWN;
}
