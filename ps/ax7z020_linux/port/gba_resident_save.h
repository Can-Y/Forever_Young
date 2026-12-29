#ifndef GBA_RESIDENT_SAVE_H
#define GBA_RESIDENT_SAVE_H
#include "gba_paths_posix.h"
#include "gba_save_linux.h"
#include "gba_switch_stop_linux.h"
struct gba_resident_save {
 struct gba_linux_paths paths;struct gba_linux_save save;uint8_t scratch[131072];
 void *data;size_t window,size;unsigned kind;int prepared,ready;
};
int gba_resident_save_prepare(struct gba_resident_save *,const char *,const char *,const char *,void *,int (*)(void *));
int gba_resident_save_restore(struct gba_resident_save *,void *,size_t,unsigned,size_t,const struct gba_linux_save_ops *);
int gba_resident_save_attach(struct gba_resident_save *,struct gba_switch_stop_linux *,struct gba_abi4_platform *,struct gba_linux_capture *,gba_capture_poll *,void *,int (*)(void *,uint64_t *),uint64_t);
#endif
