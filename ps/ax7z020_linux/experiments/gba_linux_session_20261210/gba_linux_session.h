#ifndef GBA_LINUX_SESSION_H
#define GBA_LINUX_SESSION_H
#include "gba_frontend_load.h"
#include "gba_bios_posix.h"
/* identity_and_lease: 1 confirmed, 0 definitely refused, negative uncertain. */
struct gba_linux_session {struct gba_frontend_loader *frontend;const char *bios_directory,*bios_name;uint8_t *bios_buffer;size_t bios_capacity;void *ctx;int (*identity_and_lease)(void *);};
/* Caller retains exclusive ownership; uncertain results must remain isolated.
 * 0 started; -1 refused before hardware mutation; -2 quarantine. */
int gba_linux_session_start(struct gba_linux_session *,const char *rom_name);
#endif
