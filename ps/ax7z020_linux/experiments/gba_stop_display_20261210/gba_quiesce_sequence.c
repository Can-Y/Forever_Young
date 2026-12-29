#include "gba_quiesce_sequence.h"
#include <string.h>
int gba_quiesce_sequence_start(struct gba_quiesce_sequence *q,struct gba_linux_capture *c,gba_capture_poll *p,void *ctx,int (*display)(void *,uint64_t),int (*other)(void *),uint64_t now,uint64_t timeout){
 if(!q||!c||!p||!display||!other||!timeout)return -1;
 memset(q,0,sizeof(*q));q->capture=c;q->ctx=ctx;q->display=display;q->other=other;q->timeout=timeout;
 if(gba_capture_boundary_init(&q->boundary,c,p,now,timeout)){q->failed=1;return -1;}return 0;
}
int gba_quiesce_sequence_step(struct gba_quiesce_sequence *q,uint64_t now){int r;
 if(!q||q->failed)return -1;
 if(!q->phase){r=gba_capture_boundary_step(&q->boundary,now);if(r<0){q->failed=1;return -1;}if(!r)return 0;
  if(gba_drain_coordinator_start(&q->drain,q->capture,q->ctx,q->display,q->other,now,q->timeout)){q->failed=1;return -1;}q->phase=1;return 0;}
 r=gba_drain_coordinator_step(&q->drain,now);if(r<0)q->failed=1;return r;
}
