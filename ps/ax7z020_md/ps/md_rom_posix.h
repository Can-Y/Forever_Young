#pragma once
#include <stdint.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <errno.h>
#include <string.h>
#include <strings.h>
#ifndef AX7020_CORE_PACKAGES
#include "md_media.h"
#endif
static inline int md_filename(const char *path){
    const char *dot=path?strrchr(path,'.'):NULL;
    return dot && dot!=path && (!strcasecmp(dot,".md") || !strcasecmp(dot,".gen") || !strcasecmp(dot,".bin"));
}

static inline int md_read_exact(int fd, uint32_t off, void *dst, size_t len)
{
    unsigned char *p=dst;
    while (len) {
        ssize_t n=pread(fd,p,len,off);
        if (n<0 && errno==EINTR) continue;
        if (n<=0) return -1;
        p+=n;
        off+=(uint32_t)n;
        len-=(size_t)n;
    }
    return 0;
}

/* Return the mailbox region bit. 0 selects export NTSC, 1 domestic NTSC.
 * Reject PAL-only and unknown codes instead of claiming 50 Hz support. */
static inline int md_region(const unsigned char *h)
{
    unsigned mask=0;
    if (!memcmp(h,"EUROPE",6)) return -1;
    for (unsigned i=0;i<16;i++) {
        unsigned c=h[i];
        if (c>='a' && c<='z') c-=32;
        if (c=='J') mask|=1;
        else if (c=='U') mask|=4;
        else if (c=='E') mask|=8;
        else if (i==0 && c>='0' && c<='9') mask|=c-'0';
        else if (i==0 && c>='A' && c<='F') mask|=c-'A'+10;
    }
    return mask&4 ? 0 : mask&1 ? 1 : -1;
}

/* PAL is supported only by the signed v8 hardware. A genuinely blank
 * field is common on early World carts; do not default arbitrary strings. */
static inline int md_region_v8(const unsigned char *h){
    char text[17]={0};
    unsigned n=0;
    for(unsigned i=0;i<16;i++){
        unsigned char c=h[i];
        if(!c || c==' ' || c==0xff)continue;
        text[n++]=(char)(c>='a' && c<='z'?c-32:c);
    }
    if(!n || !strcmp(text,"WORLD") || !strcmp(text,"USA"))return 0;
    if(!strcmp(text,"JAPAN"))return 1;
    if(!strcmp(text,"EUROPE") || !strcmp(text,"PAL"))return 2;
    if(n==1 && strchr("0123456789ABCDEF",text[0]) && text[0]!='E'){
        unsigned bits=text[0]<='9'?text[0]-'0':text[0]-'A'+10;
        return bits&4?0:bits&1?1:bits&8?2:-1;
    }
    if(strspn(text,"JUE,/-")==n)
        return strchr(text,'U')?0:strchr(text,'J')?1:strchr(text,'E')?2:-1;
    return md_region(h);
}

/* V8 services plus the SSF2 mapper. Old profiles must never stage an 8 MiB
 * window. The actual image contains ten 512 KiB pages, not sixteen. */
enum { MD_PROFILE_SSF2=2 };
static inline int md_ssf2_header(const unsigned char *h){
    /* Known original 5 MiB carts advertise the CPU window, not file size. */
    return (!memcmp(h+0x80,"GM MK-12056-00",14) ||
            !memcmp(h+0x80,"GM T-12056 -00",14) ||
            !memcmp(h+0x80,"GM T-12043 -00",14)) &&
           !memcmp(h+0x50,"SUPER STREET FIGHTER2 ",22) &&
           !memcmp(h+0xa0,"\x00\x00\x00\x00\x00\x3f\xff\xff",8) &&
           memcmp(h+0xb0,"RA",2)!=0;
}

static inline int md_open_profile(int dir,const char *path,uint32_t *length,int *region,int v8)
{
    unsigned char h[256];
    struct stat st;
    if (!length || !region || !md_filename(path)) return -1;
    int fd=openat(dir,path,O_RDONLY|O_CLOEXEC|O_NOFOLLOW|O_NONBLOCK);
    if (fd<0) return -1;
    if (!fstat(fd,&st) && S_ISREG(st.st_mode) && st.st_size>=8192 && st.st_size<=(v8==MD_PROFILE_SSF2 ? 0x500200 : 0x400200)) {
        uint32_t skip=(uint32_t)st.st_size%1024;
        if ((skip==0 || skip==512) && !md_read_exact(fd,skip+256,h,sizeof h) &&
            (!memcmp(h,"SEGA GENESIS",12) || !memcmp(h,"SEGA MEGA DRIVE",15) ||
             !memcmp(h,"SEGA MEGADRIVE",14))) {
            /* The plain-cartridge build omits SVP and Pier Solar hardware. */
            if (!memcmp(h+0x83,"MK-1229 ",8) || !memcmp(h+0x83,"G-7001  ",8) ||
                !memcmp(h+0x83,"T-574023",8) || !memcmp(h+0x83,"T-574013",8)) {
                close(fd);
                return -1;
            }
            uint32_t payload=(uint32_t)st.st_size-skip;
            if (v8==MD_PROFILE_SSF2 &&
                (payload>0x400000 || md_ssf2_header(h)) &&
                (payload!=0x500000 || !md_ssf2_header(h))) {
                close(fd);
                return -1;
            }
            int r=v8?md_region_v8(h+0xf0):md_region(h+0xf0);
            if (r>=0) {
                *region=r;
                *length=(uint32_t)st.st_size;
                return fd;
            }
        }
    }
    close(fd);
    return -1;
}
static inline int md_open(int dir,const char *path,uint32_t *length,int *region){
    return md_open_profile(dir,path,length,region,0);
}
static inline int md_supported_profile(int dir,const char *name,int v8){
    uint32_t length;
    int region;
    int fd=md_open_profile(dir,name,&length,&region,v8);
    if(fd<0)return 0;
    close(fd);
    return 1;
}
static inline int md_supported(int dir,const char *name){return md_supported_profile(dir,name,0);}
#ifndef AX7020_CORE_PACKAGES
#define sms_read_exact md_read_exact
static inline int sms_open_image(int dir,const char *path,uint32_t *length)
{
    int region;
    return md_open(dir,path,length,&region);
}
#endif

