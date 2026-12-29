#define _POSIX_C_SOURCE 200809L
#include "cps_profiles.h"
#include "fw_sha256.h"
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
#include <string.h>
#include "cps_verified.h"
static const struct cps_profile k08={22,0x60000,0xffff,{0x30,0xe2,0x74,0x02,0x1d,0xde,0x7e,0xd1,0x22,0xce,0x96,0x70,0xfe,0x7b,0xd9,0x2b,0x53,0x78,0xad,0x06,0xba,0x77,0x5c,0x32,0x95,0x71,0x9f,0x74,0x71,0x55,0xb8,0x27},{0}};
const struct cps_profile *cps_profile_find(unsigned kind,unsigned bytes,const uint8_t digest[32]){
    if(kind==22){
        static const struct cps_profile retail[]={
    {22,0x60000,0xfbdf,{0x3f,0xc6,0x5a,0x5f,0xfc,0x9e,0x28,0x76,0xfd,0xcb,0x61,0x62,0x8a,0xbe,0xcb,0x34,0xf9,0xd0,0x7f,0xb6,0x25,0x2d,0xf4,0xe1,0x75,0x35,0x0a,0xfe,0xd1,0x63,0x38,0x5f},{0}}, /* gng */
        };
        if(bytes!=k08.bytes)return NULL;
        if(!memcmp(digest,k08.digest,32))return &k08;
        for(unsigned j=0;j<sizeof retail/sizeof retail[0];j++)
            if(!memcmp(digest,retail[j].digest,32))return &retail[j];
        return NULL;
    }
    for(unsigned i=0;i<sizeof profiles/sizeof *profiles;i++){
        const struct cps_profile *p=&profiles[i];
        if(p->kind==kind && p->bytes==bytes && !memcmp(p->digest,digest,32))return p;
    }
    return NULL;
}
int cps_portrait(const struct cps_profile *p){
#ifdef CPS_HAVE_PORTRAIT
#ifdef CPS_HAVE_CLOCKWISE
    if(p && !memcmp(p->digest,clockwise,32))return CPS_ROTATE_CW;
#endif
    for(unsigned i=0;p && i<sizeof portraits/sizeof portraits[0];i++)
        if(!memcmp(p->digest,portraits[i],32))return 1;
#else
    (void)p;
#endif
    return 0;
}
int cps_profile_file(unsigned kind,int dir,const char *name){
    int fd=openat(dir,name,O_RDONLY|O_NONBLOCK|O_NOFOLLOW|O_CLOEXEC);
    if(fd<0)return 0;
    int ok=0;struct stat st;
    unsigned max_bytes=kind==2?0x04000000u:0x02000000u;
    if(fstat(fd,&st) || !S_ISREG(st.st_mode) || st.st_size<72 || (uint64_t)st.st_size>max_bytes)goto done;
    for(unsigned i=0;i<sizeof profiles/sizeof *profiles;i++){
        const struct cps_profile *expected=kind==22?&k08:&profiles[i];
        if(expected->kind!=kind || expected->bytes!=(unsigned)st.st_size)continue;
        fw_sha256 sha;uint8_t digest[32],buf[16384];unsigned left=(unsigned)st.st_size;
        fw_sha256_init(&sha);
        while(left){
            ssize_t n=read(fd,buf,left>sizeof buf?sizeof buf:left);
            if(n<=0)goto done;
            fw_sha256_update(&sha,buf,n);left-=(unsigned)n;
        }
        fw_sha256_finish(&sha,digest);
        ok=cps_profile_find(kind,(unsigned)st.st_size,digest)!=NULL;
        break;
    }
done:
    close(fd);
    return ok;
}
