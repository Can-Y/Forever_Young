#define _POSIX_C_SOURCE 200809L
#include "gba_preflight.h"
#include "gba_save_detect.h"
#include <errno.h>
#include <fcntl.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>
static int name_ok(const char *s){size_t i;if(!s||!*s||!strcmp(s,".")||!strcmp(s,".."))return 0;
 for(i=0;s[i];i++)if(i>=255||(unsigned char)s[i]<32||s[i]=='/'||s[i]=='\\'||s[i]==':')return 0;
 return 1;}
static int header_ok(const unsigned char*h){unsigned i,sum=0x19;if(h[0xb2]!=0x96)return 0;
 /* Many historically extracted ROMs carry the fixed 0x96 marker with a
  * zeroed complement byte; emulator compatibility accepts this form. */
 if(h[0xbd]==0)return 1;
 for(i=0xa0;i<=0xbc;i++)sum+=h[i];
 return ((sum+h[0xbd])&255u)==0;}
int gba_preflight(const char *dir,const char *name,unsigned kind,unsigned size,void *ctx,int (*lease)(void *)){
 int root=-1,fd=-1,rc=-1,det;struct stat a,b;struct gba_save_detect detector;unsigned char data[4096],header[192];off_t pos=0;size_t hn=0;
 if(!dir||!name_ok(name)||!lease||lease(ctx)||!((kind==1&&(size==32768u||size==65536u))||(kind==2&&(size==512u||size==8192u))||(kind==3&&(size==65536u||size==131072u))))return -1;
 root=open(dir,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);if(root<0)goto out;
 fd=openat(root,name,O_RDONLY|O_NOFOLLOW|O_CLOEXEC);if(fd<0||fstat(fd,&a)||!S_ISREG(a.st_mode)||a.st_size<192||a.st_size>0x02000000)goto out;
 gba_save_detect_init(&detector);
 while(pos<a.st_size){ssize_t n;size_t want=(a.st_size-pos>(off_t)sizeof data)?sizeof data:(size_t)(a.st_size-pos);
  if(lease(ctx))goto out;
  n=pread(fd,data,want,pos);if(n<0&&errno==EINTR)continue;if(n<=0)goto out;
  if(hn<sizeof header){size_t k=(size_t)n;if(k>sizeof header-hn)k=sizeof header-hn;memcpy(header+hn,data,k);hn+=k;}
  gba_save_detect_feed(&detector,data,(size_t)n);pos+=n;
 }
 if(lease(ctx)||hn!=sizeof header||!header_ok(header)||fstat(fd,&b)||a.st_size!=b.st_size||a.st_mtim.tv_sec!=b.st_mtim.tv_sec||a.st_mtim.tv_nsec!=b.st_mtim.tv_nsec)goto out;
 det=gba_save_resolve(&detector,header);
 if((kind==1&&det==GBA_DETECT_SRAM)||(kind==2&&det==GBA_DETECT_EEPROM)||(kind==3&&size==65536u&&det==GBA_DETECT_FLASH64)||(kind==3&&size==131072u&&det==GBA_DETECT_FLASH128))rc=0;
out: if(fd>=0&&close(fd))rc=-1;if(root>=0&&close(root))rc=-1;return rc;
}
