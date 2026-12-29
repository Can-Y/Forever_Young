#include "threecore_switch_linux.h"
#include "core_stage_bin_posix.h"
static int lease_zero(void*v){struct threecore_switch_linux*s=v;return s->lease(s->ctx)==1?1:0;}
static int verify(void*v,unsigned old,unsigned next){struct threecore_switch_linux*s=v;struct threecore_target*t=&s->target[next];int r;
 if(s->lease(s->ctx)!=1||!t->source_dir||!t->source_name||!t->firmware_name)return -1;
 r=s->platform.verify(s->platform.ctx,old,next);if(r)return r;
 r=core_stage_bin_posix(t->source_dir,t->source_name,s->firmware_dir,t->firmware_name,t->sha256,s,lease_zero);
 if(r)return r==-2?-2:-1;
 s->staged=next;return 0;
}
static int program(void*v,unsigned old,unsigned next){struct threecore_switch_linux*s=v;
 if(s->staged!=next)return -2;
 return fpga_manager_switch_program(&s->manager,old,next);
}
#define FWD(name) static int name(void*v,unsigned a,unsigned b){struct threecore_switch_linux*s=v;return s->platform.name(s->platform.ctx,a,b);}
FWD(unbind) FWD(identity) FWD(reset) FWD(bind) FWD(display)
static int guard(void*v,unsigned a,unsigned b){struct threecore_switch_linux*s=v;return s->staged==b&&s->guard(s->ctx,a,b)==1;}
static int lease(void*v){struct threecore_switch_linux*s=v;return s->lease(s->ctx);}
static int clock_ms(void*v,uint64_t*t){struct threecore_switch_linux*s=v;return s->clock(s->ctx,t);}
static int wait_tick(void*v){struct threecore_switch_linux*s=v;return s->wait_tick(s->ctx);}
int threecore_switch_linux_init(struct threecore_switch_linux*s){struct console_switch_ops common;unsigned i;
 if(!s||!s->firmware_dir||!s->manager_dir||!s->lease||!s->guard||!s->clock||!s->wait_tick||!s->phase_timeout||!s->total_timeout||!s->platform.verify||!s->platform.unbind||!s->platform.identity||!s->platform.reset||!s->platform.bind||!s->platform.display)return -1;
 common=(struct console_switch_ops){s,verify,0,0,unbind,program,identity,reset,bind,display};
 if(console_switch_router_init7(&s->router,&common,s->core))return -1;
 s->adapter.ops=s->router.wrapped;s->adapter.clock_ctx=s;s->adapter.now_ms=clock_ms;s->adapter.wait_tick=wait_tick;s->adapter.phase_timeout_ms=s->phase_timeout;s->adapter.total_timeout_ms=s->total_timeout;s->adapter.busy=0;s->adapter.quarantined=0;
 s->manager.manager_dir=s->manager_dir;s->manager.ctx=s;s->manager.lease=lease;s->manager.guard=guard;s->manager.active=s->manager.done=s->manager.failed=0;
 for(i=1;i<=7;i++)s->manager.firmware[i]=s->target[i].firmware_name;
 s->staged=0;return 0;
}
int threecore_switch_linux_select(void*v,unsigned old,unsigned next){struct threecore_switch_linux*s=v;int r;
 if(!s)return -1;
 if(s->adapter.busy||s->adapter.quarantined)return -2;
 s->staged=0;s->manager.active=s->manager.done=s->manager.failed=0;
 r=console_switch_adapter_run(&s->adapter,old,next);return r;
}
