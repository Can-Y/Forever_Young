#ifndef NEO_LINUX_DT_H
#define NEO_LINUX_DT_H
#include <stddef.h>
#include <stdint.h>
struct neo_linux_dt_context {int root_fd;};
/* Set root_fd=-1 before opening. Use the live reserved-memory directory.
 * This is read-only; it does not verify Linux's current allocator state,
 * ownership, cache policy, other ancestors, or device-tree overlay stability. */
int neo_linux_dt_open(struct neo_linux_dt_context *,const char *);
void neo_linux_dt_close(struct neo_linux_dt_context *);
int neo_linux_dt_read(void *,const char *,uint8_t *,size_t,size_t *);
#endif
