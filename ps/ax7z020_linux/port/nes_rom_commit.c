#include "nes_rom_commit.h"
int nes_rom_commit(const struct nes_rom_image *i,const uint8_t *save,unsigned n,const struct nes_rom_commit_ops *o){
 static const uint8_t zero_sram[8192]={0};
 if(!i||!o||!i->prg||!i->chr||i->prg_size<16384||i->prg_size>524288||i->chr_size<8192||i->chr_size>262144||i->chr_ram>1||i->flags>3||
    (i->prg_size&(i->prg_size-1))||(i->chr_size&(i->chr_size-1))||(i->chr_ram&&i->chr_size!=8192)||
    !o->preflight||!o->hold||!o->options||!o->mapper||!o->prg||!o->chr||!o->sram||!o->publish||!o->release)return -1;
 if(i->flags&2u){if(!save||n!=sizeof zero_sram)return -1;}
 else {if(save||n)return -1;save=zero_sram;n=sizeof zero_sram;}
 if(o->preflight(o->ctx,i))return -1;
 if(o->hold(o->ctx))return -2;
 if(o->options(o->ctx,i->chr_ram,i->flags)||o->mapper(o->ctx,i->mapper,i->prg_size,i->chr_size)||
    o->prg(o->ctx,i->prg,i->prg_size)||o->chr(o->ctx,i->chr,i->chr_size,i->chr_ram)||
    o->sram(o->ctx,save,n)||o->publish(o->ctx)||o->release(o->ctx))return -2;
 return 0;
}
