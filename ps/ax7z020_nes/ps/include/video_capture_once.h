#ifndef VIDEO_CAPTURE_ONCE_H
#define VIDEO_CAPTURE_ONCE_H
#include "menu.h"
typedef unsigned (*video_reg_read)(void *,unsigned);
typedef void (*video_reg_write)(void *,unsigned,unsigned);
typedef struct {void *ctx;video_reg_read read;video_reg_write write;} video_capture_io;
/* Source must be disabled and the previous transfer halted before start. */
API int video_capture_once_start(const video_capture_io *io,unsigned frame_address);
/* 0 pending, 1 transferred and halted, -1 error. */
API int video_capture_once_poll(const video_capture_io *io);
#endif
