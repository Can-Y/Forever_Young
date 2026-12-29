#include "sms_linux_stop.h"
static int valid(void *ctx){
 sms_linux_stop *s=ctx;
 sms_linux_video *v=s->video;
 uint32_t e=0;
 sms_capture_backend *b=&v->backend;
 return !s->full.failed&&!v->failed&&v->epoch==s->epoch&&
   v->owner(v->ctx,&e)==1&&e==s->epoch&&s->reads.valid(s->reads.ctx)==1&&
   !(b->io.read32(b->io.ctx,b->capture_regs+20)&0x427u)&&
   (b->io.read32(b->io.ctx,b->mailbox_regs+56)&11)==8;
}
static int start_capture_stop(void *ctx){
 return sms_video_stop(((sms_linux_stop *)ctx)->video)<0?-1:0;
}
static int capture(void *ctx){return sms_video_stop(((sms_linux_stop *)ctx)->video);}
static int stop_display(void *ctx){return sms_read_stop_begin(&((sms_linux_stop *)ctx)->reads);}
static int display(void *ctx){
 sms_read_stop *r=&((sms_linux_stop *)ctx)->reads;
 if(r->read32(r->ctx,r->mm2s_base)&5)return -1;
 return sms_read_stop_mm2s(r);
}
static int rom(void *ctx){return sms_read_stop_rom(&((sms_linux_stop *)ctx)->reads);}
static int fail(sms_linux_stop *s){
 if(s){s->full.failed=1;if(s->video)s->video->failed=1;}
 return -1;
}
int sms_linux_stop_begin(sms_linux_stop *s,sms_linux_video *v,const sms_read_stop *r,unsigned budget){
 if(!s||s->epoch||s->full.failed||!v||!v->epoch||v->stopping||!budget||
    !r||!r->valid||!r->hardware_proof_ready||!r->core_held||
    r->capture_regs!=v->backend.capture_regs||r->mm2s_base!=0x43000000||
    !r->read32||!r->write32)return fail(s);
 s->video=v;s->epoch=v->epoch;s->reads=*r;
 sms_full_stop_ops ops={s,valid,start_capture_stop,capture,stop_display,display,rom};
 return sms_full_stop_begin(&s->full,&ops,budget)?fail(s):0;
}
int sms_linux_hold_ack(sms_linux_stop *s){
 if(!s||!s->full.started||!valid(s)||s->reads.hold_completed||
    s->reads.core_held(s->reads.ctx)!=1||sms_read_stop_hold_completed(&s->reads))return fail(s);
 return 0;
}
int sms_linux_stop_step(sms_linux_stop *s){
 if(!s||!s->full.started)return fail(s);
 int rc=sms_full_stop_step(&s->full);
 if(rc<0)return fail(s);
 if(rc==1&&(!s->video->discarded||!s->reads.hold_completed||
    s->reads.hardware_proof_ready(s->reads.ctx)!=1))return fail(s);
 return rc;
}
