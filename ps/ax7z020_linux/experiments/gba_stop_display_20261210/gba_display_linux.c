#include "gba_display_linux.h"
#include <string.h>
static int live(void*v){struct gba_display_linux*d=v;uint32_t s;
 if(!d||d->fault)return 0;
 if(d->guard(d->guard_ctx)!=1||d->clock_ok(d->guard_ctx)!=1){d->fault=1;return 0;}
 __sync_synchronize();s=*(volatile uint32_t *)(d->mb+0x38);__sync_synchronize();
 if((s&3u)!=2u){d->fault=1;return 0;}return 1;
}
static int rd(void*v,unsigned o,uint32_t*out){struct gba_display_linux*d=v;
 if(!live(d)||!out||(o!=0&&o!=4)){if(d)d->fault=1;return -1;}
 __sync_synchronize();*out=*(volatile uint32_t *)(d->dma+o);__sync_synchronize();return live(d)?0:-1;
}
static int wr(void*v,unsigned o,uint32_t x){struct gba_display_linux*d=v;
 if(!live(d)||o!=0){if(d)d->fault=1;return -1;}
 __sync_synchronize();*(volatile uint32_t *)(d->dma+o)=x;__sync_synchronize();return live(d)?0:-1;
}
static int mrd(void*v,unsigned o,unsigned*out){struct gba_display_linux*d=v;
 if(!live(d)||!out||(o!=0x30&&o!=0x34&&o!=0x50&&o!=0x54)){if(d)d->fault=1;return -1;}
 __sync_synchronize();*out=*(volatile uint32_t *)(d->mb+o);__sync_synchronize();return live(d)?0:-1;
}
static int mwr(void*v,unsigned o,unsigned x){struct gba_display_linux*d=v;
 if(!live(d)||(o!=0x20&&o!=0x24&&o!=0x28&&o!=0x2c&&o!=0x30&&o!=0x3c)){if(d)d->fault=1;return -1;}
 __sync_synchronize();*(volatile uint32_t *)(d->mb+o)=x;__sync_synchronize();return live(d)?0:-1;
}
static int fence(void*v,unsigned op,uint32_t frame){struct gba_display_linux*d=v;
 if(!live(d))return -1;
 if(op==1)return gb_mm2s_mailbox_prepare(&d->mailbox,frame);
 if(op==2)return gb_mm2s_mailbox_retire(&d->mailbox,frame);
 d->fault=1;return -1;
}
static int held(void*v){return fence(v,2,0x0e840000u);}
int gba_display_linux_init(struct gba_display_linux*d,volatile void*dma,size_t ds,volatile void*mb,size_t ms,void*ctx,int (*guard)(void*),int (*clock_ok)(void*),uint64_t now,uint64_t timeout){struct gba_display_drain_ops o;
 if(!d||!dma||!mb||((uintptr_t)dma&3u)||((uintptr_t)mb&3u)||ds<8||ms<0x58||!guard||!clock_ok||guard(ctx)!=1||clock_ok(ctx)!=1)return -1;
 memset(d,0,sizeof(*d));d->dma=dma;d->mb=mb;d->dma_size=ds;d->mb_size=ms;d->guard_ctx=ctx;d->guard=guard;d->clock_ok=clock_ok;
 if(!live(d))return -1;
 dfx_cmd_init(&d->dev,d,mrd,mwr);
 if(gb_mm2s_mailbox_init(&d->mailbox,&d->dev,0x0e800000u,0x0e840000u))return -1;
 o=(struct gba_display_drain_ops){d,rd,wr,fence,live,held};return gba_display_drain_init(&d->drain,&o,now,timeout);
}
int gba_display_linux_step(struct gba_display_linux*d,uint64_t now){if(!d)return -1;return gba_display_drain_step(&d->drain,now);}
