#include "gba_rom_stage.h"
static int command(struct gba_rom_stage *s,uint8_t op,uint32_t addr,uint32_t data) {
 uint32_t value=0;int r;
 if(s->lease(s->ctx)!=0)return GBA_STAGE_UNSAFE;
 r=s->exchange(s->ctx,op,addr,data,&value);
 if(r==2)return GBA_STAGE_UNKNOWN;
 if(s->lease(s->ctx)!=0)return GBA_STAGE_UNSAFE;
 return r==0?0:GBA_STAGE_FAILED;
}
int gba_rom_stage_load(struct gba_rom_stage *s,uint8_t *dst,uint32_t rb,uint32_t rw,uint32_t n,uint32_t db,uint32_t dw,unsigned save) {
 uint32_t offset,padded;int r;
 if(!s || !dst || !s->lease || !s->read_rom || !s->clean_rom || !s->exchange || s->quarantined ||
 !n || n>0x02000000u || rw<n || (rb|rw|db|dw)&7u || dw<0xc8000u ||
 (uint64_t)rb+rw>0xffffffffull || (uint64_t)db+dw>0xffffffffull ||
 !((uint64_t)rb+rw<=db || (uint64_t)db+dw<=rb) || save>65536 || (save && !s->restore_save))return GBA_STAGE_INVALID;
 padded=(n+7u)&~7u;if(rw<padded)return GBA_STAGE_INVALID;
 if(s->lease(s->ctx)!=0)return GBA_STAGE_UNSAFE;
 /* All commands after the first can leave partially configured core state. */
 s->quarantined=1;
 if((r=command(s,0x02,0,rb)) || (r=command(s,0x03,0,rw)) ||
    (r=command(s,0x02,1,db)) || (r=command(s,0x03,1,dw)) ||
    (r=command(s,0x17,0,n)) || (r=command(s,0x18,0,save?1:0)))return r;
 if(save && (r=command(s,0x19,0,save)))return r;
 if((r=command(s,0x04,0,0)))return r;
 for(offset=0;offset<n;) {
  size_t chunk=n-offset>4096u?4096u:n-offset;
  if(s->lease(s->ctx)!=0)return GBA_STAGE_UNSAFE;
  if(s->read_rom(s->ctx,offset,dst+offset,chunk)!=0)return GBA_STAGE_FAILED;
  offset+=(uint32_t)chunk;
 }
 if(s->lease(s->ctx)!=0)return GBA_STAGE_UNSAFE;
 while(offset<padded)dst[offset++]=0;
 if(s->clean_rom(s->ctx,dst,padded)!=0)return GBA_STAGE_FAILED;
 if(save && s->restore_save(s->ctx)!=0)return GBA_STAGE_FAILED;
 if((r=command(s,0x06,0,0)))return r;
 s->quarantined=0;return GBA_STAGE_OK;
}

int gba_rom_stage_bios(struct gba_rom_stage *s,const uint8_t *bios,size_t n) {
 uint32_t i,w;int r;
 if(!s || !bios || n!=16384 || !s->lease || !s->exchange || s->quarantined)return GBA_STAGE_INVALID;
 if(s->lease(s->ctx)!=0)return GBA_STAGE_UNSAFE;
 s->quarantined=1;
 if((r=command(s,0x10,0,0)))return r;
 for(i=0;i<16384;i+=4) {
  w=(uint32_t)bios[i]|((uint32_t)bios[i+1]<<8)|((uint32_t)bios[i+2]<<16)|((uint32_t)bios[i+3]<<24);
  if((r=command(s,0x11,i,w)))return r;
 }
 if((r=command(s,0x12,0,0)))return r;
 s->quarantined=0;return GBA_STAGE_OK;
}
