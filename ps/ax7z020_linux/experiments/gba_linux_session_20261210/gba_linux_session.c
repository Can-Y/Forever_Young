#include "gba_linux_session.h"
int gba_linux_session_start(struct gba_linux_session *s,const char *name){
 struct gba_rom_stage *hw;int r;
 if(!s||!s->frontend||!(hw=s->frontend->hw)||!name||!*name||!s->bios_directory||!s->bios_name||!s->bios_buffer||s->bios_capacity<16384||!s->identity_and_lease)return -1;
 if(hw->quarantined)return -2;
 r=s->identity_and_lease(s->ctx);if(r<0){hw->quarantined=1;return -2;}if(r!=1)return -1;
 r=gba_bios_posix_load(s->bios_directory,s->bios_name,hw,s->bios_buffer,s->bios_capacity);
 if(r){if(hw->quarantined||r==GBA_STAGE_UNSAFE||r==GBA_STAGE_UNKNOWN){hw->quarantined=1;return -2;}return -1;}
 if(s->identity_and_lease(s->ctx)!=1){hw->quarantined=1;return -2;}
 r=gba_frontend_load(s->frontend,3,name);
 if(r||s->identity_and_lease(s->ctx)!=1){hw->quarantined=1;return -2;}
 return 0;
}
