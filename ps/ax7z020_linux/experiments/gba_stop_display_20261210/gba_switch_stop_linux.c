#include "gba_switch_stop_linux.h"
#include "gba_save_layout.h"
#include <string.h>
static int live(void*v){struct gba_switch_stop_linux*s=v;return gba_abi4_platform_check(s->platform)==1;}
static int now(void*v,uint64_t*t){struct gba_switch_stop_linux*s=v;return s->clock(s->clock_ctx,t);}
static int cmd(void*v,uint8_t op,uint32_t a,uint32_t d,uint32_t*out){struct gba_switch_stop_linux*s=v;int r;if(!live(s))return 2;r=gba_linux_mailbox_command(s->platform->mailbox,op,a,d,out);if(!live(s))return 2;return r;}
static int save(void*v){struct gba_switch_stop_linux*s=v;if(!live(s))return -1;return gba_linux_save_commit(s->save,s->save_words,s->scratch,s->save_size);}
int gba_switch_stop_linux_init(struct gba_switch_stop_linux*s,struct gba_abi4_platform*p,struct gba_linux_capture*c,gba_capture_poll*poll,struct gba_linux_save*save_ctx,const uint32_t*words,uint8_t*scratch,size_t size,void*clock_ctx,int (*clock)(void*,uint64_t*),uint64_t timeout,unsigned has_save){
 if(!s||!p||!c||!poll||!clock||!timeout||has_save>1||gba_abi4_platform_check(p)!=1||(has_save&&(!save_ctx||!words||!scratch||!size)))return -1;
 memset(s,0,sizeof(*s));s->platform=p;s->save=save_ctx;s->save_words=words;s->scratch=scratch;s->save_size=size;s->clock_ctx=clock_ctx;s->clock=clock;
 s->stop.capture=c;s->stop.poll=poll;s->stop.ctx=s;s->stop.now_ms=now;s->stop.live=live;s->stop.command=cmd;s->stop.save=save;s->stop.timeout=timeout;s->stop.has_save=has_save;s->stop.expected_old=3;return 0;
}
int gba_switch_stop_linux_step(void*v,unsigned old,unsigned next){struct gba_switch_stop_linux*s=v;if(!s)return -2;return gba_switch_game_stop_step(&s->stop,old,next);}
int gba_switch_stop_linux_init_mapped(struct gba_switch_stop_linux*s,struct gba_abi4_platform*p,struct gba_linux_capture*c,gba_capture_poll*poll,struct gba_linux_save*save_ctx,void*data,size_t window,unsigned kind,size_t size,uint8_t*scratch,size_t capacity,void*clock_ctx,int (*clock)(void*,uint64_t*),uint64_t timeout){uint32_t*words;size_t span;
 if(!kind){if(save_ctx||size)return -1;return gba_switch_stop_linux_init(s,p,c,poll,0,0,0,0,clock_ctx,clock,timeout,0);}
 if(!save_ctx||save_ctx->kind!=kind||!scratch||capacity<size||gba_save_layout(data,window,kind,size,&words,&span))return -1;
 (void)span;return gba_switch_stop_linux_init(s,p,c,poll,save_ctx,words,scratch,size,clock_ctx,clock,timeout,1);
}
