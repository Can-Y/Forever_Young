#include "nes_frontend_load.h"
#include <stdint.h>
int nes_frontend_load(struct nes_frontend_loader *l,unsigned core,const char *name){
 struct nes_rom_image image={0};uint8_t save[8192];const uint8_t *data=0;unsigned size=0;int rc;
 if(!l||!l->rom_directory||!l->commit_ops||!name||core!=1)return -1;
 if(nes_rom_stage(l->rom_directory,name,&image))return -1;
 if(image.flags&2u){
  if(!l->load_save||l->load_save(l->save_context,name,save,sizeof save)){nes_rom_release(&image);return -1;}
  data=save;size=sizeof save;
 }
 rc=nes_rom_commit(&image,data,size,l->commit_ops);
 nes_rom_release(&image);return rc;
}
