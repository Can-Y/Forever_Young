#include "gba_linux_mailbox.h"
#include <string.h>
static int live(struct gba_linux_mailbox *b){if(!b||b->fault)return 0;if(b->lease(b->lease_ctx)){b->fault=1;return 0;}return 1;}
static int read_allowed(unsigned o){switch(o){case 0:case 4:case 8:case 0x0c:case 0x30:case 0x34:case 0x50:case 0x54:return 1;default:return 0;}}
static int write_allowed(unsigned o){switch(o){case 0x20:case 0x24:case 0x28:case 0x2c:case 0x30:case 0x3c:return 1;default:return 0;}}
static int rd(void *ctx,unsigned o,unsigned *v){struct gba_linux_mailbox *b=ctx;
 if(!live(b))return -1;
 if(!v||(o&3u)||o>b->size-4u||!read_allowed(o)){b->fault=1;return -1;}
 __sync_synchronize();*v=*(volatile uint32_t *)(b->base+o);__sync_synchronize();return live(b)?0:-1;
}
static int wr(void *ctx,unsigned o,unsigned v){struct gba_linux_mailbox *b=ctx;
 if(!live(b))return -1;
 if((o&3u)||o>b->size-4u||!write_allowed(o)){b->fault=1;return -1;}
 __sync_synchronize();*(volatile uint32_t *)(b->base+o)=v;__sync_synchronize();return live(b)?0:-1;
}
int gba_linux_mailbox_init(struct gba_linux_mailbox *b,volatile void *base,size_t size,void *ctx,int (*lease)(void *),uint32_t (*now)(void *),void *clock_ctx,uint32_t timeout,unsigned polls){
 if(!b||!base||((uintptr_t)base&3u)||size<0x58u||!lease||!now||!timeout||timeout>=0x80000000u||!polls||lease(ctx))return -1;
 memset(b,0,sizeof(*b));b->base=base;b->size=size;b->lease_ctx=ctx;b->lease=lease;
 dfx_cmd_init(&b->dev,b,rd,wr);b->exchange.device=&b->dev;b->exchange.now=now;b->exchange.clock_context=clock_ctx;b->exchange.timeout_ticks=timeout;b->exchange.max_polls=polls;return 0;
}
int gba_linux_mailbox_command(void *ctx,uint8_t op,uint32_t addr,uint32_t data,uint32_t *out){struct gba_linux_mailbox *b=ctx;int r;
 if(!b||!out||!live(b))return 2;
 r=gba_dfx_exchange_command_addr(&b->exchange,op,addr,data,out);
 if(b->fault||!live(b)||r==2){b->fault=1;return 2;}return r;
}
