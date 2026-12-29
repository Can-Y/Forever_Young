#include "gba_rom_stage_v3.h"
static int command(struct gba_rom_stage *s,uint8_t op,uint32_t a,uint32_t d){uint32_t value=0;int r;
 if(s->lease(s->ctx))return GBA_STAGE_UNSAFE;
 r=s->exchange(s->ctx,op,a,d,&value);
 if(r==2)return GBA_STAGE_UNKNOWN;
 if(s->lease(s->ctx))return GBA_STAGE_UNSAFE;
 return r?GBA_STAGE_FAILED:0;
}
static int valid_save(unsigned k,unsigned n){
 return (k==0&&n==0)||(k==1&&(n==32768u||n==65536u))||
        (k==2&&(n==512u||n==8192u))||(k==3&&(n==65536u||n==131072u));
}
int gba_rom_stage_load_v3(struct gba_rom_stage *s,uint8_t *dst,uint32_t rb,uint32_t rw,
 uint32_t n,uint32_t db,uint32_t dw,unsigned kind,unsigned save){
 uint32_t offset,padded;int r;
 if(!s||!dst||!s->lease||!s->read_rom||!s->clean_rom||!s->exchange||s->quarantined||
    !n||n>0x02000000u||rw<n||((rb|rw|db|dw)&7u)||dw<0xc8000u||
    (uint64_t)rb+rw>0xffffffffull||(uint64_t)db+dw>0xffffffffull||
    !((uint64_t)rb+rw<=db||(uint64_t)db+dw<=rb)||!valid_save(kind,save)||
    (save&&!s->restore_save))return GBA_STAGE_INVALID;
 padded=(n+7u)&~7u;if(rw<padded)return GBA_STAGE_INVALID;
 if(s->lease(s->ctx))return GBA_STAGE_UNSAFE;
 s->quarantined=1;
 if((r=command(s,0x02,0,rb))||(r=command(s,0x03,0,rw))||
    (r=command(s,0x02,1,db))||(r=command(s,0x03,1,dw))||
    (r=command(s,0x17,0,n))||(r=command(s,0x18,0,kind)))return r;
 if(save&&(r=command(s,0x19,0,save)))return r;
 if((r=command(s,0x04,0,0)))return r;
 for(offset=0;offset<n;){size_t count=n-offset>4096u?4096u:n-offset;
  if(s->lease(s->ctx))return GBA_STAGE_UNSAFE;
  if(s->read_rom(s->ctx,offset,dst+offset,count))return GBA_STAGE_FAILED;
  offset+=(uint32_t)count;
 }
 if(s->lease(s->ctx))return GBA_STAGE_UNSAFE;
 while(offset<padded)dst[offset++]=0;
 if(s->clean_rom(s->ctx,dst,padded))return GBA_STAGE_FAILED;
 if(save&&s->restore_save(s->ctx))return GBA_STAGE_FAILED;
 if((r=command(s,0x06,0,0)))return r;
 s->quarantined=0;return GBA_STAGE_OK;
}
