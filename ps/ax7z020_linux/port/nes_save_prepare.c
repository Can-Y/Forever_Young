#define _POSIX_C_SOURCE 200809L
#include "nes_save_prepare.h"
#include "save_posix.h"
#include <ctype.h>
#include <errno.h>
#include <fcntl.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>
int nes_save_prepare(void *ctx,const char *rom,unsigned char *out,unsigned size){
 struct nes_save_directory *s=ctx;char name[33],backup[33],temp[33];size_t i,n=0;int rc,fd;struct stat st;
 if(!s||!s->directory||!rom||!out||size!=8192)return -1;
 while(n<=32&&rom[n])n++;
 if(n<5||n>32||rom[n-4]!='.'||toupper((unsigned char)rom[n-3])!='N'||toupper((unsigned char)rom[n-2])!='E'||toupper((unsigned char)rom[n-1])!='S')return -1;
 for(i=0;i<n;i++)if((unsigned char)rom[i]<32||(unsigned char)rom[i]>=127||rom[i]=='/'||rom[i]=='\\'||rom[i]==':')return -1;
 memcpy(name,rom,n-4);memcpy(name+n-4,".SAV",5);
 memcpy(backup,name,n+1);memcpy(temp,name,n+1);memcpy(backup+n-4,".BAK",5);memcpy(temp+n-4,".TMP",5);
 rc=save_posix_load(s->directory,name,out,size);if(rc<=0)return rc;
 rc=save_posix_load(s->directory,backup,out,size);if(rc<=0)return rc;
 fd=open(s->directory,O_RDONLY|O_DIRECTORY|O_CLOEXEC|O_NOFOLLOW);if(fd<0)return -1;
 rc=fstatat(fd,temp,&st,AT_SYMLINK_NOFOLLOW);if(rc==0||errno!=ENOENT){close(fd);return -1;}
 if(close(fd))return -1;
 memset(out,0,size);return 0;
}
