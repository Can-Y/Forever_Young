#ifndef GBA_SAVE_DETECT_H
#define GBA_SAVE_DETECT_H
#include <stddef.h>
#include <stdint.h>
enum {GBA_DETECT_UNKNOWN=0,GBA_DETECT_SRAM=1,GBA_DETECT_EEPROM=2,
      GBA_DETECT_FLASH64=3,GBA_DETECT_FLASH128=4,GBA_DETECT_CONFLICT=-1};
struct gba_save_detect {uint8_t ring[16];unsigned next,seen,flags;};
void gba_save_detect_init(struct gba_save_detect *);
void gba_save_detect_feed(struct gba_save_detect *,const void *,size_t);
/* EEPROM signature alone does not encode 512 vs 8192 bytes. Unknown and
 * conflict must be resolved by validated metadata rather than guessed. */
int gba_save_detect_result(const struct gba_save_detect *);
/* Use a checksummed game code only when the full scan found no save tag. */
int gba_save_resolve(const struct gba_save_detect *, const uint8_t header[192]);
#endif
