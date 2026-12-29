#include "gba_abi4_platform.h"
#include <string.h>
static int valid(struct gba_abi4_platform *p){if(!p||p->fault||!p->mailbox||p->mailbox->fault)return 0;
 if(p->lease(p->lease_ctx,p->generation)!=1){p->fault=1;return 0;}return 1;}
int gba_abi4_platform_init(struct gba_abi4_platform *p,struct gba_linux_mailbox *m,void *ctx,int (*lease)(void *,uint64_t),uint64_t generation){
 if(!p||!m||!lease||!generation||!m->dev.read||m->fault||lease(ctx,generation)!=1)return -1;
 memset(p,0,sizeof(*p));p->mailbox=m;p->lease_ctx=ctx;p->lease=lease;p->generation=generation;return 0;
}
int gba_abi4_platform_verify(struct gba_abi4_platform *p){int r;if(!valid(p)||p->verified)return -1;
 r=gba_identify_v4(&p->mailbox->exchange);if(r!=GBA_ID_OK||!valid(p)){p->fault=1;return -1;}p->verified=1;return 0;
}
int gba_abi4_platform_check(void *ctx){struct gba_abi4_platform *p=ctx;unsigned id,abi,hw;
 if(!valid(p)||!p->verified)return -1;
 if(p->mailbox->dev.read(p->mailbox->dev.context,0,&id)||p->mailbox->dev.read(p->mailbox->dev.context,4,&abi)||p->mailbox->dev.read(p->mailbox->dev.context,8,&hw)||!valid(p)){p->fault=1;return -1;}
 if(id!=0x47424120u||abi!=0x47420004u||hw){p->fault=1;return -1;}return 1;
}
static int state(struct gba_abi4_platform *p,uint32_t *v){if(gba_abi4_platform_check(p)!=1||gba_linux_mailbox_command(p->mailbox,0x15,0,0,v)||gba_abi4_platform_check(p)!=1){p->fault=1;return -1;}return 0;}
int gba_abi4_bios_ready(void *ctx){struct gba_abi4_platform *p=ctx;uint32_t s;if(!p||state(p,&s))return 0;return (s&0xccu)==4u;}
int gba_abi4_start_core(void *ctx){struct gba_abi4_platform *p=ctx;uint32_t v;
 if(!p||!gba_abi4_bios_ready(p))return -1;
 if(gba_linux_mailbox_command(p->mailbox,0x0a,0,0,&v)||state(p,&v)||(v&0xccu)!=0x0cu){p->fault=1;return -1;}return 0;
}
