#define _POSIX_C_SOURCE 200809L
#define _FILE_OFFSET_BITS 64
#include "fds.h"
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <unistd.h>

int k06_file(const char *path, uint8_t *data, size_t cap, size_t *len)
{
    int fd=open(path,O_RDONLY|O_CLOEXEC|O_NOFOLLOW|O_NONBLOCK);
    if(fd<0)return -1;
    struct stat st;
    size_t n=0;
    if(fstat(fd,&st) || !S_ISREG(st.st_mode) || st.st_size<=0 ||
       (uint64_t)st.st_size>cap)goto bad;
    while(n<(size_t)st.st_size){
        ssize_t r=read(fd,data+n,(size_t)st.st_size-n);
        if(r<=0)goto bad;
        n+=(size_t)r;
    }
    *len=n;
    return close(fd);
bad:
    close(fd);
    return -1;
}

int k06_supported(const char *path)
{
    const char *ext=strrchr(path,'.');
    if(!ext || strcasecmp(ext,".fds"))return 0;
    size_t len=0,cap=16+FDS_MAX_SIDES*FDS_SIDE;
    uint8_t *buf=malloc(cap);
    struct fds_media m;
    int ok=buf && !k06_file(path,buf,cap,&len) && !fds_parse(&m,buf,len);
    free(buf);
    return ok;
}
