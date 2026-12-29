#include "console_switch_router.h"
#include <string.h>
static int verify(void*v,unsigned a,unsigned b){struct console_switch_router*r=v;
 if(a<1||a>7||b<1||b>7||!r->core[a].stop||!r->core[a].drain||!r->core[b].stop||!r->core[b].drain)return -1;
 return r->common.verify(r->common.ctx,a,b);}
static int stop(void*v,unsigned a,unsigned b){struct console_switch_router*r=v;return r->core[a].stop(r->core[a].ctx,a,b);}
static int drain(void*v,unsigned a,unsigned b){struct console_switch_router*r=v;return r->core[a].drain(r->core[a].ctx,a,b);}
#define FORWARD(name) static int name(void*v,unsigned a,unsigned b){struct console_switch_router*r=v;return r->common.name(r->common.ctx,a,b);}
FORWARD(unbind) FORWARD(program) FORWARD(identity) FORWARD(reset) FORWARD(bind) FORWARD(display)
static int initialize(struct console_switch_router*r,const struct console_switch_ops*c,const struct console_core_ops *core,size_t count){
 if(!r||!c||!core||!c->verify||!c->unbind||!c->program||!c->identity||!c->reset||!c->bind||!c->display)return -1;
 memset(r,0,sizeof(*r));r->common=*c;memcpy(r->core,core,count*sizeof *core);
 r->wrapped=(struct console_switch_ops){r,verify,stop,drain,unbind,program,identity,reset,bind,display};return 0;
}
int console_switch_router_init(struct console_switch_router*r,const struct console_switch_ops*c,const struct console_core_ops core[4]){return initialize(r,c,core,4);}
int console_switch_router_init5(struct console_switch_router*r,const struct console_switch_ops*c,const struct console_core_ops core[6]){return initialize(r,c,core,6);}
int console_switch_router_init6(struct console_switch_router*r,const struct console_switch_ops*c,const struct console_core_ops core[7]){return initialize(r,c,core,7);}
int console_switch_router_init7(struct console_switch_router*r,const struct console_switch_ops*c,const struct console_core_ops core[8]){return initialize(r,c,core,8);}
int console_switch_router_init4(struct console_switch_router*r,const struct console_switch_ops*c,const struct console_core_ops core[5]){return initialize(r,c,core,5);}
