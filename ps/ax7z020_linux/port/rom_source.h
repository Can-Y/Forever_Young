#ifndef AX7020_ROM_SOURCE_H
#define AX7020_ROM_SOURCE_H
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

/* One bounded, caller-owned descriptor per cartridge. Format validation
 * and hardware ownership stay with the adapter that consumes the bytes. */
static inline int rom_open_at(int dir,const char *name,uint32_t min,uint32_t max,uint32_t *size){
    if(!name || !*name || !strcmp(name,".") || !strcmp(name,"..") ||
       strpbrk(name,"/\\:") || !size || !min || min>max)return -1;
    for(size_t i=0;name[i];i++)if(i>=255 || (unsigned char)name[i]<32)return -1;
    int fd=openat(dir,name,O_RDONLY|O_NOFOLLOW|O_CLOEXEC|O_NONBLOCK);
    if(fd<0)return -1;
    struct stat st;
    if(fstat(fd,&st) || !S_ISREG(st.st_mode) || st.st_size<(off_t)min ||
       (uint64_t)st.st_size>max){close(fd);return -1;}
    *size=(uint32_t)st.st_size;
    return fd;
}
static inline int rom_open(const char *path,const char *name,uint32_t min,uint32_t max,uint32_t *size){
    if(!path)return -1;
    int d=open(path,O_RDONLY|O_CLOEXEC|O_DIRECTORY|O_NOFOLLOW);
    if(d<0)return -1;
    int fd=rom_open_at(d,name,min,max,size);
    close(d);
    return fd;
}
static inline int rom_read_at(int fd,uint32_t size,uint32_t offset,void *dest,size_t n){
    if(fd<0 || !dest || offset>size || n>size-offset)return -1;
    while(n){
        ssize_t got=pread(fd,dest,n>65536?65536:n,(off_t)offset);
        if(got<0 && errno==EINTR)continue;
        if(got<=0)return -1;
        offset+=(uint32_t)got;
        dest=(uint8_t *)dest+got;
        n-=(size_t)got;
    }
    return 0;
}
#endif
