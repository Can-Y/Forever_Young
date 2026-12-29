#define _POSIX_C_SOURCE 200809L
#include "gba_paths_posix.h"
#include "gba_index_posix.h"
#include "gba_save_key.h"
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>
struct state {int fd;uint32_t offset;const char *root;void *ctx;int (*lease)(void *);};
static int read_at(void *p,uint32_t offset,void *dest,size_t len){struct state *s=p;size_t done=0;
 if(s->fd<0||s->lease(s->ctx)||offset!=s->offset||len>512)return -1;
 while(done<len){ssize_t n=read(s->fd,(unsigned char *)dest+done,len-done);if(n<0&&errno==EINTR)continue;if(n<=0)return -1;done+=(size_t)n;}
 if(s->lease(s->ctx))return -1;
 s->offset+=(uint32_t)len;return 0;
}
static int claim(void *p,const char key[9],const unsigned char digest[32]){struct state *s=p;
 if(s->fd<0||s->lease(s->ctx))return -1;
 if(close(s->fd)){s->fd=-1;return -1;}s->fd=-1;
 return s->lease(s->ctx)?-1:gba_index_claim(s->root,key,digest,s->ctx,s->lease);
}
static int name_ok(const char *name){size_t n;
 if(!name||!*name||!strcmp(name,".")||!strcmp(name,".."))return 0;
 for(n=0;name[n];n++)if(n>=255||(unsigned char)name[n]<32||name[n]=='/'||name[n]=='\\'||name[n]==':')return 0;
 return 1;
}
int gba_paths_prepare_at(const char *root,const char *save_root,const char *name,void *ctx,int (*lease)(void *),struct gba_linux_paths *out){
 struct state s;gba_save_key_ops ops;struct stat info;char directory[1024],key[9];unsigned char digest[32];int rootfd=-1,games=-1,gba=-1,rc=-1,n;
 if(!out)return -1;
 memset(out,0,sizeof *out);
 if(!root||!save_root||!name_ok(name)||!lease||lease(ctx))return -1;
 n=snprintf(directory,sizeof directory,"%s/saves/GBA",save_root);
 if(n<0||n>=(int)sizeof directory)return -1;
 rootfd=open(root,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);if(rootfd<0)goto out;
 games=openat(rootfd,"games",O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);if(games<0)goto out;
 gba=openat(games,"GBA",O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);if(gba<0)goto out;
 memset(&s,0,sizeof s);s.fd=openat(gba,name,O_RDONLY|O_NOFOLLOW|O_CLOEXEC);s.root=save_root;s.ctx=ctx;s.lease=lease;
 if(s.fd<0)goto out;
 if(lease(ctx)||fstat(s.fd,&info)||!S_ISREG(info.st_mode)||info.st_size<=0||info.st_size>0x02000000){(void)close(s.fd);goto out;}
 ops.ctx=&s;ops.read_at=read_at;ops.claim=claim;
 rc=gba_save_key_for_rom(&ops,(uint32_t)info.st_size,key,digest);
 if(s.fd>=0 && close(s.fd))rc=-1;
 if(rc)goto out;
 memcpy(out->key,key,9);memcpy(out->digest,digest,32);memcpy(out->directory,directory,strlen(directory)+1);
 (void)snprintf(out->filename,sizeof out->filename,"%s.SAV",key);
out:
 if(gba>=0)(void)close(gba);
 if(games>=0)(void)close(games);
 if(rootfd>=0)(void)close(rootfd);
 return rc;
}
int gba_paths_prepare(const char *root,const char *name,void *ctx,int (*lease)(void *),struct gba_linux_paths *out){
 return gba_paths_prepare_at(root,root,name,ctx,lease,out);
}
