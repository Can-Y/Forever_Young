#define _POSIX_C_SOURCE 200809L
#include "gba_bios_posix.h"
#include <errno.h>
#include <fcntl.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>
static int name_ok(const char *s){size_t i;if(!s||!*s||!strcmp(s,".")||!strcmp(s,".."))return 0;
 for(i=0;s[i];i++)if(i>=255||(unsigned char)s[i]<32||s[i]=='/'||s[i]=='\\'||s[i]==':')return 0;
 return 1;}
int gba_bios_posix_load(const char *dir,const char *name,struct gba_rom_stage *hw,uint8_t *buf,size_t cap){
 int d=-1,fd=-1,rc=GBA_STAGE_FAILED;struct stat before,after;size_t pos=0;
 if(!dir||!name_ok(name)||!hw||!buf||cap<16384||!hw->lease||!hw->exchange||hw->quarantined)return GBA_STAGE_INVALID;
 if(hw->lease(hw->ctx))return GBA_STAGE_UNSAFE;
 d=open(dir,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);if(d<0)goto done;
 fd=openat(d,name,O_RDONLY|O_NOFOLLOW|O_CLOEXEC);if(fd<0)goto done;
 if(fstat(fd,&before)||!S_ISREG(before.st_mode)||before.st_size!=16384)goto done;
 while(pos<16384){ssize_t n;if(hw->lease(hw->ctx)){rc=GBA_STAGE_UNSAFE;goto done;}
  n=read(fd,buf+pos,16384-pos);if(n<0&&errno==EINTR)continue;if(n<=0)goto done;pos+=(size_t)n;}
 if(fstat(fd,&after)||before.st_size!=after.st_size||before.st_mtim.tv_sec!=after.st_mtim.tv_sec||before.st_mtim.tv_nsec!=after.st_mtim.tv_nsec)goto done;
 if(close(fd)){fd=-1;goto done;}fd=-1;
 if(hw->lease(hw->ctx)){rc=GBA_STAGE_UNSAFE;goto done;}
 rc=gba_rom_stage_bios(hw,buf,16384);
 done: if(fd>=0)(void)close(fd);if(d>=0)(void)close(d);return rc;
}
