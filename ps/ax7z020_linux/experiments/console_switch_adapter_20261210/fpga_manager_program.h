#ifndef FPGA_MANAGER_PROGRAM_H
#define FPGA_MANAGER_PROGRAM_H
/* Xilinx Linux sysfs full-bitstream adapter. The named firmware must already
 * be atomically staged under /lib/firmware and hash checked. trusted() must
 * enforce continuous exclusive ownership, fully retired PL/DDR transactions,
 * compatible PS interface and immutable firmware, up to the write. lease()
 * stays valid through the entire reconfiguration and identity check.
 * Return 0 submitted/operating, -1 refused before firmware write,
 * -2 outcome uncertain: quarantine. Success is not new-core identity. */
int fpga_manager_program_full(const char *,const char *,void *,int (*)(void *),int (*)(void *));
#endif
