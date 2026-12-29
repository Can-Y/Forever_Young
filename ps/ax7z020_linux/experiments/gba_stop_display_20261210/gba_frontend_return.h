#ifndef GBA_FRONTEND_RETURN_H
#define GBA_FRONTEND_RETURN_H
#include "gba_local_return_linux.h"
/* console_frontend calls save then stop. This bridge performs the whole safe
 * GBA local-return transaction during save; stop only verifies completion.
 * wait may service input heartbeat but must never rearm video or reset PL. */
struct gba_frontend_return {struct gba_local_return_linux local;void *ctx;int (*guard)(void *);int (*clock)(void *,uint64_t *);int (*wait)(void *);uint64_t timeout;int active,done,failed;};
int gba_frontend_return_init(struct gba_frontend_return *,struct gba_video_session *,struct gba_switch_stop_linux *,void *,int (*)(void *),int (*)(void *,uint64_t *),int (*)(void *),uint64_t);
int gba_frontend_return_save(void *,unsigned);
int gba_frontend_return_stop(void *,unsigned);
#endif
