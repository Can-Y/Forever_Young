#define _POSIX_C_SOURCE 200809L
#include "gba_rom_posix.h"
#include "rom_source.h"
#include "gba_rom_stage_v3.h"
#include "gba_save_detect.h"
#include <errno.h>
#include <fcntl.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

struct adapter {struct gba_rom_stage *hw; int fd; uint32_t offset,length;};
static int lease(void *p){struct adapter *a=p; return a->hw->lease(a->hw->ctx);}
static int clean(void *p,const void *b,size_t n){struct adapter *a=p;return a->hw->clean_rom(a->hw->ctx,b,n);}
static int exchange(void *p,uint8_t op,uint32_t addr,uint32_t data,uint32_t *v){struct adapter *a=p;return a->hw->exchange(a->hw->ctx,op,addr,data,v);}
static int restore(void *p){struct adapter *a=p;return a->hw->restore_save(a->hw->ctx);}
static int read_rom(void *p,uint32_t offset,void *dest,size_t size){
 struct adapter *a=p;
 if(offset!=a->offset||size>4096u||lease(p)||
    rom_read_at(a->fd,a->length,offset,dest,size)||lease(p))return -1;
 a->offset+=(uint32_t)size;return 0;
}
static int valid_name(const char *s){size_t i;if(!s||!*s||!strcmp(s,".")||!strcmp(s,".."))return 0;
 for(i=0;s[i];i++)if(i>=255||(unsigned char)s[i]<32||s[i]=='/'||s[i]=='\\'||s[i]==':')return 0;
 return 1;}
static int valid_header(const uint8_t *h){unsigned i,sum=0x19;if(h[0xb2]!=0x96)return 0;
 if(h[0xbd]==0)return 1;
 for(i=0xa0;i<=0xbc;i++)sum+=h[i];
 return ((sum+h[0xbd])&255u)==0;}
static int classify(int fd,off_t size,const uint8_t *header,struct gba_rom_stage *hw){struct gba_save_detect s;uint8_t buf[4096];off_t pos=0;
 gba_save_detect_init(&s);
 while(pos<size){size_t want=(uint64_t)(size-pos)>sizeof buf?sizeof buf:(size_t)(size-pos);ssize_t n;
  if(hw->lease(hw->ctx))return GBA_DETECT_CONFLICT;
  n=pread(fd,buf,want,pos);if(n<0&&errno==EINTR)continue;if(n<=0)return GBA_DETECT_CONFLICT;
  gba_save_detect_feed(&s,buf,(size_t)n);pos+=n;
 }
 return gba_save_resolve(&s,header);
}
static int load(const char *dir,const char *name,struct gba_rom_stage *hw,uint8_t *dst,
 uint32_t rb,uint32_t rw,uint32_t db,uint32_t dw,unsigned save,unsigned kind,int v3){
 struct stat st,after;struct adapter a;struct gba_rom_stage s;uint8_t header[192];int d,fd,rc,detected;
 if(!dir||!valid_name(name)||!hw||!dst||hw->quarantined||!hw->lease||!hw->clean_rom||!hw->exchange||
    (save&&!hw->restore_save)||hw->lease(hw->ctx))return GBA_STAGE_INVALID;
 d=open(dir,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);if(d<0)return GBA_STAGE_FAILED;
 fd=openat(d,name,O_RDONLY|O_NOFOLLOW|O_CLOEXEC);close(d);if(fd<0)return GBA_STAGE_FAILED;
 if(fstat(fd,&st)||!S_ISREG(st.st_mode)||st.st_size<(off_t)sizeof header||st.st_size>0x02000000||
    pread(fd,header,sizeof header,0)!=(ssize_t)sizeof header||!valid_header(header)||hw->lease(hw->ctx)){
  close(fd);return GBA_STAGE_INVALID;
 }
 if(v3){detected=classify(fd,st.st_size,header,hw);
  if(detected==GBA_DETECT_UNKNOWN||detected==GBA_DETECT_CONFLICT){close(fd);return GBA_STAGE_UNKNOWN_SAVE;}
  if(!((kind==1&&detected==GBA_DETECT_SRAM)||(kind==2&&detected==GBA_DETECT_EEPROM)||
       (kind==3&&detected==GBA_DETECT_FLASH64&&save==65536u)||
       (kind==3&&detected==GBA_DETECT_FLASH128&&save==131072u))){close(fd);return GBA_STAGE_UNSUPPORTED_SAVE;}
 }
 a.hw=hw;a.fd=fd;a.offset=0;a.length=(uint32_t)st.st_size;s.ctx=&a;s.lease=lease;s.read_rom=read_rom;s.clean_rom=clean;
 s.exchange=exchange;s.restore_save=save?restore:NULL;s.quarantined=0;
 if(v3)rc=gba_rom_stage_load_v3(&s,dst,rb,rw,(uint32_t)st.st_size,db,dw,kind,save);
 else rc=gba_rom_stage_load(&s,dst,rb,rw,(uint32_t)st.st_size,db,dw,save);
 if(fstat(fd,&after)||after.st_size!=st.st_size||after.st_mtime!=st.st_mtime){s.quarantined=1;rc=GBA_STAGE_UNSAFE;}
 if(close(fd)){s.quarantined=1;rc=GBA_STAGE_UNSAFE;}
 hw->quarantined=s.quarantined;return rc;
}
int gba_rom_posix_load(const char *dir,const char *name,struct gba_rom_stage *hw,uint8_t *dst,
 uint32_t rb,uint32_t rw,uint32_t db,uint32_t dw,unsigned save){return load(dir,name,hw,dst,rb,rw,db,dw,save,0,0);}
int gba_rom_posix_load_v3(const char *dir,const char *name,struct gba_rom_stage *hw,uint8_t *dst,
 uint32_t rb,uint32_t rw,uint32_t db,uint32_t dw,unsigned kind,unsigned save){return load(dir,name,hw,dst,rb,rw,db,dw,save,kind,1);}
