#ifndef GB_STAGE_MBC1_EXP_H
#define GB_STAGE_MBC1_EXP_H
#include <stdint.h>
/* All callbacks are bounded. begin must hold/reset the core and establish
 * exact matching ROM/staging leases; failures quarantine the transaction. */
struct gb_stage_mbc1_ops {
 void *context;
 int (*begin)(void *,uint32_t);
 int (*copy_rom)(void *,const uint8_t *,uint32_t);
 int (*word)(void *,uint32_t,uint16_t);
 int (*finish)(void *);
 int (*start)(void *);
};
/* Progress means bytes accepted by word(), not that a video frame is ready. */
typedef void (*gb_stage_progress)(void *,uint32_t,uint32_t);
#ifdef AX7020_GBC_IMAGE
int gbc_stage_image(const uint8_t *,uint32_t,const struct gb_stage_mbc1_ops *,gb_stage_progress,void *);
#endif
#ifdef _WIN32
__declspec(dllexport)
#endif
int gb_stage_mbc1_image_progress(const uint8_t *,uint32_t,const struct gb_stage_mbc1_ops *,gb_stage_progress,void *);
#ifdef _WIN32
__declspec(dllexport)
#endif
int gb_stage_mbc1_image(const uint8_t *,uint32_t,const struct gb_stage_mbc1_ops *);
#endif
