#define _POSIX_C_SOURCE 200809L
#include "gba_index_posix.h"
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

static int subdir(int parent,const char *name,void *ctx,int (*lease)(void *)){
 int made=0,fd;
 if(lease(ctx))return -1;
 if(mkdirat(parent,name,0700)==0)made=1;else if(errno!=EEXIST)return -1;
 if(lease(ctx)||(made&&fsync(parent)))return -1;
 fd=openat(parent,name,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
 if(fd<0||lease(ctx)){if(fd>=0)(void)close(fd);return -1;}return fd;
}
static int existing(int dir,const char *name){struct stat st;
 if(fstatat(dir,name,&st,AT_SYMLINK_NOFOLLOW)==0)return 1;
 return errno==ENOENT?0:-1;
}
static int has_old(int dir,const char *key){static const char *ext[]={"SAV","BAK","TMP"};char name[13];unsigned i;int r;
 for(i=0;i<3;i++){(void)snprintf(name,sizeof name,"%s.%s",key,ext[i]);r=existing(dir,name);if(r)return r;}
 return 0;
}
int gba_index_claim(const char *root_path,const char key[9],const unsigned char digest[32],void *ctx,int (*lease)(void *)){
 static const char hex[]="0123456789ABCDEF";char name[13];unsigned char old[33];struct stat st;
 int root=-1,saves=-1,gba=-1,index=-1,legacy=-1,fd=-1,rc=-1;unsigned i;ssize_t n;
 if(!root_path||!key||!digest||!lease||lease(ctx))return -1;
 for(i=0;i<4;i++)if(key[i*2]!=hex[digest[i]>>4]||key[i*2+1]!=hex[digest[i]&15])return -1;
 if(key[8])return -1;
 root=open(root_path,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);if(root<0)return -1;
 saves=subdir(root,"saves",ctx,lease);if(saves<0)goto out;
 gba=subdir(saves,"GBA",ctx,lease);if(gba<0)goto out;
 index=subdir(gba,"INDEX",ctx,lease);if(index<0)goto out;
 (void)snprintf(name,sizeof name,"%s.IDX",key);
 if(lease(ctx))goto out;
 fd=openat(index,name,O_RDONLY|O_NOFOLLOW|O_CLOEXEC);
 if(fd>=0){
  if(fstat(fd,&st)||!S_ISREG(st.st_mode)||st.st_size!=32||lease(ctx))goto out;
  n=read(fd,old,sizeof old);if(n!=32||lease(ctx))goto out;
  rc=memcmp(old,digest,32)?1:0;goto out;
 }
 if(errno!=ENOENT)goto out;
 if(lease(ctx)||has_old(gba,key)!=0||lease(ctx))goto out;
 legacy=openat(root,"GBA_SAVES",O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
 if(legacy<0 && errno!=ENOENT)goto out;
 if(legacy>=0 && (has_old(legacy,key)!=0||lease(ctx)))goto out;
 if(lease(ctx))goto out;
 fd=openat(index,name,O_WRONLY|O_CREAT|O_EXCL|O_NOFOLLOW|O_CLOEXEC,0600);
 if(fd<0)goto out;
 n=write(fd,digest,32);if(n!=32||lease(ctx)||fsync(fd)||lease(ctx))goto out;
 if(close(fd)){fd=-1;goto out;}fd=-1;
 if(fsync(index)||lease(ctx))goto out;
 rc=0;
out:
 if(fd>=0)(void)close(fd);
 if(legacy>=0)(void)close(legacy);
 if(index>=0)(void)close(index);
 if(gba>=0)(void)close(gba);
 if(saves>=0)(void)close(saves);
 if(root>=0)(void)close(root);
 return rc;
}
