#define _POSIX_C_SOURCE 200809L
#include "core_stage_bin_posix.h"
#include "save_posix.h"
#include "fw_sha256.h"
#include <errno.h>
#include <fcntl.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>
enum { PAYLOAD=4045564, SYNC_OFFSET=0x30 };
static int valid(const char*s){size_t i;if(!s||!*s||!strcmp(s,".")||!strcmp(s,".."))return 0;
 for(i=0;s[i];i++)if(i>=200||(unsigned char)s[i]<33||s[i]=='/'||s[i]=='\\'||s[i]==':')return 0;
 return 1;}
int core_stage_bin_posix(const char*source,const char*name,const char*dest,const char*out,const uint8_t digest[32],void*ctx,int (*lease)(void*)){
 int dir=-1,fd=-1,result=-1;struct stat st;uint8_t *buf=0,actual[32];size_t pos=0;fw_sha256 hash;
 if(!source||!valid(name)||!dest||!valid(out)||!digest||!lease||lease(ctx)!=1)return -1;
 dir=open(source,O_RDONLY|O_DIRECTORY|O_CLOEXEC|O_NOFOLLOW);if(dir<0)goto done;
 fd=openat(dir,name,O_RDONLY|O_CLOEXEC|O_NOFOLLOW);if(fd<0||fstat(fd,&st)||!S_ISREG(st.st_mode)||st.st_size!=PAYLOAD)goto done;
 buf=malloc(PAYLOAD);if(!buf)goto done;
 while(pos<PAYLOAD){ssize_t n;if(lease(ctx)!=1)goto done;n=read(fd,buf+pos,PAYLOAD-pos);if(n<0&&errno==EINTR)continue;if(n<=0)goto done;pos+=(size_t)n;}
 if(memcmp(buf+SYNC_OFFSET,"\x66\x55\x99\xaa",4))goto done;
 fw_sha256_init(&hash);fw_sha256_update(&hash,buf,PAYLOAD);fw_sha256_finish(&hash,actual);
 if(memcmp(actual,digest,32)||lease(ctx)!=1)goto done;
 result=save_posix_commit(dest,out,buf,PAYLOAD);
 if(result==0&&lease(ctx)!=1)result=-2;
done: if(fd>=0)(void)close(fd);if(dir>=0)(void)close(dir);free(buf);return result;
}
