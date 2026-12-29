#include "gba_switch_game_stop.h"
static int fail(struct gba_switch_game_stop*s){if(s)s->failed=1;return -2;}
int gba_switch_game_stop_step(void*v,unsigned old,unsigned next){struct gba_switch_game_stop*s=v;uint64_t now;uint32_t x=0;int r;
 if(!s||s->failed||old!=s->expected_old||!next||(old==next&&!s->allow_local)||s->allow_local>1||!s->capture||!s->poll||!s->now_ms||!s->live||!s->command||!s->timeout||s->has_save>1||(s->has_save&&!s->save))return -2;
 if(s->now_ms(s->ctx,&now)||s->live(s->ctx)!=1)return fail(s);
 if(s->phase==0){if(gba_capture_boundary_init(&s->boundary,s->capture,s->poll,now,s->timeout))return fail(s);s->phase=1;}
 if(s->phase==1){r=gba_capture_boundary_step(&s->boundary,now);if(r<0)return fail(s);if(!r)return 1;s->phase=2;}
 if(s->phase==2){r=s->command(s->ctx,0x15,0,0,&x);if(r||s->live(s->ctx)!=1||(x&0xc0u))return fail(s);
  if(!(x&8u)){r=s->command(s->ctx,9,0,0,&x);if(r||s->live(s->ctx)!=1||(x&0xc0000000u))return fail(s);s->phase=8;return 0;}
  s->phase=3;return 1;}
 if(s->phase==3){r=s->command(s->ctx,0x14,0,0,&x);if(r||s->live(s->ctx)!=1)return fail(s);s->phase=4;return 1;}
 if(s->phase==4){r=s->command(s->ctx,0x15,0,0,&x);if(r||s->live(s->ctx)!=1||(x&0xf8u)!=0x38u)return fail(s);s->phase=5;return 1;}
 if(s->phase==5){if(s->has_save){r=s->save(s->ctx);if((r!=0&&r!=1)||s->live(s->ctx)!=1)return fail(s);}s->phase=6;return 1;}
 if(s->phase==6){r=s->command(s->ctx,0x16,0,0,&x);if(r||s->live(s->ctx)!=1)return fail(s);s->phase=7;return 1;}
 if(s->phase==7){r=s->command(s->ctx,0x15,0,0,&x);if(r||s->live(s->ctx)!=1||(x&0xd8u))return fail(s);s->phase=8;return 0;}
 if(s->phase==8)return 0;
 return fail(s);
}
