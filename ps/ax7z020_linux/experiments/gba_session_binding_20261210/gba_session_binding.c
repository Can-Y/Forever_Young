#include "gba_session_binding.h"
#include <string.h>
static int live(struct gba_session_binding *b){return b&&b->platform&&gba_abi4_platform_check(b->platform)==1;}
static int lease(void *v){return live(v)?0:-1;}
static int clean(void *v,const void *p,size_t n){struct gba_session_binding *b=v;if(!live(b)||!p||!n||b->clean_rom(b->io_ctx,p,n)||!live(b))return -1;return 0;}
static int exchange(void *v,uint8_t op,uint32_t addr,uint32_t data,uint32_t *out){struct gba_session_binding *b=v;int r;
 if(!live(b))return 2;
 r=gba_linux_mailbox_command(b->platform->mailbox,op,addr,data,out);
 if(!live(b))return 2;
 return r;
}
static int restore(void *v){struct gba_session_binding *b=v;if(!live(b)||b->restore_save(b->io_ctx)||!live(b))return -1;return 0;}
static int video(void *v){struct gba_session_binding *b=v;if(!live(b)||b->start_video(b->io_ctx)||!live(b))return -1;return 0;}
static int bios(void *v){struct gba_session_binding *b=v;return live(b)?gba_abi4_bios_ready(b->platform):0;}
static int core(void *v){struct gba_session_binding *b=v;if(!live(b)||gba_abi4_start_core(b->platform)||!live(b))return -1;return 0;}
int gba_session_binding_init(struct gba_session_binding *b,struct gba_abi4_platform *p,void *ctx,int (*clean_fn)(void *,const void *,size_t),int (*save_fn)(void *),int (*video_fn)(void *)){
 if(!b||!p||!clean_fn||!save_fn||!video_fn||gba_abi4_platform_check(p)!=1)return -1;
 memset(b,0,sizeof(*b));b->platform=p;b->io_ctx=ctx;b->clean_rom=clean_fn;b->restore_save=save_fn;b->start_video=video_fn;
 b->stage.ctx=b;b->stage.lease=lease;b->stage.clean_rom=clean;b->stage.exchange=exchange;b->stage.restore_save=restore;return 0;
}
int gba_session_binding_attach(struct gba_session_binding *b,struct gba_frontend_loader *f){
 if(!b||!f||!live(b)||b->stage.quarantined)return -1;
 f->hw=&b->stage;f->ctx=b;f->bios_ready=bios;f->start_core=core;f->start_video=video;return 0;
}
