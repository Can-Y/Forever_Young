#ifndef NEO_MACHINE_BOOT_H
#define NEO_MACHINE_BOOT_H
#include "neo_machine_assets.h"
/* Caller owns the stopped machine, DDR reservation, hash verification,
 * byte-order conversion, cache maintenance and ordering before publication.
 * Offsets are relative to the machine control aperture, not USR_ACCESS. */
struct neo_machine_io {
 void *ctx;
 int (*read)(void *,uint32_t,uint32_t *);
 int (*write)(void *,uint32_t,uint32_t);
};
struct neo_machine_image {
 uint32_t bios,p,m,va,vb,m_mask,va_mask,vb_mask;
 const uint8_t *lo,*fix;
 size_t lo_size,fix_size;
};
int neo_machine_boot(const struct neo_machine_io *,const struct neo_machine_image *);
/* Verified input. BIOS and P contain little-endian 68K words, M/V raw bytes.
 * LO is the selected 64 KiB slice, FIX is in native PL order. The reserved
 * window must be exclusive, CPU writable and disjoint from these sources.
 * sync must publish the written range to the noncoherent PL before returning. */
struct neo_blob { const uint8_t *data; size_t size; };
/* Normalize a verified 128 KiB system image. Accept only a unique byte
 * order with reset vectors in the implemented work RAM and BIOS windows.
 * Destination must be separate from the image or exactly in-place. */
int neo_machine_system(struct neo_blob,uint8_t *,size_t);
struct neo_payload { struct neo_blob bios,p,m,va,vb,lo,fix; };
struct neo_window {
 uint8_t *mapping;
 uint32_t physical;
 size_t capacity;
 int (*sync)(void *,uint32_t,size_t);
 void *ctx;
};
int neo_machine_stage(const struct neo_machine_io *,const struct neo_window *,const struct neo_payload *);
/* The 242 profile uses a second, separately reserved C aperture. Its
 * sync callback publishes and verifies both ranges before CPU start. */
#define NEO_242_C_BASE 0x30000000u
#define NEO_242_C_BYTES 0x4000000u
#define NEO_CMC_MAIN_BYTES 0x1a80000u
#define NEO_242_MAIN_BYTES 0x1560000u
int neo_machine_stage_sprites(const struct neo_machine_io *,const struct neo_window *,
                              const struct neo_payload *,struct neo_blob);
/* Single consumer. Low 16 bits left, high 16 bits right, signed PCM. */
int neo_machine_pcm(const struct neo_machine_io *,uint32_t *,size_t,size_t *,uint32_t *);
#endif
