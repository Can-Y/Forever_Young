#include "gba_frontend_load.h"
#include "gba_rom_posix.h"
#include "gba_rom_stage.h"
#include "gba_save_policy_posix.h"
int gba_frontend_load(struct gba_frontend_loader *f,unsigned core,const char *name){
 struct gba_save_policy policy;
 int r;
 if(!f||core!=3||!name||!*name||!f->directory||!f->hw||!f->destination||!f->start_video||!f->bios_ready||!f->start_core)return -1;
 if(f->hw->quarantined)return -2;
 if(f->bios_ready(f->ctx)!=1)return -1;
 if(gba_save_policy_posix(f->directory,name,&policy))return -1;
 f->save_kind=policy.kind;f->save_bytes=policy.bytes;
 r=gba_rom_posix_load_v3(f->directory,name,f->hw,f->destination,f->rom_base,f->rom_window,
                        f->data_base,f->data_window,f->save_kind,f->save_bytes);
 if(r!=GBA_STAGE_OK){
  if(f->hw->quarantined||r==GBA_STAGE_UNSAFE||r==GBA_STAGE_UNKNOWN)return -2;
  return -1;
 }
 if(f->hw->quarantined)return -2;
 if(f->bios_ready(f->ctx)!=1||f->start_core(f->ctx)){f->hw->quarantined=1;return -2;}
 if(f->start_video(f->ctx)){f->hw->quarantined=1;return -2;}
 return 0;
}
