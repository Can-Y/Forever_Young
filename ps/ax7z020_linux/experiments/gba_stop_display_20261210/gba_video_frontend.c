#include "gba_video_frontend.h"
int gba_video_frontend_start(void*v){struct gba_video_frontend*f=v;uint64_t now,last;unsigned stalled=0;int r;
 if(!f||f->failed||!f->capture||!f->clock||!f->wait_tick||!f->timeout)return -1;
 if(f->clock(f->clock_ctx,&now)||gba_video_bootstrap_init(&f->bootstrap,f->capture,&f->ops,now,f->timeout)){f->failed=1;return -1;}
 last=now;
 for(;;){r=gba_video_bootstrap_step(&f->bootstrap,now);if(r==1)return 0;if(r<0){f->failed=1;return -1;}
  if(f->wait_tick(f->clock_ctx)||f->clock(f->clock_ctx,&now)||now<last){f->failed=1;return -1;}
  if(now==last){if(++stalled>1024){f->failed=1;return -1;}}else stalled=0;last=now;
 }
}
