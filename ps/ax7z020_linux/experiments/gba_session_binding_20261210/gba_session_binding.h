#ifndef GBA_SESSION_BINDING_H
#define GBA_SESSION_BINDING_H
#include "gba_abi4_platform.h"
#include "gba_rom_stage.h"
#include "gba_session_frontend_load.h"
/* Candidate glue only: caller must map a verified bitstream's registers and
 * reserved DDR, implement cache maintenance and durable restore, own all
 * resources, and provide real frame-start logic. No PL programming here. */
struct gba_session_binding {
 struct gba_abi4_platform *platform;
 void *io_ctx;
 int (*clean_rom)(void *,const void *,size_t);
 int (*restore_save)(void *);
 int (*start_video)(void *);
 struct gba_rom_stage stage;
};
int gba_session_binding_init(struct gba_session_binding *,struct gba_abi4_platform *,void *,int (*)(void *,const void *,size_t),int (*)(void *),int (*)(void *));
int gba_session_binding_attach(struct gba_session_binding *,struct gba_frontend_loader *);
#endif
