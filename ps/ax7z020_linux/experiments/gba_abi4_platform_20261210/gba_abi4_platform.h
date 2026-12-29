#ifndef GBA_ABI4_PLATFORM_H
#define GBA_ABI4_PLATFORM_H
#include "gba_linux_mailbox.h"
#include "gba_identity_v4.h"
#include <stdint.h>
struct gba_abi4_platform {struct gba_linux_mailbox *mailbox;void *lease_ctx;int (*lease)(void *,uint64_t);uint64_t generation;int verified,fault;};
/* Lease callback returns exactly 1 while all required exclusive, clock and
 * reset preconditions hold for generation; a PID/file lock alone is not
 * sufficient. Mapping and bitstream hash must be verified before any MMIO. */
int gba_abi4_platform_init(struct gba_abi4_platform *,struct gba_linux_mailbox *,void *,int (*)(void *,uint64_t),uint64_t);
int gba_abi4_platform_verify(struct gba_abi4_platform *);
/* Session callback: 1 safe, negative unknown/quarantined. */
int gba_abi4_platform_check(void *);
int gba_abi4_bios_ready(void *);
int gba_abi4_start_core(void *);
#endif
