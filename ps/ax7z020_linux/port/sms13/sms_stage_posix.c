#define _POSIX_C_SOURCE 200809L
#include "sms_rom_posix.h"
#include "sms_stage_posix.h"
#include "../rom_source.h"
#include "../core_packages.h"
#ifdef AX7020_CORE_PACKAGES
#include "../../../ax7z020_md/ps/md_rom_posix.h"
#endif
#include <strings.h>
#ifdef AX7020_CORE_PACKAGES
#include "../../../ax7z020_atari/atari_stage.h"
#endif
struct source {int fd;uint32_t length;const sms_rom_stage_ops *ops;};
static int held(void *p){
 const sms_rom_stage_ops *o=((struct source *)p)->ops;
 return o->held_and_drained(o->ctx);
}
static int read_at(void *p,uint32_t off,void *dst,size_t n){
 if(held(p)!=1)return -1;
 struct source *s=p;
 return rom_read_at(s->fd,s->length,off,dst,n);
}
static int flush(void *p,void *dst,size_t n){
 const sms_rom_stage_ops *o=((struct source *)p)->ops;
 return held(p)==1?o->flush(o->ctx,dst,n):-1;
}
static int set_rom(void *p,uint32_t base,uint32_t mask,int mode){
 const sms_rom_stage_ops *o=((struct source *)p)->ops;
 return held(p)==1?o->set_rom(o->ctx,base,mask,mode):-1;
}
static int invalidate(void *p){
 const sms_rom_stage_ops *o=((struct source *)p)->ops;
 return held(p)==1?o->invalidate(o->ctx):-1;
}
int sms_stage_file(int dir,const char *name,const sms_rom_stage_ops *ops,
 void *buffer,size_t capacity,uint32_t base,uint32_t *bytes,uint32_t *mask){
 uint32_t length;
 if(bytes)*bytes=0;
 if(mask)*mask=0;
 if(!name||!*name||strpbrk(name,"/\\:")||!ops||!ops->held_and_drained||
    !ops->flush||!ops->set_rom||!ops->invalidate)return -1;
 int linear=0,fd=-1,region=0;uint32_t skip=0;
#ifdef AX7020_CORE_PACKAGES
 const struct core_package *pkg=package_get(package_active());
#ifdef AX7020_SEGA_SLOTS
 if(pkg && !package_extension_matches(pkg,strrchr(name,'.')))return -1;
 if(!pkg && sega_media_mode(name)!=SEGA_SMS)return -1;
#endif
 if(pkg && pkg->linear){
  const char *dot=strrchr(name,'.');
  if(!dot || dot==name || !package_extension_matches(pkg,dot))return -1;
  if(pkg->mega_drive){
   fd=md_open_profile(dir,name,&length,&region,pkg->md_v8);
   if(fd<0)return -1;
   skip=length%1024u;
  }
  linear=1;
 }
#endif
 if(fd<0)fd=linear?rom_open_at(dir,name,1,ROM_V1_MAX,&length):sms_open_image(dir,name,&length);
 if(fd<0)return -1;
#ifdef AX7020_CORE_PACKAGES
 if(pkg && pkg->atari){
  int result=atari_stage(fd,length,pkg->atari,ops,buffer,capacity,base,bytes,mask);
  close(fd);
  return result;
 }
#endif
 struct source s={fd,length,ops};
 sms_rom_stage_ops io={&s,held,read_at,flush,set_rom,invalidate};
 int r=linear?rom_window_stage(&io,skip,length-skip,region,buffer,capacity,base,bytes,mask):
              sms_rom_stage(&io,length,sega_media_mode(name),buffer,capacity,base,bytes,mask);
 close(s.fd);
 if(r||held(&s)!=1){
  if(bytes)*bytes=0;
  if(mask)*mask=0;
  return -1;
 }
 return 0;
}
