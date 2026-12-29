#ifndef NEO_VIDEO_DT_H
#define NEO_VIDEO_DT_H
#include <stddef.h>
#include <stdint.h>
struct neo_video_platform;
/* read: 0 property present, 1 absent, -1 I/O error. Present properties must
 * fit in capacity and set length. Paths are relative to reserved-memory.
 * The implementation must read the active, stable device tree, distinguish
 * absent properties from I/O errors, and verify relevant ancestor status. */
struct neo_video_dt_io {
 int (*read)(void *,const char *,uint8_t *,size_t,size_t *);
 void *context;
};
int neo_video_platform_load_reservation(struct neo_video_platform *,const struct neo_video_dt_io *);
#endif
