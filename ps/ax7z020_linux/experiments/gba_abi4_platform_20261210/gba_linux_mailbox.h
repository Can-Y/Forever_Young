#ifndef GBA_LINUX_MAILBOX_H
#define GBA_LINUX_MAILBOX_H
#include "gba_dfx_exchange.h"
#include <stddef.h>
#include <stdint.h>
struct gba_linux_mailbox {volatile uint8_t *base;size_t size;void *lease_ctx;int (*lease)(void *);int fault;struct dfx_cmd_device dev;struct gba_dfx_exchange exchange;};
/* Mapping must be a validated GBA ABI4 mailbox, accessible without bus abort.
 * The caller must hold the complete platform/DDR lease and ensure clock and
 * reset health; the lease callback alone does not prove those properties.
 * Reinitialize only after externally proven recovery and full drain. */
int gba_linux_mailbox_init(struct gba_linux_mailbox *,volatile void *,size_t,void *,int (*)(void *),uint32_t (*)(void *),void *,uint32_t,unsigned);
/* gba_rom_stage exchange callback: 0 success, 1 refused, 2 uncertain. */
int gba_linux_mailbox_command(void *,uint8_t,uint32_t,uint32_t,uint32_t *);
#endif
