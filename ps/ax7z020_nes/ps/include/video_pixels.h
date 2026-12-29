#ifndef VIDEO_PIXELS_H
#define VIDEO_PIXELS_H
#include "menu.h"
/* Source 0x00RRGGBB; destination bytes B,G,R. Strides are bytes/pixels. */
API int video_pack_rgb24(uint8_t *dst, uint32_t dst_stride,
                         const uint32_t *src, uint32_t src_stride,
                         uint32_t width, uint32_t height);
#endif
