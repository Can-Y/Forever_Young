#include "nes_cart_linux.h"
#include <string.h>
#define EN (1u<<24)
#define WR (1u<<25)
#define PAUSE (1u<<26)
#define RESET (1u<<27)
#define PAUSED (1u<<9)
#define HELD (1u<<10)
#define DIRTY (1u<<11)
#define HIGH 0xfc000000u

static int bad(struct nes_cart_linux *c){c->uncertain=1;return 2;}
static int valid(struct nes_cart_linux *c){return c && !c->uncertain && !c->lease(c->ctx);}
static int access_state(struct nes_cart_linux *c){
 if(!c)return 1;
 if(c->uncertain)return 2;
 if(c->lease(c->ctx))return bad(c);
 return 0;
}
static int get(struct nes_cart_linux *c,unsigned off,unsigned *value){
 int rc=access_state(c);if(rc)return rc;
 if(c->read32(c->ctx,off,value))return bad(c);
 return 0;
}
static int put(struct nes_cart_linux *c,unsigned v){
 int rc=access_state(c);if(rc)return rc;
 if(c->write32(c->ctx,0,v))return bad(c);
 c->control=v;return 0;
}
static int wait_mask(struct nes_cart_linux *c,unsigned mask,unsigned expected){
 unsigned s,i;int rc;
 for(i=0;i<c->limit;i++){rc=get(c,8,&s);if(rc)return rc;if((s&mask)==expected)return 0;}
 return bad(c);
}
static int status(void *p,unsigned *v){return v?get(p,8,v):1;}
static int lease(void *p){struct nes_cart_linux *c=p;return !valid(c);}
static int paused_or_held(struct nes_cart_linux *c){
 unsigned s;int rc=get(c,8,&s);if(rc)return rc;
 return (s&(PAUSED|HELD))?0:1;
}
static int pause_core(void *p){
 struct nes_cart_linux *c=p;int rc;
 if(!valid(c))return c && c->uncertain?2:1;
 if(c->control&(RESET|EN|WR))return 1;
 rc=put(c,(c->control&HIGH)|PAUSE);if(rc)return rc;
 return wait_mask(c,PAUSED,PAUSED);
}
static int resume_core(void *p){
 struct nes_cart_linux *c=p;int rc;
 if(!valid(c))return c && c->uncertain?2:1;
 if(!(c->control&PAUSE) || (c->control&(RESET|EN|WR)))return 1;
 rc=put(c,c->control&~PAUSE);if(rc)return rc;
 return wait_mask(c,PAUSED,0);
}
static int read_byte(void *p,unsigned address,uint8_t *value){
 struct nes_cart_linux *c=p;unsigned s;int rc;
 if(!value || address<0xa000u || address>=0xc000u)return 1;
 rc=paused_or_held(c);if(rc)return rc;
 rc=put(c,(c->control&HIGH)|address|EN);if(rc)return rc;
 rc=get(c,8,&s);if(rc)return rc;
 rc=get(c,8,&s);if(rc)return rc;
 if(!(s&(PAUSED|HELD)))return bad(c);
 *value=(uint8_t)s;
 return put(c,c->control&HIGH);
}
static int pulse(struct nes_cart_linux *c,unsigned address,unsigned value){
 int rc=paused_or_held(c);if(rc)return rc;
 rc=put(c,(c->control&HIGH)|address|(value<<16)|EN|WR);if(rc)return rc;
 return put(c,c->control&HIGH);
}
static int write_byte(void *p,unsigned address,uint8_t value){
 if(address<0xa000u || address>=0xc000u)return 1;
 return pulse(p,address,value);
}
static int held(void *p,unsigned *v){unsigned s;int rc;if(!v)return 1;rc=get(p,8,&s);if(!rc)*v=!!(s&HELD);return rc;}
static int clear_dirty(void *p){
 struct nes_cart_linux *c=p;unsigned s,i;int rc;
 rc=pulse(c,0xfffeu,c->options|4u);if(rc)return rc;
 /* Core's slower clock must see clear asserted before it is deasserted. */
 for(i=0;i<16;i++){rc=get(c,8,&s);if(rc)return rc;}
 rc=wait_mask(c,DIRTY,0);if(rc)return rc;
 rc=pulse(c,0xfffeu,c->options);if(rc)return rc;
 for(i=0;i<16;i++){rc=get(c,8,&s);if(rc)return rc;}
 return 0;
}
int nes_cart_linux_attach_mode(struct nes_cart_linux *c,void *ctx,int (*own)(void *),
 nes_cart_read32 rd,nes_cart_write32 wr,unsigned chr,unsigned mirror,unsigned limit,
 enum nes_cart_gpio_mode mode){
 unsigned control,tri1,tri2;
 if(!c||!own||!rd||!wr||chr>1||mirror>1||!limit||
    (mode!=NES_CART_GPIO_CONFIGURABLE && mode!=NES_CART_GPIO_FIXED_OUTPUT_VERIFIED)||own(ctx))return -1;
 if(rd(ctx,0,&control)||rd(ctx,4,&tri1)||rd(ctx,12,&tri2)||
    (mode==NES_CART_GPIO_CONFIGURABLE && tri1!=0)||
    (mode==NES_CART_GPIO_FIXED_OUTPUT_VERIFIED && tri1!=0 && tri1!=0xffffffffu)||
    tri2!=0xffffffffu||(control&(EN|WR)))return -1;
 memset(c,0,sizeof(*c));c->ctx=ctx;c->lease=own;c->read32=rd;c->write32=wr;
 c->control=control;c->options=chr|(mirror<<1);c->limit=limit;return 0;
}
int nes_cart_linux_attach(struct nes_cart_linux *c,void *ctx,int (*own)(void *),
 nes_cart_read32 rd,nes_cart_write32 wr,unsigned chr,unsigned mirror,unsigned limit){
 return nes_cart_linux_attach_mode(c,ctx,own,rd,wr,chr,mirror,limit,NES_CART_GPIO_CONFIGURABLE);
}
void nes_cart_linux_save_ops(struct nes_cart_linux *c,struct nes_save_ops *o){
 if(!o)return;
 memset(o,0,sizeof(*o));o->ctx=c;o->lease=lease;o->status=status;o->pause=pause_core;
 o->read=read_byte;o->clear_dirty=clear_dirty;o->resume=resume_core;o->held=held;o->write=write_byte;
}
