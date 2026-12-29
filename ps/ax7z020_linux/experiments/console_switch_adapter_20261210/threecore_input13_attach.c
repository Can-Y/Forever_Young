#include "threecore_input13_attach.h"
int threecore_input13_attach(struct threecore_switch_linux*s,struct switch_input13_bridge*b,struct input13*i){
 const struct console_switch_ops *ops;
 if(!s||!b||!i||s->adapter.busy||s->adapter.quarantined||s->manager.active)return -1;
 if(switch_input13_bridge_init(b,&s->router.wrapped,i))return -1;
 ops=switch_input13_bridge_ops(b);if(!ops)return -1;s->adapter.ops=*ops;return 0;
}
int threecore_input13_select(struct threecore_switch_linux*s,struct switch_input13_bridge*b,unsigned old,unsigned next,unsigned full){
 if(!s||!b)return -1;
 if(s->adapter.busy||s->adapter.quarantined)return -2;
 if(s->adapter.ops.ctx!=b||switch_input13_bridge_set_next_full(b,full))return -1;
 return threecore_switch_linux_select(s,old,next);
}
