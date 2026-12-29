#define _POSIX_C_SOURCE 200809L
#include "platform_process_lease.h"
#include <fcntl.h>
#include <string.h>
#include <sys/file.h>
#include <sys/stat.h>
#include <unistd.h>
int platform_process_lease_acquire(struct platform_process_lease*l,const char*dir,uint64_t generation){struct stat st;
 if(!l||!dir||!generation)return -1;
 memset(l,0,sizeof(*l));l->fd=l->root_fd=-1;
 l->root_fd=open(dir,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);if(l->root_fd<0)goto fail;
 if(fstat(l->root_fd,&st)||!S_ISDIR(st.st_mode)||st.st_uid!=geteuid()||(st.st_mode&0022))goto fail;
 l->fd=openat(l->root_fd,"fc-pl-owner.lock",O_RDWR|O_CREAT|O_NOFOLLOW|O_CLOEXEC,0600);if(l->fd<0)goto fail;
 if(fstat(l->fd,&st)||!S_ISREG(st.st_mode)||st.st_uid!=geteuid()||st.st_nlink!=1||(st.st_mode&0077)||flock(l->fd,LOCK_EX|LOCK_NB))goto fail;
 l->dev=st.st_dev;l->ino=st.st_ino;l->pid=getpid();l->generation=generation;return 0;
fail:if(l->fd>=0)close(l->fd);if(l->root_fd>=0)close(l->root_fd);l->fd=l->root_fd=-1;return -1;
}
int platform_process_lease_valid(struct platform_process_lease*l,uint64_t generation){struct stat f,p;
 if(!l||l->fd<0||l->root_fd<0||l->pid!=getpid()||!generation||l->generation!=generation)return 0;
 if(fstat(l->fd,&f)||fstatat(l->root_fd,"fc-pl-owner.lock",&p,AT_SYMLINK_NOFOLLOW)||!S_ISREG(p.st_mode)||f.st_uid!=geteuid()||(f.st_mode&0077)||f.st_nlink!=1||p.st_nlink!=1||f.st_dev!=l->dev||f.st_ino!=l->ino||p.st_dev!=l->dev||p.st_ino!=l->ino)return 0;
 return 1;
}
int platform_process_lease_adopt(struct platform_process_lease*l,uint64_t generation){pid_t parent;
 if(!l||l->pid!=getppid())return -1;
 parent=l->pid;l->pid=getpid();
 if(!platform_process_lease_valid(l,generation)){l->pid=parent;return -1;}
 return 0;
}
int platform_process_lease_release(struct platform_process_lease*l){int r=0;
 if(!l||l->fd<0||l->root_fd<0||l->pid!=getpid())return -1;
 if(flock(l->fd,LOCK_UN))r=-1;
 if(close(l->fd))r=-1;
 if(close(l->root_fd))r=-1;
 l->fd=l->root_fd=-1;l->generation=0;return r;
}
