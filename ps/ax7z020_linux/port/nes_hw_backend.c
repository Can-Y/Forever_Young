#include "nes_hw_backend.h"
#include <string.h>
#define PRG_BASE 0x08000000u
#define CHR_BASE 0x08100000u
#define CHR_OFFSET 0x100000u
#define HELD (1u<<10)
#define RESET (1u<<27)
static int ok(struct nes_hw_backend *b){return b&&b->cart&&!b->permit(b->permit_ctx)&&(b->cart->control&RESET)&&(b->cart->read(b->cart->ctx)&HELD);}
static int pre(void *p,const struct nes_rom_image *i){struct nes_hw_backend *b=p;(void)i;return ok(b)?0:-1;}
static int hold(void *p){return ok(p)?0:-1;}
static int options(void *p,unsigned chr,unsigned flags){struct nes_hw_backend *b=p;if(!ok(b))return -1;return cart_gpio_set_options(b->cart,chr,flags&1u,1)||cart_gpio_set_options(b->cart,chr,flags&1u,0)?-1:0;}
static int mapper(void *p,unsigned m,unsigned prg,unsigned chr){struct nes_hw_backend *b=p;return !ok(b)||cart_gpio_set_mapper(b->cart,m,prg,chr)?-1:0;}
static int copy(struct nes_hw_backend *b,size_t off,const uint8_t *src,unsigned n){unsigned i;if(!ok(b)||!src||off>b->size||n>b->size-off)return -1;for(i=0;i<n;i++)b->ddr[off+i]=src[i];__sync_synchronize();for(i=0;i<n;i++)if(b->ddr[off+i]!=src[i])return -1;return ok(b)?0:-1;}
static int prg(void *p,const uint8_t *d,unsigned n){return copy(p,0,d,n);}
static int chr(void *p,const uint8_t *d,unsigned n,unsigned ram){struct nes_hw_backend *b=p;unsigned i;if(!ram)return copy(b,CHR_OFFSET,d,n);if(!ok(b)||!d||n!=8192||cart_gpio_set_page(b->cart,0,0))return -1;for(i=0;i<n;i++)if(!ok(b)||cart_gpio_write(b->cart,(uint16_t)(0x8000u+i),d[i]))return -1;return 0;}
static int sram(void *p,const uint8_t *d,unsigned n){struct nes_hw_backend *b=p;unsigned i;if(!ok(b)||!d||n!=8192)return -1;for(i=0;i<n;i++)if(!ok(b)||cart_gpio_write(b->cart,(uint16_t)(0xa000u+i),d[i]))return -1;return 0;}
static int publish(void *p){struct nes_hw_backend *b=p;return !ok(b)||cart_gpio_set_ddr_bases(b->cart,PRG_BASE,CHR_BASE)?-1:0;}
static int release(void *p){struct nes_hw_backend *b=p;return !ok(b)||b->start(b->start_ctx)?-1:0;}
int nes_hw_backend_init(struct nes_hw_backend *b,cart_gpio *g,volatile unsigned char *ddr,size_t n,int (*permit)(void *),void *pc,int (*start)(void *),void *sc){if(!b||!g||!g->read||!g->write||!ddr||n<0x140000u||!permit||!start)return -1;*b=(struct nes_hw_backend){g,ddr,n,permit,pc,start,sc};return 0;}
void nes_hw_backend_ops(struct nes_hw_backend *b,struct nes_rom_commit_ops *o){if(!o)return;memset(o,0,sizeof *o);if(!b)return;*o=(struct nes_rom_commit_ops){b,pre,hold,options,mapper,prg,chr,sram,publish,release};}
