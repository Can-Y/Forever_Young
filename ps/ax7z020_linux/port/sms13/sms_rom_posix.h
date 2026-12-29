#pragma once
#include <stdint.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <string.h>
#include <errno.h>
#include "../../../common/sega_media.h"
static inline int sms_read_exact(int fd,uint32_t off,void *dst,size_t n){
 unsigned char *p=dst;
 while(n){
  ssize_t r=pread(fd,p,n,off);
  if(r<0&&errno==EINTR)continue;
  if(r<=0)return -1;
  p+=r;n-=r;off+=(uint32_t)r;
 }
 return 0;
}
/* Conservative SMS media filter. A region code identifies the console,
 * not a specific cartridge mapper or 50/60 Hz compatibility. */
static inline int sms_open_image(int dir,const char *path,uint32_t *length){
 struct stat st;
 unsigned char h[16];
 int mode=sega_media_mode(path);
 if(mode==SEGA_INVALID || !length)return -1;
#if defined(AX7020_SMS_IMAGE) && !defined(AX7020_SMS_GG_SG)
 // Earlier bitstreams reject nonzero mode bits in SET_ROM.
 if(mode!=SEGA_SMS)return -1;
#endif
 int fd=openat(dir,path,O_RDONLY|O_CLOEXEC|O_NOFOLLOW|O_NONBLOCK);
 if(fd<0)return -1;
 if(!fstat(fd,&st)&&S_ISREG(st.st_mode)&&st.st_size>=8192&&st.st_size<=0x1000200){
  uint32_t bytes=st.st_size,skip=bytes%1024,n=bytes-skip;
  // SG-1000 has no standard Sega header. Admit plain cartridges only.
  if(mode==SEGA_SG1000){
   if((!skip||skip==512) && n<=49152 && !(n%8192)){
    *length=bytes;
    return fd;
   }
   close(fd);
   return -1;
  }
  uint32_t pos=n>=32768?32768:n>=16384?16384:8192;
  if((!skip||skip==512)&&!sms_read_exact(fd,skip+pos-16,h,sizeof h)&&
     !memcmp(h,"TMR SEGA",8)){
   unsigned region=h[15]>>4;
   if(mode==SEGA_GG ? (region<5 || region>7) : (region!=3 && region!=4)){
    close(fd);
    return -1;
   }
   *length=bytes;
   return fd;
  }
 }
 close(fd);
 return -1;
}
