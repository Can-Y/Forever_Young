#include "cart_gpio.h"
#include "nrom_header.h"
#define CART_EN (1u<<24)
#define CART_WR (1u<<25)
#define CART_PAUSE (1u<<26)
#define CART_RESET (1u<<27)
#define CART_HELD ((1u<<9)|(1u<<10))
void cart_gpio_init(cart_gpio *g, void *ctx, cart_read_fn read, cart_write_fn write) {
    g->ctx=ctx;g->read=read;g->write=write;g->control=0;g->write(g->ctx,g->control);
}
int cart_gpio_pause(cart_gpio *g, unsigned timeout) {
    g->control|=CART_PAUSE;g->write(g->ctx,g->control);
    while(timeout--) if(g->read(g->ctx)&CART_HELD) return 0;
    g->control&=~CART_PAUSE;g->write(g->ctx,g->control);return -1;
}
void cart_gpio_resume(cart_gpio *g) {g->control&=~CART_PAUSE;g->write(g->ctx,g->control);}
int cart_gpio_hold_reset(cart_gpio *g, unsigned timeout) {
    g->control|=CART_RESET;g->write(g->ctx,g->control);
    while(timeout--) if(g->read(g->ctx)&(1u<<10)) return 0;
    g->control&=~CART_RESET;g->write(g->ctx,g->control);return -1;
}
void cart_gpio_release_reset(cart_gpio *g) {g->control&=~CART_RESET;g->write(g->ctx,g->control);}
void cart_gpio_set_display(cart_gpio *g,unsigned menu,unsigned capture) {
    g->control=(g->control & ~0x90000000u) | (menu ? 0x80000000u : 0u) | (capture ? 0x10000000u : 0u);
    g->write(g->ctx,g->control);
}
void cart_gpio_set_scaler(cart_gpio *g,unsigned enabled) {
    g->control=(g->control & ~0x40000000u) | (enabled ? 0x40000000u : 0u);
    g->write(g->ctx,g->control);
}
static int cart_gpio_pulse(cart_gpio *g,uint16_t address,uint8_t value) {
    if(!(g->read(g->ctx)&CART_HELD)) return -1;
    g->control=(g->control&0xfc000000u)|address|((uint32_t)value<<16)|CART_EN|CART_WR;
    g->write(g->ctx,g->control);g->control&=~(CART_EN|CART_WR);g->write(g->ctx,g->control);return 0;
}
int cart_gpio_write(cart_gpio *g,uint16_t address,uint8_t value) {
    if(address>=0xc000u) return -1;
    return cart_gpio_pulse(g,address,value);
}
int cart_gpio_read(cart_gpio *g,uint16_t address,uint8_t *value) {
    if(!value || address>=0xc000u || !(g->read(g->ctx)&CART_HELD)) return -1;
    g->control=(g->control&0xfc000000u)|address|CART_EN;
    g->write(g->ctx,g->control);(void)g->read(g->ctx);*value=(uint8_t)g->read(g->ctx);
    g->control&=~CART_EN;g->write(g->ctx,g->control);return 0;
}
int cart_gpio_set_page(cart_gpio *g,unsigned prg,unsigned chr) {
    if(prg>7 || chr>15) return -1;
    return cart_gpio_pulse(g,0xfffd,(uint8_t)(prg|(chr<<3)));
}
int cart_gpio_set_options(cart_gpio *g,unsigned chr_ram,unsigned mirror,unsigned clear) {
    unsigned i;
    int result=cart_gpio_pulse(g,0xfffe,(uint8_t)((chr_ram?1:0)|(mirror?2:0)|(clear?4:0)));
    /* The dirty-clear flag crosses into the slower NES clock domain. Keep it
     * asserted for at least 16 host bus reads before the next options write. */
    if(!result && clear) for(i=0;i<16;i++) (void)g->read(g->ctx);
    return result;
}
int cart_gpio_set_mapper(cart_gpio *g,unsigned mapper,unsigned prg,unsigned chr) {
    unsigned p=0,c=0,pal=(mapper & NROM_TIMING_PAL)!=0,dendy=(mapper & NROM_TIMING_DENDY)!=0,conflict=(mapper & NROM_BUS_CONFLICT)!=0;
    unsigned fixed=(mapper & NROM_MAPPER206_FIXED_PRG)!=0;
    mapper &= ~(NROM_TIMING_PAL|NROM_TIMING_DENDY|NROM_BUS_CONFLICT|NROM_MAPPER206_FIXED_PRG);
    if(pal && dendy)return -1;
#ifdef CART_DDR
    if(mapper>255u || (fixed && mapper!=206u))return -1;
#else
    if(mapper>127u || fixed)return -1;
#endif
    if(conflict && mapper!=2u && mapper!=7u && mapper!=11u)return -1;
    if(mapper>255 || prg<16384 || chr<8192 || (prg&(prg-1)) || (chr&(chr-1))) return -1;
    while(prg>16384) {prg>>=1;p++;}
    while(chr>8192) {chr>>=1;c++;}
#ifdef CART_DDR
    if(p>5 || c>5) return -1;
#else
    if(p>4 || c>4) return -1;
#endif
#ifdef CART_DDR
    if(cart_gpio_pulse(g,0xfffa,(uint8_t)((dendy?1u:0u)|(fixed?2u:0u))))return -1;
    if(cart_gpio_pulse(g,0xfffc,(uint8_t)mapper)) return -1;
#else
    if(cart_gpio_pulse(g,0xfffc,(uint8_t)(mapper|(dendy?0x80u:0u)))) return -1;
#endif
    return cart_gpio_pulse(g,0xfffb,(uint8_t)(p|(c<<3)|(conflict?0x40u:0u)|(pal?0x80u:0u)));
}
int cart_gpio_set_ddr_bases(cart_gpio *g,uint32_t prg_base,uint32_t chr_base) {
    unsigned i;
    if(((prg_base|chr_base)&31u) || !(g->read(g->ctx)&(1u<<10)))return -1;
    for(i=0;i<4;i++)if(cart_gpio_pulse(g,(uint16_t)(0xfff0u+i),(uint8_t)(prg_base>>(i*8))))return -1;
    for(i=0;i<4;i++)if(cart_gpio_pulse(g,(uint16_t)(0xfff4u+i),(uint8_t)(chr_base>>(i*8))))return -1;
    /* Keep reset asserted while the completed multi-byte addresses cross into
     * the slower core clock domain. */
    for(i=0;i<32;i++)(void)g->read(g->ctx);
    return 0;
}
