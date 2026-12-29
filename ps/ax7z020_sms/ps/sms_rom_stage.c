#include "sms_rom_stage.h"

int sms_rom_stage(const sms_rom_stage_ops *o, uint32_t file_bytes,
                  int mode, void *buffer, size_t capacity, uint32_t ddr_base,
                  uint32_t *image_bytes, uint32_t *rom_mask)
{
 uint32_t header=(file_bytes%1024u==512u)?512u:0u;
 if(image_bytes)*image_bytes=0;
 if(rom_mask)*rom_mask=0;
 if(mode<SEGA_SMS || mode>SEGA_SG1000 || file_bytes<header+8192u ||
    (file_bytes-header)%1024u)return -1;
 return rom_window_stage(o,header,file_bytes-header,mode,buffer,capacity,ddr_base,image_bytes,rom_mask);
}
