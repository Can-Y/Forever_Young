#ifndef GBA_LOCAL_RETURN_LINUX_H
#define GBA_LOCAL_RETURN_LINUX_H
#include "gba_video_session.h"
#include "gba_switch_stop_linux.h"
/* Local OK return: caller must suspend the video scheduler and retain its
 * validated platform lease. It does not authorize PL reset/reconfiguration. */
struct gba_local_return_linux {struct gba_video_session *video;struct gba_switch_stop_linux *stop;void *ctx;int (*guard)(void *);int (*clock)(void *,uint64_t *);int phase,failed;};
int gba_local_return_linux_init(struct gba_local_return_linux *,struct gba_video_session *,struct gba_switch_stop_linux *,void *,int (*)(void *),int (*)(void *,uint64_t *));
/* 0 pending, 1 menu display restored, -1 uncertain/quarantined. */
int gba_local_return_linux_step(struct gba_local_return_linux *);
#endif
