#include "switch_input13_bridge.h"
#include <string.h>
#include <errno.h>
#define FWD(n) static int bridge_##n(void *p,unsigned a,unsigned b){struct switch_input13_bridge *s=p;return s->inner.n(s->inner.ctx,a,b);}
FWD(verify) FWD(stop) FWD(drain) FWD(program) FWD(identity) FWD(reset) FWD(display)
#undef FWD
static int bridge_unbind(void *p,unsigned a,unsigned b){struct switch_input13_bridge *s=p;int rc;
 if(!s->released){s->saved_full=s->next_full_valid?s->next_full:s->input->full;if(s->saved_full>1||input13_unbind(s->input))return -2;s->released=1;}
 rc=s->inner.unbind(s->inner.ctx,a,b);return rc==1?1:(rc?-2:0);
}
static int bridge_bind(void *p,unsigned a,unsigned b){struct switch_input13_bridge *s=p;int rc;uint32_t levels;
 if(!s->released)return -2;
 rc=s->inner.bind(s->inner.ctx,a,b);if(rc)return rc==1?1:-2;
 /* AES owns the split GPIO for the full cold session. Keep evdev only. */
 if(b==6){s->released=0;s->next_full_valid=0;return 0;}
 if(input13_rebind_physical(s->input) && errno!=ENODEV && errno!=ENOENT)return -2;
 if(input13_bind_core(s->input,b)){(void)input13_unbind(s->input);return -2;}
 if(input13_full(s->input,s->saved_full)){(void)input13_unbind(s->input);return -2;}
 /* Emit the mode bit while the display DMA is still stopped. The following
  * display callback must verify the target's mode ACK before starting DMA. */
 if(input13_read(s->input,&levels)){(void)input13_unbind(s->input);return -2;}
 s->released=0;s->next_full_valid=0;return 0;
}
int switch_input13_bridge_init(struct switch_input13_bridge *s,const struct console_switch_ops *o,
 struct input13 *i){
 if(!s||!o||!i||!o->verify||!o->stop||!o->drain||!o->unbind||!o->program||!o->identity||!o->reset||!o->bind||!o->display)return -1;
 memset(s,0,sizeof(*s));s->inner=*o;s->input=i;
 s->wrapped.ctx=s;s->wrapped.verify=bridge_verify;s->wrapped.stop=bridge_stop;s->wrapped.drain=bridge_drain;
 s->wrapped.unbind=bridge_unbind;s->wrapped.program=bridge_program;s->wrapped.identity=bridge_identity;
 s->wrapped.reset=bridge_reset;s->wrapped.bind=bridge_bind;s->wrapped.display=bridge_display;return 0;
}
const struct console_switch_ops *switch_input13_bridge_ops(struct switch_input13_bridge *s){return s?&s->wrapped:0;}
int switch_input13_bridge_set_next_full(struct switch_input13_bridge*s,unsigned full){if(!s||!s->input||s->released||full>1)return -1;s->next_full=full;s->next_full_valid=1;return 0;}

