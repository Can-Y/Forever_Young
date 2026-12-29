#ifndef CORE_STAGE_BIN_POSIX_H
#define CORE_STAGE_BIN_POSIX_H
#include <stdint.h>
/* Stage a known 7Z020 full-PCAP payload from SD to firmware_dir after strict
 * size, sync word and trusted SHA-256 checks. lease must be held throughout;
 * it is NOT itself proof that PL/DDR is quiescent. Return 0 staged, -1 no
 * known replacement, -2 uncertain after replacement or lease loss. */
int core_stage_bin_posix(const char *,const char *,const char *,const char *,const uint8_t[32],void *,int (*)(void *));
#endif
