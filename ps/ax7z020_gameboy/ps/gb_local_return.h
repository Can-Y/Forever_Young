#ifndef GB_LOCAL_RETURN_H
#define GB_LOCAL_RETURN_H
#include <stdint.h>
/* All callbacks return 1 on completion, 0 while pending, negative on failure.
 * This restricted path is for proven ROM-only/no-RAM titles. A fault keeps
 * every frame and core resource quarantined until explicit recovery. */
typedef struct {void *ctx;int (*no_save)(void *);int (*stop_display)(void *);int (*fence)(void *,unsigned);int (*exit_tracking)(void *);int (*release_frame)(void *);int (*stop_core)(void *);int (*restore_menu)(void *);void (*quarantine)(void *);} gb_local_ops;
typedef struct {unsigned phase,polls,max_polls,restore;} gb_local_return;
void gb_local_return_init(gb_local_return *,unsigned);
/* For core switching, leave menu DMA stopped. No-save restriction still
 * applies and completion is not proof of all HP masters retired. */
void gb_local_quiesce_init(gb_local_return *,unsigned);
int gb_local_return_step(gb_local_return *,const gb_local_ops *);
#endif
