#define _POSIX_C_SOURCE 200809L
#include "gba_save_policy_posix.h"
#include "gba_save_detect.h"
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/statvfs.h>
#include <stdlib.h>
#include <unistd.h>

/* Menu compatibility scans and the later load path ask for the same policy
 * repeatedly. Cache successful full-ROM scans by path and file identity so
 * entering a core does not rescan every GBA ROM. */
#define GBA_POLICY_CACHE_MAX 128u
struct gba_policy_cache_entry {
    char path[PATH_MAX];
    dev_t device;
    ino_t inode;
    off_t size;
    time_t mtime;
    long mtime_nsec;
    time_t ctime;
    long ctime_nsec;
    struct gba_save_policy policy;
};
static struct gba_policy_cache_entry policy_cache[GBA_POLICY_CACHE_MAX];
static unsigned policy_cache_count, policy_cache_next;

static int same_file(const struct gba_policy_cache_entry *e, const char *path,
                     const struct stat *st)
{
    return e->path[0] && !strcmp(e->path, path) &&
           e->device == st->st_dev && e->inode == st->st_ino &&
           e->size == st->st_size && e->mtime == st->st_mtime &&
           e->mtime_nsec == st->st_mtim.tv_nsec && e->ctime == st->st_ctime &&
           e->ctime_nsec == st->st_ctim.tv_nsec;
}

static int cache_get(const char *path, const struct stat *st,
                     struct gba_save_policy *out)
{
    unsigned i;
    for (i = 0; i < policy_cache_count; ++i)
        if (same_file(&policy_cache[i], path, st)) {
            *out = policy_cache[i].policy;
            return 1;
        }
    return 0;
}

static void cache_put(const char *path, const struct stat *st,
                      const struct gba_save_policy *policy)
{
    struct gba_policy_cache_entry *e;
    size_t n;unsigned i;
    if (!path || strlen(path) >= PATH_MAX)
        return;
    for(i=0;i<policy_cache_count;i++)
        if(!strcmp(policy_cache[i].path,path))break;
    if(i<policy_cache_count){
        e=&policy_cache[i];
    } else if (policy_cache_count < GBA_POLICY_CACHE_MAX) {
        e = &policy_cache[policy_cache_count++];
    } else {
        e = &policy_cache[policy_cache_next++ % GBA_POLICY_CACHE_MAX];
    }
    n = strlen(path);
    memcpy(e->path, path, n + 1u);
    e->device = st->st_dev;
    e->inode = st->st_ino;
    e->size = st->st_size;
    e->mtime = st->st_mtime;
    e->mtime_nsec = st->st_mtim.tv_nsec;
    e->ctime = st->st_ctime;
    e->ctime_nsec = st->st_ctim.tv_nsec;
    e->policy = *policy;
}

/* Optional persistent cache. A read-only card keeps the original scan path. */
/* FAT assigns new inode numbers when the card is mounted again. Keep
 * inode/ctime checks for an open scan, not for cross-boot menu hints. */
struct disk_entry {
    uint32_t version;
    struct gba_save_policy policy;
    int64_t size,mtime,mtime_nsec;
    uint64_t sample;
    char path[256];
    uint64_t checksum;
};
static uint64_t digest(const void *data,size_t n){
 const unsigned char *p=data;uint64_t h=1469598103934665603ull;size_t i;
 for(i=0;i<n;i++){h^=p[i];h*=1099511628211ull;}return h;
}
static int disk_name(const char *path,char *out,size_t size){
 const char *dir=getenv("AX7020_POLICY_CACHE_DIR");struct statvfs fs;
 if(!dir||!*dir){
  if(statvfs("/mnt/sd",&fs)||(fs.f_flag&ST_RDONLY))return -1;
  dir="/mnt/sd/.fc-policy-cache";
  if(mkdir(dir,0700)&&errno!=EEXIST)return -1;
 }
 return snprintf(out,size,"%s/gba-v2-%016llx",dir,
                 (unsigned long long)digest(path,strlen(path))) >= (int)size ? -1:0;
}
static int policy_valid(const struct gba_save_policy *p){
 return (p->kind==1u&&p->bytes==32768u)||(p->kind==2u&&p->bytes==8192u)||
        (p->kind==3u&&(p->bytes==65536u||p->bytes==131072u));
}
/* Reading three sectors is bounded even for 32 MiB cartridges. This is
 * not a substitute for the full scan in gba_save_policy_posix(). */
static int sample_key(int fd,off_t size,uint64_t *key){
    unsigned char buf[3*512];
    size_t n=size<(off_t)sizeof buf?(size_t)size:sizeof buf;
    if(n<sizeof buf){
        if(pread(fd,buf,n,0)!=(ssize_t)n)return -1;
    }else{
        off_t mid=(size/2)&~(off_t)511;
        if(pread(fd,buf,512,0)!=512 || pread(fd,buf+512,512,mid)!=512 ||
           pread(fd,buf+1024,512,size-512)!=512)return -1;
    }
    *key=digest(buf,n);
    return 0;
}
static int disk_get(const char *path,int rom,const struct stat *st,struct gba_save_policy *out){
    char name[PATH_MAX];
    struct disk_entry d;
    struct stat f;
    uint64_t sample;
    if(disk_name(path,name,sizeof name))return 0;
    int fd=open(name,O_RDONLY|O_NOFOLLOW|O_CLOEXEC|O_NONBLOCK);
    if(fd<0)return 0;
    int valid=!fstat(fd,&f) && S_ISREG(f.st_mode) && f.st_size==(off_t)sizeof d &&
              read(fd,&d,sizeof d)==(ssize_t)sizeof d;
    close(fd);
    if(!valid || d.version!=2u || d.checksum!=digest(&d,offsetof(struct disk_entry,checksum)) ||
       !memchr(d.path,0,sizeof d.path) || strcmp(path,d.path) || !policy_valid(&d.policy) ||
       d.size!=st->st_size || d.mtime!=st->st_mtime || d.mtime_nsec!=st->st_mtim.tv_nsec ||
       sample_key(rom,st->st_size,&sample) || d.sample!=sample)return 0;
    *out=d.policy;

    return 1;
}
static void disk_put(const char *path,int rom,const struct stat *st,const struct gba_save_policy *policy){
    char name[PATH_MAX],tmp[PATH_MAX];
    struct disk_entry d;
    if(strlen(path)>=sizeof d.path || disk_name(path,name,sizeof name) ||
       snprintf(tmp,sizeof tmp,"%s.XXXXXX",name)>=(int)sizeof tmp)return;
    memset(&d,0,sizeof d);
    d.version=2;
    strcpy(d.path,path);
    d.size=st->st_size;
    d.mtime=st->st_mtime;
    d.mtime_nsec=st->st_mtim.tv_nsec;
    d.policy=*policy;
    if(sample_key(rom,st->st_size,&d.sample))return;
    d.checksum=digest(&d,offsetof(struct disk_entry,checksum));
    int fd=mkstemp(tmp);
    if(fd<0)return;
    int ok=write(fd,&d,sizeof d)==(ssize_t)sizeof d && !fsync(fd);
    if(close(fd))ok=0;
    if(ok && !rename(tmp,name))return;
    (void)unlink(tmp);
}

static int valid_name(const char *name)
{
    size_t i;
    if (!name || !*name || !strcmp(name, ".") || !strcmp(name, ".."))
        return 0;
    for (i = 0; name[i]; ++i)
        if (i >= 255u || (unsigned char)name[i] < 32u ||
            name[i] == '/' || name[i] == '\\' || name[i] == ':')
            return 0;
    return 1;
}

static int valid_header(int fd, uint8_t h[192])
{
    unsigned i, sum = 0x19u;
    if (pread(fd, h, 192, 0) != 192 || h[0xb2] != 0x96u)
        return 0;
    if (h[0xbd] == 0)
        return 1;
    for (i = 0xa0u; i <= 0xbcu; ++i)
        sum += h[i];
    return ((sum + h[0xbd]) & 0xffu) == 0;
}

static int scan_fd(int fd, off_t size, const uint8_t *header, struct gba_save_policy *out)
{
    struct gba_save_detect detect;
    uint8_t buf[32768];
    off_t pos = 0;
    int detected;

    out->kind = 0;
    out->bytes = 0;
    gba_save_detect_init(&detect);
    while (pos < size) {
        size_t want = (uint64_t)(size - pos) > sizeof(buf) ?
                      sizeof(buf) : (size_t)(size - pos);
        ssize_t n = pread(fd, buf, want, pos);
        if (n < 0 && errno == EINTR)
            continue;
        if (n <= 0) {
            if (n == 0)
                errno = EIO;
            return -1;
        }
        gba_save_detect_feed(&detect, buf, (size_t)n);
        pos += n;
    }
    detected = gba_save_resolve(&detect, header);
    switch (detected) {
    case GBA_DETECT_SRAM:
        out->kind = 1u; out->bytes = 32768u; return 0;
    case GBA_DETECT_EEPROM:
        out->kind = 2u; out->bytes = 8192u; return 0;
    case GBA_DETECT_FLASH64:
        out->kind = 3u; out->bytes = 65536u; return 0;
    case GBA_DETECT_FLASH128:
        out->kind = 3u; out->bytes = 131072u; return 0;
    default:
        errno = EINVAL;
        return -1;
    }
}

static int policy_for_fd(const char *path, int fd, const struct stat *st,
                         const uint8_t *header, struct gba_save_policy *out, int verify_rom)
{
    int rc;
    if (!verify_rom && cache_get(path, st, out))
        return 0;
    if (!verify_rom && disk_get(path,fd,st,out)) {puts("GBA_POLICY_DISK_HIT");cache_put(path,st,out);return 0;}
    rc = scan_fd(fd, st->st_size, header, out);
    if (!rc) {
        struct stat after;
        struct gba_policy_cache_entry check={0};
        if(strlen(path)>=sizeof(check.path)||fstat(fd,&after))return -1;
        strcpy(check.path,path);check.device=st->st_dev;check.inode=st->st_ino;
        check.size=st->st_size;check.mtime=st->st_mtime;check.mtime_nsec=st->st_mtim.tv_nsec;
        check.ctime=st->st_ctime;check.ctime_nsec=st->st_ctim.tv_nsec;
        if(!same_file(&check,path,&after)){errno=EAGAIN;return -1;}
        cache_put(path, st, out);
        if(!strstr(path,"/.incoming-")){
            struct gba_save_policy cached;
            if(!verify_rom || !disk_get(path,fd,st,&cached) ||
               cached.kind!=out->kind || cached.bytes!=out->bytes)
                disk_put(path,fd,st,out);
        }
    }
    return rc;
}

int gba_save_policy_posix(const char *directory, const char *name,
                          struct gba_save_policy *out)
{
    struct stat st;
    char path[PATH_MAX];
    uint8_t header[192];
    int dirfd, fd, rc;
    if (!directory || !valid_name(name) || !out) {
        errno = EINVAL;
        return -1;
    }
    dirfd = open(directory, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
    if (dirfd < 0)
        return -1;
    fd = openat(dirfd, name, O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
    close(dirfd);
    if (fd < 0)
        return -1;
    if (fstat(fd, &st) || !S_ISREG(st.st_mode) ||
        st.st_size < 192 || st.st_size > 0x02000000 || !valid_header(fd, header)) {
        close(fd);
        errno = EINVAL;
        return -1;
    }
    if (snprintf(path, sizeof(path), "%s/%s", directory, name) >=
        (int)sizeof(path)) {
        close(fd);
        errno = ENAMETOOLONG;
        return -1;
    }
    /* Loading a game must not rely on file timestamps for save safety. */
    rc = policy_for_fd(path, fd, &st, header, out, 1);
    if (close(fd) && !rc) {
        errno = EIO;
        return -1;
    }
    return rc;
}

int gba_save_policy_path(const char *path, struct gba_save_policy *out)
{
    struct stat st;
    uint8_t header[192];
    int fd, rc;
    if (!path || !*path || !out) {
        errno = EINVAL;
        return -1;
    }
    fd = open(path, O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
    if (fd < 0)
        return -1;
    if (fstat(fd, &st) || !S_ISREG(st.st_mode) ||
        st.st_size < 192 || st.st_size > 0x02000000 || !valid_header(fd, header)) {
        close(fd);
        errno = EINVAL;
        return -1;
    }
    rc = policy_for_fd(path, fd, &st, header, out, 0);
    if (close(fd) && !rc) {
        errno = EIO;
        return -1;
    }
    return rc;
}
