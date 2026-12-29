#ifndef GBA_DISPLAY_LINUX_H
#define GBA_DISPLAY_LINUX_H
#include "gba_display_drain.h"
#include "gb_mm2s_mailbox.h"
#include <stddef.h>
struct gba_display_linux {volatile uint8_t *dma,*mb;size_t dma_size,mb_size;void *guard_ctx;int (*guard)(void *),(*clock_ok)(void *);int fault;struct dfx_cmd_device dev;gb_mm2s_mailbox mailbox;struct gba_display_drain drain;};
/* Both mappings are already safely accessible and bound to the exact target
 * hardware. guard and clock_ok must be independent real evidence and remain
 * valid throughout; a lock file or a register ID alone does not suffice. */
int gba_display_linux_init(struct gba_display_linux *,volatile void *,size_t,volatile void *,size_t,void *,int (*)(void *),int (*)(void *),uint64_t,uint64_t);
int gba_display_linux_step(struct gba_display_linux *,uint64_t);
#endif
