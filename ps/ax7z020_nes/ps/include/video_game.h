#ifndef VIDEO_GAME_H
#define VIDEO_GAME_H
#include <stdint.h>
#include "menu.h"
/* Packed RGB24 buffers use the same byte order. Border is left untouched. */
API int video_game_blit(uint8_t *dst, unsigned dst_stride, unsigned dst_width,
                        unsigned dst_height, const uint8_t *src, unsigned src_stride,
                        unsigned src_width, unsigned src_height, unsigned scale);
API int video_game_smooth(uint8_t *dst, unsigned dst_stride, unsigned dst_width,
                          unsigned dst_height, const uint8_t *src, unsigned src_stride,
                          unsigned src_width, unsigned src_height);
#endif
