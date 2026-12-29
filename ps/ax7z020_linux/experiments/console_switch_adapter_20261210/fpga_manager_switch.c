#include "fpga_manager_switch.h"
static int lease(void*v){struct fpga_manager_switch*s=v;return s->lease(s->ctx);}
static int trusted(void*v){struct fpga_manager_switch*s=v;return s->guard(s->ctx,s->old_core,s->new_core);}
int fpga_manager_switch_program(void*v,unsigned old,unsigned next){struct fpga_manager_switch*s=v;int r;
 if(!s)return -2;
 if(s->failed||!s->manager_dir||!s->lease||!s->guard||old<1||old>7||next<1||next>7||old==next||!s->firmware[next]){s->failed=1;return -2;}
 if(s->active||s->done){if(old!=s->old_core||next!=s->new_core||s->lease(s->ctx)!=1){s->failed=1;return -2;}return s->done?0:-2;}
 s->old_core=old;s->new_core=next;s->active=1;
 r=fpga_manager_program_full(s->manager_dir,s->firmware[next],s,lease,trusted);s->active=0;
 if(r){s->failed=1;return -2;}s->done=1;return 0;
}
