#ifndef NEO_MACHINE_ASSETS_H
#define NEO_MACHINE_ASSETS_H
#include <stddef.h>
#include <stdint.h>
/* Input is the verified 64 KiB LO slice and already transformed 128 KiB FIX.
 * A failed callback requires resetting the loader before another attempt. */
typedef int (*neo_asset_sink)(void *context,uint32_t index,uint16_t value);
static inline int neo_machine_assets(const uint8_t *lo,size_t nlo,
 const uint8_t *fix,size_t nfix,neo_asset_sink sink,void *context)
{
 if (!lo || !fix || !sink || nlo!=65536 || nfix!=131072) return -1;
 for (uint32_t i=0;i<98304;i++) {
  const uint8_t *p=i<32768 ? lo+2*i : fix+2*(i-32768);
  if (sink(context,i,(uint16_t)(p[0] | ((uint16_t)p[1]<<8)))) return -2;
 }
 return 0;
}
#endif
