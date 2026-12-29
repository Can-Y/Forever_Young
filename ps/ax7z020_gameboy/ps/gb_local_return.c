#include "gb_local_return.h"
enum {CHECK_SAVE,STOP_DISPLAY,PREPARE0,RETIRE0,PREPARE1,RETIRE1,CLEAR_LAST,EXIT_TRACK,RELEASE_FRAME,STOP_CORE,RESTORE,DONE,FAULT};
void gb_local_return_init(gb_local_return*s,unsigned n){if(s){s->phase=CHECK_SAVE;s->polls=0;s->max_polls=n;s->restore=1;}}
void gb_local_quiesce_init(gb_local_return*s,unsigned n){gb_local_return_init(s,n);if(s)s->restore=0;}
static int fail(gb_local_return*s,const gb_local_ops*o){s->phase=FAULT;if(o&&o->quarantine)o->quarantine(o->ctx);return -1;}
int gb_local_return_step(gb_local_return*s,const gb_local_ops*o){
 int r;unsigned word;
 if(!s||!o)return -1;
 if(s->phase==FAULT)return -1;
 if(s->phase==DONE)return 1;
 if(!s->max_polls||!o->no_save||!o->stop_display||!o->fence||!o->exit_tracking||!o->release_frame||!o->stop_core||(s->restore&&!o->restore_menu)||!o->quarantine)return fail(s,o);
 if(s->phase==CHECK_SAVE){if(o->no_save(o->ctx)!=1)return fail(s,o);s->phase=STOP_DISPLAY;return 0;}
 if(s->phase==STOP_DISPLAY)r=o->stop_display(o->ctx);
 else if(s->phase>=PREPARE0&&s->phase<=CLEAR_LAST){word=s->phase==RETIRE0?3u:s->phase==RETIRE1?7u:1u;r=o->fence(o->ctx,word);}
 else if(s->phase==EXIT_TRACK)r=o->exit_tracking(o->ctx);
 else if(s->phase==RELEASE_FRAME)r=o->release_frame(o->ctx);
 else if(s->phase==STOP_CORE)r=o->stop_core(o->ctx);
 else if(s->phase==RESTORE){if(!s->restore){s->phase=DONE;return 1;}r=o->restore_menu(o->ctx);}
 else return fail(s,o);
 if(r<0)return fail(s,o);
 if(!r){if(++s->polls>=s->max_polls)return fail(s,o);return 0;}
 if(r!=1)return fail(s,o);
 s->polls=0;s->phase++;return s->phase==DONE?1:0;
}
