#include "gba_scaler_status.h"
#include <string.h>
int gba_scaler_status_init(struct gba_scaler_status*s,volatile void*g,size_t size,void*ctx,int (*guard)(void *)){
 if(!s||!g||((uintptr_t)g&3u)||size<12||!guard||guard(ctx)!=1)return -1;
 memset(s,0,sizeof(*s));s->gpio=g;s->ctx=ctx;s->guard=guard;return 0;
}
int gba_scaler_status_ack(void*v,unsigned enabled,unsigned full){struct gba_scaler_status*s=v;uint32_t status;
 if(!s||s->fault||enabled>1||full>1||(!enabled&&full)||s->guard(s->ctx)!=1){if(s)s->fault=1;return -1;}
 __sync_synchronize();status=*(volatile uint32_t *)(s->gpio+8);__sync_synchronize();
 if(s->guard(s->ctx)!=1||(status&0xfffffff0u)!=0x47530000u){s->fault=1;return -1;}
 if(!(status&8u)||!(status&1u))return 0;
 return ((status>>1)&3u)==((enabled<<1)|full)?1:0;
}
