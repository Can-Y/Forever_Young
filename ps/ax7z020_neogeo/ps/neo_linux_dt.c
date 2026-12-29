#define _GNU_SOURCE
#include "neo_linux_dt.h"
#ifdef NEO_LINUX_DT_TEST
#include "neo_linux_dt_mock.h"
#else
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#endif
static int same(const char *a,const char *b) {
 if(!a || !b)return 0;
 while(*a && *a==*b){a++;b++;}
 return *a==*b;
}
int neo_linux_dt_open(struct neo_linux_dt_context *c,const char *path) {
 int fd;
 if(!c || !path || c->root_fd!=-1)return -1;
 fd=open(path,O_RDONLY|O_DIRECTORY|O_CLOEXEC|O_NOFOLLOW);
 if(fd<0)return -1;
 c->root_fd=fd;return 0;
}
void neo_linux_dt_close(struct neo_linux_dt_context *c) {
 if(c && c->root_fd>=0){(void)close(c->root_fd);c->root_fd=-1;}
}
int neo_linux_dt_read(void *context,const char *name,uint8_t *buf,size_t cap,size_t *len) {
 struct neo_linux_dt_context *c=context;
 const char *leaf,*node="video@e800000";int dir=-1,fd,err,rc=0;size_t used=0;ssize_t n;uint8_t extra;
 if(!c || c->root_fd<0 || !name || !buf || !len)return -1;
 *len=0;
 if(same(name,"#address-cells") || same(name,"#size-cells") || same(name,"ranges") || same(name,"status"))leaf=name;
 else if(same(name,"video@e800000/no-map"))leaf="no-map";
 else if(same(name,"video@e800000/reg"))leaf="reg";
 else if(same(name,"video@e800000/status"))leaf="status";
 else if(same(name,"rom@8000000/no-map")){leaf="no-map";node="rom@8000000";}
 else if(same(name,"rom@8000000/reg")){leaf="reg";node="rom@8000000";}
 else if(same(name,"rom@8000000/status")){leaf="status";node="rom@8000000";}
 else return -1;
 if(leaf!=name) {
  dir=openat(c->root_fd,node,O_RDONLY|O_DIRECTORY|O_CLOEXEC|O_NOFOLLOW);
  if(dir<0)return -1;
 }
 fd=openat(dir<0?c->root_fd:dir,leaf,O_RDONLY|O_CLOEXEC|O_NOFOLLOW);err=errno;
 if(fd<0){if(dir>=0)(void)close(dir);return err==ENOENT?1:-1;}
 while(used<cap) {
  n=read(fd,buf+used,cap-used);
  if(n<0){if(errno==EINTR)continue;rc=-1;break;}
  if(!n)break;
  used+=(size_t)n;
 }
 if(!rc && used==cap) {
  do {n=read(fd,&extra,1);} while(n<0 && errno==EINTR);
  if(n!=0)rc=-1;
 }
 if(close(fd)!=0)rc=-1;
 if(dir>=0 && close(dir)!=0)rc=-1;
 if(rc)return -1;
 *len=used;return 0;
}
