#define _POSIX_C_SOURCE 200809L
#include "snes_rom_posix.h"
#include "rom_source.h"
#include <errno.h>
#include <fcntl.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

static int owned(const struct snes_rom_ops *o,void *rom,size_t cap,uint32_t phys,uint32_t wram)
{ return o->safe(o->ctx)==1 && o->address_valid(o->ctx,rom,cap,phys,wram)==1; }
static int issue(struct snes_rom_loader *p,const struct snes_rom_ops *o,uint8_t op,
                 uint32_t a,uint32_t d,void *rom,size_t cap,uint32_t phys,uint32_t wram)
{
 int r;
 if(!owned(o,rom,cap,phys,wram)){p->quarantined=1;return -2;}
 r=o->command(o->ctx,op,a,d);
 if(!owned(o,rom,cap,phys,wram)|| (r!=0 && r!=1)){p->quarantined=1;return -2;}
 return r ? -1 : 0;
}
int snes_rom_load_posix(struct snes_rom_loader *p,const struct snes_rom_ops *o,
                        const char *dir,const char *name,uint8_t *rom,size_t cap,
                        uint32_t phys,uint32_t wram,snes_profile *accepted)
{
 snes_profile profile; uint8_t *buf=NULL;uint32_t off=0,total;
 int fd=-1,r=-1;
 if(accepted)memset(accepted,0,sizeof(*accepted));
 if(!p||!o||!dir||!name||!*name||!rom||!accepted||!o->safe||!o->clean||
    !o->empty_sram||!o->command||!o->address_valid||strchr(name,'/')||
    strchr(name,'\\')||strchr(name,':')||!strcmp(name,".")||!strcmp(name,".."))return -1;
 if(p->quarantined)return -2;
 if(cap!=0x800000u||!owned(o,rom,cap,phys,wram))return -1;
 fd=rom_open(dir,name,0x8000,0x800200,&total);
 if(fd<0)goto done;
 buf=malloc(total);if(!buf)goto done;
 while(off<total){
  if(!owned(o,rom,cap,phys,wram)){p->quarantined=1;r=-2;goto done;}
  uint32_t n=total-off>65536?65536:total-off;
  if(rom_read_at(fd,total,off,buf+off,n))goto done;
  off+=n;
 }
 if(!owned(o,rom,cap,phys,wram)){p->quarantined=1;r=-2;goto done;}
 if(!snes_profile_parse_image(buf,total,&profile))goto done;
 r=issue(p,o,0x31,0,0,rom,cap,phys,wram);if(r)goto done;
 if(!snes_profile_fill_rom_window(buf,total,&profile,rom,cap)){r=-1;goto done;}
 if(!owned(o,rom,cap,phys,wram)){p->quarantined=1;r=-2;goto done;}
 r=o->clean(o->ctx,rom,cap);
 if(!owned(o,rom,cap,phys,wram)){p->quarantined=1;r=-2;goto done;}
 if(r){r=-1;goto done;}
 r=issue(p,o,2,0,phys,rom,cap,phys,wram);if(r)goto done;
 r=issue(p,o,2,1,wram,rom,cap,phys,wram);if(r)goto done;
 r=issue(p,o,3,0,0x800000u,rom,cap,phys,wram);if(r)goto done;
 r=issue(p,o,3,1,0x20000u,rom,cap,phys,wram);if(r)goto done;
 r=o->empty_sram(o->ctx);
 if(!owned(o,rom,cap,phys,wram)||(r!=0&&r!=1)){p->quarantined=1;r=-2;goto done;}
 if(r){r=-1;goto done;}
 r=issue(p,o,0x30,profile.region,profile.mapper,rom,cap,phys,wram);if(r)goto done;
 r=issue(p,o,0x0a,0,0,rom,cap,phys,wram);if(r)goto done;
 *accepted=profile;
done:
 if(fd>=0)close(fd);
 free(buf);
 return r;
}
