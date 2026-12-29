#ifndef PLATFORM_PROCESS_LEASE_H
#define PLATFORM_PROCESS_LEASE_H
#include <stdint.h>
#include <sys/types.h>
/* Advisory userspace lock only: every PL/DDR client must cooperate. It does
 * not fence kernel drivers, JTAG, DMA or FPGA Manager. Caller supplies a
 * trusted root-owned directory on a local filesystem and a nonzero generation.
 * Never release after an uncertain hardware outcome without recovery. */
struct platform_process_lease {int root_fd,fd;dev_t dev;ino_t ino;pid_t pid;uint64_t generation;};
int platform_process_lease_acquire(struct platform_process_lease *,const char *,uint64_t);
int platform_process_lease_valid(struct platform_process_lease *,uint64_t);
/* A forked child may validate the inherited descriptor while the parent
 * retains the lock. It must close its copies, never call release/LOCK_UN. */
int platform_process_lease_adopt(struct platform_process_lease *,uint64_t);
int platform_process_lease_release(struct platform_process_lease *);
#endif
