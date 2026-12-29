#define _POSIX_C_SOURCE 200809L
#include "reserved_ddr.h"
#include <fcntl.h>
#include <stdint.h>
#include <sys/stat.h>
#include <unistd.h>

struct region {const char *name;uint32_t address,size;};
static const struct region expected[]={
 {"rom@8000000",0x08000000u,0x02000000u},{"data@a000000",0x0a000000u,0x00400000u},
 {"stage@d000000",0x0d000000u,0x00200000u},{"video@e800000",0x0e800000u,0x00420000u},
 {"framebuffer@38000000",0x38000000u,0x00800000u}
};
static uint32_t be32(const unsigned char *p){return (uint32_t)p[0]<<24|(uint32_t)p[1]<<16|(uint32_t)p[2]<<8|p[3];}
static int check_regions(const char *path, int snes) {
 static const struct region bsram={"snes-bsram@12000000",0x12000000u,0x00040000u};
 int root,node,reg,rc=-1;unsigned i,count;unsigned char buf[9];struct stat st;ssize_t n;
 const struct region *r;
 if(!path)return -1;
 root=open(path,O_RDONLY|O_DIRECTORY|O_CLOEXEC);if(root<0)return -1;
 count=sizeof expected/sizeof expected[0];
 for(i=0;i<count+(snes?1u:0u);i++) {
  r=i<count?&expected[i]:&bsram;
  node=openat(root,r->name,O_RDONLY|O_DIRECTORY|O_CLOEXEC|O_NOFOLLOW);
  if(node<0)goto done;
  if(fstatat(node,"no-map",&st,AT_SYMLINK_NOFOLLOW) || !S_ISREG(st.st_mode)) {(void)close(node);goto done;}
  reg=openat(node,"reg",O_RDONLY|O_CLOEXEC|O_NOFOLLOW);(void)close(node);if(reg<0)goto done;
  n=read(reg,buf,sizeof buf);(void)close(reg);
  if(n!=8 || be32(buf)!=r->address || be32(buf+4)!=r->size)goto done;
 }
 rc=0;
done:
 (void)close(root);return rc;
}
int reserved_ddr_check(const char *path) { return check_regions(path,0); }
int reserved_ddr_check_snes(const char *path) { return check_regions(path,1); }
