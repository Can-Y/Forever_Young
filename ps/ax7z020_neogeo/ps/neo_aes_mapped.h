#ifndef NEO_AES_MAPPED_H
#define NEO_AES_MAPPED_H
#include "neo_aes_session.h"
/* Linux host binding for a cold-start AES session. The host owns the maps
 * and lifetime. It must grant exclusive ordered, uncached access to the
 * registers and ROM and keep the video reservation free of CPU mappings.
 * Do not run the legacy input writer concurrently with this session. */
struct neo_aes_maps {
 volatile uint32_t *input,*timestamp,*observer,*machine,*dma;
 volatile uint32_t *rom;
 size_t rom_bytes;
 void *ctx;
 int (*exclusive)(void *);  /* covers all devices, ROM and video */
 int (*settled)(void *);    /* clocks running, reset and GPIO settled */
 int (*assets_verified)(void *); /* authentic local firmware and cartridge */
 int (*video_owned)(void *); /* video window belongs solely to DMA */
};
struct neo_aes_mapped {
 struct neo_aes_session session;
 struct neo_aes_maps maps;
 struct neo_video_platform_io io;
 struct neo_window staging;
 /* Caller checks the full uncached 64 MiB reservation before binding. */
 volatile uint32_t *large_c;
};
/* Zero initialize once. Use the active reserved-memory node. The local
 * staging buffer requires 8 MiB of ordinary RAM, separate from all maps.
 * KOF98 requires NEO_242_MAIN_BYTES scratch plus large_c. */
int neo_aes_bind(struct neo_aes_mapped *,const struct neo_aes_maps *,
                 const struct neo_video_dt_io *,uint32_t stamp,uint8_t *scratch,size_t,
                 const struct neo_payload *,struct neo_blob sprites);
#endif
