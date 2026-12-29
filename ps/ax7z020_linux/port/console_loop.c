#include "console_loop.h"
#include "menu.h"
static int io_error(struct console_frontend *f){
 if(f->state==CONSOLE_GAME){f->state=CONSOLE_QUARANTINED;return -2;}
 return -1;
}
int console_loop_step(struct console_runtime *r,const struct console_loop_ops *o){
 struct console_frontend *f;uint32_t levels;int rc,q;
 if(!r||!(f=r->input.frontend)||!o||!o->read_levels||!o->now_ms||!o->game_tick||!o->shutdown_requested)return -1;
 if(f->state==CONSOLE_QUARANTINED)return -2;
 q=o->shutdown_requested(o->ctx);if(q<0)return io_error(f);
 if(q){
  if(f->state==CONSOLE_GAME){
   rc=console_frontend_return(f);
   if(rc){if(f->state==CONSOLE_QUARANTINED)return -2;menu_set_status("SAVE FAILED");return 1;}
  }
  return 2;
 }
 if(o->read_levels(o->ctx,&levels))return io_error(f);
 rc=console_runtime_step(r,levels,o->now_ms(o->ctx));if(rc<0)return rc==-2?rc:io_error(f);
 if(f->state==CONSOLE_GAME && o->game_tick(o->ctx)){f->state=CONSOLE_QUARANTINED;return -2;}
 return rc;
}
