#define NES_G08_EXACT 1
#define _POSIX_C_SOURCE 200809L
#include "nes_rom_stage.h"
#include "nrom_header.h"
#ifdef NES_G08_EXACT
#include "nes_g08.h"
#endif
#include <ctype.h>
#include <errno.h>
#include <fcntl.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>
static int name_valid(const char *name){
 size_t n=0,i;if(!name)return 0;while(name[n]&&n<=32)n++;
 if(n<5||n>32||name[n-4]!='.'||toupper((unsigned char)name[n-3])!='N'||toupper((unsigned char)name[n-2])!='E'||toupper((unsigned char)name[n-1])!='S')return 0;
 for(i=0;i<n;i++)if((unsigned char)name[i]<32||(unsigned char)name[i]>=127||name[i]=='/'||name[i]=='\\'||name[i]==':')return 0;
 return 1;
}
#include "rom_source.h"
void nes_rom_release(struct nes_rom_image *i){if(!i)return;free(i->prg);free(i->chr);memset(i,0,sizeof(*i));}
int nes_rom_stage(const char *directory,const char *name,struct nes_rom_image *out){
 struct nes_rom_image image={0};uint32_t total;uint8_t h[16];unsigned parsed[5];int fd=-1,rc=-1;
 if(!directory||!out||out->prg||out->chr||!name_valid(name))return -1;
 fd=rom_open(directory,name,16,UINT32_MAX,&total);
 if(fd<0 || rom_read_at(fd,total,0,h,sizeof h) || nrom_parse_header(h,parsed))goto done;
 if(total<16u+(uint64_t)parsed[0]+parsed[1])goto done;
 image.prg_size=parsed[0];image.chr_size=parsed[1]?parsed[1]:8192u;image.chr_ram=parsed[2];image.flags=parsed[3];image.mapper=parsed[4];
 image.prg=malloc(image.prg_size);image.chr=calloc(1,image.chr_size);if(!image.prg||!image.chr)goto done;
 if(rom_read_at(fd,total,16,image.prg,image.prg_size)||(parsed[1]&&rom_read_at(fd,total,16+image.prg_size,image.chr,parsed[1])))goto done;
#ifdef NES_G08_EXACT
 nes_g08_select(h,total,&image);
#endif
 *out=image;memset(&image,0,sizeof image);rc=0;
done:if(fd>=0)close(fd);nes_rom_release(&image);return rc;
}
