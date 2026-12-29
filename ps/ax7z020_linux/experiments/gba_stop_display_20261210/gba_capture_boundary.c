#include "gba_capture_boundary.h"
#include <string.h>
static int fail(struct gba_capture_boundary *b){if(b)b->failed=1;return -1;}
int gba_capture_boundary_init(struct gba_capture_boundary *b,struct gba_linux_capture *c,gba_capture_poll *p,uint64_t now,uint64_t timeout){
 if(!b||!c||!p||c->fault||!timeout)return -1;
 memset(b,0,sizeof(*b));b->capture=c;b->poll=p;b->start=now;b->timeout=timeout;return 0;
}
int gba_capture_boundary_step(struct gba_capture_boundary *b,uint64_t now){uint32_t ctrl,status;int r;struct gba_linux_capture*c;
 if(!b||b->failed||!(c=b->capture)||c->fault||now<b->start||(!b->done&&now-b->start>b->timeout))return fail(b);
 ctrl=c->io.read32(c->io.ctx,c->cap_base);status=c->io.read32(c->io.ctx,c->cap_base+4u);
 if(c->fault||(status&16u))return fail(b);
 if(!(ctrl&0xffu)&&!(status&0x1fu)&&(b->done||!b->poll->release_sent)){b->done=1;return 1;}
 if(b->done)return fail(b);
 r=gba_linux_capture_step(c,b->poll);
 if(c->fault||r<0)return fail(b);
 if(r==GBA_CAPTURE_OK){ctrl=c->io.read32(c->io.ctx,c->cap_base);status=c->io.read32(c->io.ctx,c->cap_base+4u);
  if(c->fault||(status&16u))return fail(b);
  if(!(ctrl&0xffu)&&!(status&0x1fu)){b->done=1;return 1;}}
 return 0;
}
