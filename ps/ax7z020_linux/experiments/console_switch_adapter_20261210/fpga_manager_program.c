#define _POSIX_C_SOURCE 200809L
#include "fpga_manager_program.h"
#include <errno.h>
#include <fcntl.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
static int valid_name(const char*s){size_t i;if(!s||!*s||!strcmp(s,".")||!strcmp(s,".."))return 0;
 for(i=0;s[i];i++)if(i>=200||(unsigned char)s[i]<33||s[i]=='/'||s[i]=='\\'||s[i]==':')return 0;
 return 1;}
static int read_attr(int dir,const char*name,char *buf,size_t size){int fd;ssize_t n;if(size<2)return -1;
 fd=openat(dir,name,O_RDONLY|O_CLOEXEC|O_NOFOLLOW);if(fd<0)return -1;n=read(fd,buf,size-1);if(close(fd)||n<=0||(size_t)n>=size-1)return -1;buf[n]=0;return 0;}
int fpga_manager_program_full(const char*path,const char*name,void*ctx,int (*lease)(void*),int (*trusted)(void*)){
 char buf[256],line[202],*end;unsigned long flags;int dir=-1,fd=-1;ssize_t n;size_t len;int rc=-1;
 if(!path||!valid_name(name)||!lease||!trusted||lease(ctx)!=1||trusted(ctx)!=1)return -1;
 dir=open(path,O_RDONLY|O_DIRECTORY|O_CLOEXEC);if(dir<0)goto out;
 if(read_attr(dir,"flags",buf,sizeof buf))goto out;
 errno=0;flags=strtoul(buf,&end,0);if(end==buf||errno)goto out;
 while(*end==' '||*end=='\t'||*end=='\r'||*end=='\n')end++;
 if(*end||flags!=0||lease(ctx)!=1||trusted(ctx)!=1)goto out;
 fd=openat(dir,"firmware",O_WRONLY|O_CLOEXEC|O_NOFOLLOW);if(fd<0)goto out;
 if(lease(ctx)!=1||trusted(ctx)!=1)goto out;
 len=strlen(name);memcpy(line,name,len);line[len++]='\n';
 /* One write only. Even EINTR may have triggered a configuration request. */
 rc=-2;n=write(fd,line,len);if(n!=(ssize_t)len)goto out;
 if(close(fd)){fd=-1;goto out;}fd=-1;
 if(lease(ctx)!=1||read_attr(dir,"state",buf,sizeof buf))goto out;
 if(strcmp(buf,"operating\n")&&strcmp(buf,"operating"))goto out;
 if(lease(ctx)!=1)goto out;
 rc=0;
out:if(fd>=0&&close(fd)&&rc==0)rc=-2;if(dir>=0&&close(dir)&&rc==0)rc=-2;return rc;
}
