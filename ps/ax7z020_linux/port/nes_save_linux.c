#define _POSIX_C_SOURCE 200809L
#include "nes_save_linux.h"
#include "save_posix.h"
#include <errno.h>
#include <fcntl.h>
#include <stddef.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>
#define NES_SRAM_SIZE 8192u
#define NES_DIRTY (1u<<11)
static int quarantine(struct nes_linux_save *s){s->quarantined=1;return -2;}
static int resume_failure(struct nes_linux_save *s){
 if(s->ops.lease(s->ops.ctx)||s->ops.resume(s->ops.ctx))return quarantine(s);
 return -1;
}
int nes_linux_save_init(struct nes_linux_save *s,const struct nes_save_ops *ops,const char *dir,const char *rom,unsigned battery){
 size_t i,n;
 if(!s||!ops||!ops->lease||!ops->status||!ops->pause||!ops->read||!ops->clear_dirty||!ops->resume||!dir||!rom||battery>1)return -1;
 for(n=0;rom[n];n++)if(n>=32||(unsigned char)rom[n]<32||(unsigned char)rom[n]>=127||rom[n]=='/'||rom[n]=='\\'||rom[n]==':')return -1;
 if(n<5||rom[n-4]!='.'||(rom[n-3]!='n'&&rom[n-3]!='N')||(rom[n-2]!='e'&&rom[n-2]!='E')||(rom[n-1]!='s'&&rom[n-1]!='S'))return -1;
 memset(s,0,sizeof(*s));s->ops=*ops;s->directory=dir;s->battery=battery;
 for(i=0;i<n-4;i++)s->name[i]=rom[i];
 memcpy(s->name+n-4,".SAV",5);return 0;
}
int nes_linux_save_commit(struct nes_linux_save *s){
 uint8_t data[NES_SRAM_SIZE];unsigned state,i;int rc;
 if(!s||!s->ops.lease)return -1;
 if(s->quarantined)return -2;
 if(!s->battery)return 0;
 if(s->ops.lease(s->ops.ctx))return -1;
 rc=s->ops.status(s->ops.ctx,&state);if(rc)return rc==2?quarantine(s):-1;
 if(!(state&NES_DIRTY))return 0;
 rc=s->ops.pause(s->ops.ctx);if(rc)return rc==2?quarantine(s):-1;
 for(i=0;i<NES_SRAM_SIZE;i++){
  if(s->ops.lease(s->ops.ctx))return quarantine(s);
  rc=s->ops.read(s->ops.ctx,0xa000u+i,&data[i]);
  if(rc)return rc==2?quarantine(s):resume_failure(s);
 }
 if(s->ops.lease(s->ops.ctx))return quarantine(s);
 rc=save_posix_commit(s->directory,s->name,data,sizeof data);
 if(rc)return rc==-2?quarantine(s):resume_failure(s);
 if(s->ops.lease(s->ops.ctx))return quarantine(s);
 rc=s->ops.clear_dirty(s->ops.ctx);if(rc)return rc==2?quarantine(s):resume_failure(s);
 if(s->ops.lease(s->ops.ctx)||s->ops.resume(s->ops.ctx))return quarantine(s);
 return 0;
}
int nes_linux_save_restore(struct nes_linux_save *s){
 uint8_t data[NES_SRAM_SIZE];char backup[33],temp[33];size_t n;unsigned i,held;int rc,dir;struct stat st;
 if(!s||!s->ops.lease||!s->ops.held||!s->ops.write||!s->ops.clear_dirty)return -1;
 if(s->quarantined)return -2;
 if(!s->battery)return 0;
 if(s->ops.lease(s->ops.ctx)||s->ops.held(s->ops.ctx,&held)||held!=1)return -1;
 n=strlen(s->name);if(n<4||n>32)return -1;
 memcpy(backup,s->name,n+1);memcpy(temp,s->name,n+1);
 memcpy(backup+n-4,".BAK",5);memcpy(temp+n-4,".TMP",5);
 rc=save_posix_load(s->directory,s->name,data,sizeof data);if(rc<0)return -1;
 if(rc==1){
  rc=save_posix_load(s->directory,backup,data,sizeof data);if(rc<0)return -1;
  if(rc==1){
   dir=open(s->directory,O_RDONLY|O_DIRECTORY|O_CLOEXEC);if(dir<0)return -1;
   rc=fstatat(dir,temp,&st,AT_SYMLINK_NOFOLLOW);if(rc==0 || errno!=ENOENT){(void)close(dir);return -1;}
   (void)close(dir);memset(data,0,sizeof data);
  }
 }
 for(i=0;i<NES_SRAM_SIZE;i++){
  if(s->ops.lease(s->ops.ctx)||s->ops.held(s->ops.ctx,&held)||held!=1)return quarantine(s);
  if(s->ops.write(s->ops.ctx,0xa000u+i,data[i]))return quarantine(s);
 }
 if(s->ops.lease(s->ops.ctx)||s->ops.clear_dirty(s->ops.ctx))return quarantine(s);
 return 0;
}
