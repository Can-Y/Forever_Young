#ifndef AX7020_RESERVED_DDR_H
#define AX7020_RESERVED_DDR_H
/* Confirm the expected 32-bit address/size and no-map properties in the live
 * device tree. This is necessary, but not sufficient, to authorize DMA or a
 * full-bit switch: callers also need exclusive ownership and drain proofs. */
int reserved_ddr_check(const char *reserved_memory_directory);
int reserved_ddr_check_snes(const char *reserved_memory_directory);
#endif
