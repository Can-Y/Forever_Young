#ifndef AX7020_GBA_SAVE_LINUX_H
#define AX7020_GBA_SAVE_LINUX_H
#include <stddef.h>
#include <stdint.h>
struct gba_linux_save_ops {
 void *ctx;
 /* 0 acknowledged, 1 definite rejection, 2 unknown outcome. */
 int (*exchange)(void *,unsigned,unsigned,unsigned *);
 /* 0 means the caller still owns all core, capture and DDR resources. */
 int (*lease)(void *);
 int (*invalidate)(void *,const void *,size_t);
 int (*clean)(void *,const void *,size_t);
};
struct gba_linux_save {struct gba_linux_save_ops ops;const char *directory,*filename;size_t size;unsigned kind;int quarantined,busy;};
/* filename must be resolved using the installed firmware's existing per-ROM
 * save index; this interface does not invent or migrate save names. */
int gba_linux_save_init(struct gba_linux_save *,const struct gba_linux_save_ops *,const char *,const char *,unsigned kind);
int gba_linux_save_commit(struct gba_linux_save *,const uint32_t *,uint8_t *,size_t);
int gba_linux_save_restore(struct gba_linux_save *,uint32_t *,uint8_t *,size_t);
#endif
