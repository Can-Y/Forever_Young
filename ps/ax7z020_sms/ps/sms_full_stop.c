#include "sms_full_stop.h"
int sms_full_stop_begin(sms_full_stop *s,const sms_full_stop_ops *o,unsigned limit){
 if(!s||!o||!limit||!o->valid||!o->s2mm_begin||!o->s2mm_step||!o->mm2s_begin||!o->mm2s_drained||!o->rom_drained)return -1;
 s->ops=*o;s->ticks=0;s->limit=limit;s->started=0;s->failed=0;
 if(o->valid(o->ctx)!=1||o->s2mm_begin(o->ctx)!=0||o->mm2s_begin(o->ctx)!=0){s->failed=1;return -1;}
 s->started=1;return 0;
}
int sms_full_stop_step(sms_full_stop *s){int a,b,c;
 if(!s||!s->started||s->failed)return -1;
 if(s->ops.valid(s->ops.ctx)!=1||++s->ticks>s->limit){s->failed=1;return -1;}
 a=s->ops.s2mm_step(s->ops.ctx);
 if(a<0||s->ops.valid(s->ops.ctx)!=1){s->failed=1;return -1;}
 b=s->ops.mm2s_drained(s->ops.ctx);
 if(b<0||s->ops.valid(s->ops.ctx)!=1){s->failed=1;return -1;}
 c=s->ops.rom_drained(s->ops.ctx);
 if(c<0||s->ops.valid(s->ops.ctx)!=1){s->failed=1;return -1;}
 return (a==1&&b==1&&c==1)?1:0;
}
