#include "gba_drain_coordinator.h"
#include <string.h>
static int proof(void *v){struct gba_drain_coordinator *d=v;int r;
 if(!d->display_ready)return 0;
 r=d->other_proof(d->ctx);return r==1?1:r==0?0:-1;
}
int gba_drain_coordinator_start(struct gba_drain_coordinator *d,struct gba_linux_capture *capture,void *ctx,int (*display)(void *,uint64_t),int (*other)(void *),uint64_t now,uint64_t timeout){
 if(!d||!capture||!display||!other)return -1;
 memset(d,0,sizeof(*d));d->ctx=ctx;d->display_step=display;d->other_proof=other;
 if(gba_linux_stop_start(&d->capture_stop,capture,d,proof,now,timeout)){d->failed=1;return -1;}
 return 0;
}
int gba_drain_coordinator_step(struct gba_drain_coordinator *d,uint64_t now){int display,r;
 if(!d||d->failed||!d->display_step||!d->other_proof)return -1;
 display=d->display_step(d->ctx,now);if(display<0||display>1){d->failed=1;return -1;}
 d->display_ready=display;
 if(!display){
  /* Before the first proof keep the capture timeout live. After proof, an
   * asynchronous held-check can temporarily be pending: do not publish
   * success or touch PCAP, and revalidate capture when it completes. */
  if(d->capture_stop.done){
   if(!d->pending){d->pending=1;d->pending_since=now;}
   else if(now<d->pending_since||now-d->pending_since>d->capture_stop.timeout_ms){d->failed=1;return -1;}
   return 0;
  }
  r=gba_linux_stop_step(&d->capture_stop,now);
  if(r<0)d->failed=1;
  return r<0?-1:0;
 }
 d->pending=0;r=gba_linux_stop_step(&d->capture_stop,now);if(r<0)d->failed=1;return r;
}
