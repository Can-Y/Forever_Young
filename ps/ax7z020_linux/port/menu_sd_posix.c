#include "../../common/core_count.h"
#ifndef _FILE_OFFSET_BITS
#define _FILE_OFFSET_BITS 64
#endif
#define _POSIX_C_SOURCE 200809L
#include "menu.h"
#include "menu_sd.h"
#include "core_compat.h"
int k06_supported(const char *);
#include "core_packages.h"
#include "rom_catalog.h"
#ifdef AX7020_CPS_TV11
#include "cps_profiles.h"
#endif
#ifdef AX7020_CORE_PACKAGES
#include "../../ax7z020_md/ps/md_rom_posix.h"
#include "../../ax7z020_lynx/k07/tv11.h"
#endif
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../../common/sega_media.h"
#include <strings.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

/* Keep legacy menu-only test/build links working when the core capability
 * module is not part of that image. The resident menu always links the
 * strong core_compat.c implementation. */
#if defined(__GNUC__)
__attribute__((weak))
#endif
int core_compat_supported(unsigned core, const char *path)
{
    (void)core;
    (void)path;
    return 1;
}

enum { INDEX_NAME_MAX = 64 };
static char (*names)[INDEX_NAME_MAX + 1];
static size_t name_count, name_capacity;
static int valid;
static _Thread_local int last_error;
struct cached_core_index {
    char root[PATH_MAX];
    char (*names)[INDEX_NAME_MAX + 1];
    size_t count, capacity;
#ifdef AX7020_SEGA_SHARED
    size_t dedicated;
#endif
    int valid;
};
static struct cached_core_index cached[MENU_SLOT_MAX+1];

static const char *classic_title(const char *name) {
#define NEO_CART(file,title,...) if(!strcasecmp(name,file))return title ".neo";
#include "neo_classics.inc"
#undef NEO_CART
    return NULL;
}
static int compare_cart_names(const void *a,const void *b) {
    const char *x=a,*y=b;
    if(!strncasecmp(x,"kof",3) && !strncasecmp(y,"kof",3)){
        int n=atoi(x+3),m=atoi(y+3);
        if(n>=94 && n<=99)n+=1900;
        if(m>=94 && m<=99)m+=1900;
        if(n!=m)return (n>m)-(n<m);
    }
    return strcasecmp(a,b);
}
static void clear_index(void) {
    free(names); names = NULL; name_count = name_capacity = 0; valid = 0;
}
static int append_value(char (**dst)[INDEX_NAME_MAX + 1], size_t *count,
                        size_t *capacity, const char *name) {
    char (*next)[INDEX_NAME_MAX + 1]; size_t cap;
    if (strlen(name)>INDEX_NAME_MAX) return -1;
    if (*count == *capacity) {
        cap = *capacity ? *capacity * 2 : 32;
        if (cap < *capacity || cap > SIZE_MAX / sizeof(*next)) return -1;
        next = realloc(*dst, cap * sizeof(*next));
        if (!next) return -1;
        *dst = next; *capacity = cap;
    }
    memcpy((*dst)[*count], name, strlen(name) + 1); (*count)++;
    return 0;
}
static int append_name(const char *name) {
    return append_value(&names, &name_count, &name_capacity, name);
}
static int test_rom(unsigned core, const char *name) {
    if (core == 1 && (!strcasecmp(name, "DIAG.NES") || !strcasecmp(name, "DIAGNOSTIC.NES") || !strcasecmp(name, "SAVETEST.NES"))) return 1;
    if (core == 3 && (!strcasecmp(name, "GBA_SRAM_SMOKE.GBA") || !strcasecmp(name, "GBA_DIAG_02CF8855.GBA") || !strcasecmp(name, "GBA_TEST_BIOS_95E6.GBA"))) return 1;
    return 0;
}
static int has_cover(const char *root, unsigned core, const char *name) {
    struct rom_target target;
    if(rom_target_at(core,&target))return 0;
    char path[PATH_MAX]; struct stat st; size_t n = strlen(name), e = 4u, i;
    const char *ext = NULL;
    if (core < 1u || core > AX7020_CORE_COUNT) return 0;
    if (core == 2u) e = 3u;
    if (core == 1u) ext = ".nes";
    else if (core == 2u) ext = ".gb";
    else if (core == 7u) ext = ".gbc";
    else if (core == 3u) ext = ".gba";
    else if (core == 4u) ext = n >= 4u && !strcasecmp(name+n-4u, ".smc") ? ".smc" : ".sfc";
    else if (core == 5u) {
        int mode = sega_media_mode(name);
        if (mode == SEGA_INVALID) return 0;
#ifdef AX7020_SEGA_SLOTS
        if (mode != SEGA_SMS) return 0;
#endif
        ext = strrchr(name, '.');
        e = strlen(ext);
    }
    else ext = n >= 4u && !strcasecmp(name+n-4u, ".zip") ? ".zip" : ".neo";
    if (n <= e || n > INDEX_NAME_MAX || strcasecmp(name+n-e, ext)) return 0;
    if (core != 4 && (n > MENU_NAME_MAX || n - e > 28)) return 0;
    for (i = 0; i < n; i++) if ((unsigned char)name[i] < 32 || (unsigned char)name[i] >= 127) return 0;
    if (core == 4 || core == 7 || (core == 5 && e == 3)) return !strpbrk(name,"/\\:");
    if (snprintf(path, sizeof path, "%s/%s/%.*s.bmp", root, target.art, (int)(n-e), name) >= (int)sizeof path) { errno = ENAMETOOLONG; return -1; }
    if (lstat(path, &st) == 0) return S_ISREG(st.st_mode) ? 1 : 0;
    if (errno == ENOENT || errno == ENOTDIR) return 0;
    return -1;
}
static uint64_t clock_ms(void)
{
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC, &ts))
        return 0;
    return (uint64_t)ts.tv_sec * 1000u + (uint64_t)ts.tv_nsec / 1000000u;
}

#ifdef TV18_INDEX
#include "library_index.inc"
#include "k02.h"
#endif
static int scan_game_dir(unsigned slot,const char *root,struct cached_core_index *index,
                         struct rom_target target,int folder)
{
    unsigned core=target.backend;
    char path[PATH_MAX],file_path[PATH_MAX];
    DIR *dir;
    struct dirent *ent;
    struct stat st;
    int cover,rc=-1;
#ifdef AX7020_CORE_PACKAGES
    const struct core_package *pkg=package_get(slot);
#else
    (void)slot;
#endif
#ifdef AX7020_SEGA_SHARED
    if(slot==5)sega_paths(&target,folder);
#else
    (void)folder;
#endif
    size_t len=strlen(target.games);
    if(len && target.games[len-1]=='/')target.games[len-1]=0;
    if (snprintf(path, sizeof(path), "%s/%s", root, target.games) >=
        (int)sizeof(path)) {
        last_error = ENAMETOOLONG;
        return -1;
    }
#ifdef AX7020_CORE_PACKAGES
    if(pkg
#ifdef AX7020_SEGA_SHARED
       || slot==5
#endif
    ){
        int fd=open(path,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
        if(fd<0 && errno==ENOENT){
            return 0;
        }
        dir=fd<0?NULL:fdopendir(fd);
        if(fd>=0 && !dir)close(fd);
    }else
#endif
    dir = opendir(path);
    if (!dir) {
        last_error = errno;
        return -2;
    }
#ifdef TV18_INDEX
    struct idx hint;
    idx_begin(&hint,root,&target,pkg);
#endif
    for (;;) {
#ifdef TV18_INDEX
        /* The worker may publish a different slot here, never a partial one. */
        int saved_error=last_error;
        menu_async_checkpoint();
        last_error=saved_error;
#endif
        errno = 0;
        ent = readdir(dir);
        if (!ent) {
            if (errno)
                last_error = errno;
            else
                rc = 0;
            break;
        }
#ifdef AX7020_NEO_IMAGE
        if (core == 6u && !classic_title(ent->d_name) && strcasecmp(ent->d_name, "bstars-aes.neo") &&
            strcasecmp(ent->d_name, "kof94-aes.neo") &&
            strcasecmp(ent->d_name, "kof95-aes.neo") &&
            strcasecmp(ent->d_name, "kof96-aes.neo") &&
            strcasecmp(ent->d_name, "kof97-aes.neo") &&
            strcasecmp(ent->d_name, "kof98-aes.neo") &&
            strcasecmp(ent->d_name, "kof99-aes.neo") &&
            strcasecmp(ent->d_name, "kof2000-aes.neo") &&
            strcasecmp(ent->d_name, "kof2001-aes.neo") &&
            strcasecmp(ent->d_name, "kof2002-aes.neo") &&
            strcasecmp(ent->d_name, "kof2003-aes.neo"))
            continue;
#endif
        if (!strcmp(ent->d_name, ".") || !strcmp(ent->d_name, "..") ||
            test_rom(core, ent->d_name) ||
            (core == 6u && !strcasecmp(ent->d_name, "NEOGEO.ZIP")))
            continue;
#ifdef AX7020_CORE_PACKAGES
#ifdef AX7020_SEGA_SHARED
        if(slot==5){
            int mode=sega_media_mode(ent->d_name);
            if(mode<0 || (folder!=SEGA_SMS && mode!=folder))continue;
            /* A dedicated copy wins over the same filename in games/SMS. */
            if(folder==SEGA_SMS && mode!=SEGA_SMS){
                size_t i=0;
                while(i<index->dedicated && strcasecmp(index->names[i],ent->d_name))i++;
                if(i<index->dedicated)continue;
            }
        }
#endif
        if(pkg){
            const char *name=ent->d_name,*dot=strrchr(name,'.');
            if(!strcmp(pkg->id,"PSX") && !k02_known(name))continue;
            if(!dot || dot==name || !package_extension_matches(pkg,dot) ||
               strlen(name)>INDEX_NAME_MAX || strpbrk(name,"/\\:") ||
               (core!=4 && dot-name>28))continue;
            const unsigned char *q=(const unsigned char *)name;
            while(*q>=32 && *q<127)q++;
            if(*q)continue;
        }
#endif
#ifdef TV18_INDEX
        if(!pkg && core==1){
            const char *ext=strrchr(ent->d_name,'.');
            if(!ext || strcasecmp(ext,".nes"))continue;
        }
#endif
        if (fstatat(dirfd(dir), ent->d_name, &st, AT_SYMLINK_NOFOLLOW)) {
            last_error = errno;
            break;
        }
        if (!S_ISREG(st.st_mode))
            continue;
        if (snprintf(file_path, sizeof(file_path), "%s/%s", path,
                     ent->d_name) >= (int)sizeof(file_path)) {
            last_error = ENAMETOOLONG;
            break;
        }
#ifdef TV18_INDEX
        if(strlen(ent->d_name)>INDEX_NAME_MAX)continue;
        struct idx_entry entry={0};
        strcpy(entry.name,ent->d_name);
        entry.size=st.st_size;
        entry.seconds=st.st_mtim.tv_sec;
        entry.nanos=(uint32_t)st.st_mtim.tv_nsec;
        int hit=idx_lookup(&hint,&entry);
        if(hit)hint.hits++;
        else hint.miss++;
        if(!hit){
#endif
#ifdef AX7020_CORE_PACKAGES
        if(pkg && !strcmp(pkg->id,"FDS")){
            if(!k06_supported(file_path))continue;
        }else if(pkg && pkg->linear){
            if(st.st_size<=0 || (uint64_t)st.st_size>target.limit)continue;
            if((!strcmp(pkg->id,"NGP") || !strcmp(pkg->id,"NGPC")) &&
                st.st_size!=524288 && st.st_size!=1048576 &&
                st.st_size!=2097152 && st.st_size!=4194304)continue;
#ifdef AX7020_CPS_TV11
            if(pkg->cps && !cps_profile_file(pkg->cps,dirfd(dir),ent->d_name))continue;
#endif
            if(package_lynx(pkg) && !k07_supported(dirfd(dir),ent->d_name))continue;
            if(pkg->mega_drive && !md_supported_profile(dirfd(dir),ent->d_name,pkg->md_v8))continue;
        }else
#endif
        if (!core_compat_supported(core, file_path))
            continue;
#ifdef TV18_INDEX
        }
        idx_add(&hint,&entry);
#endif
#ifdef AX7020_CORE_PACKAGES
        if(pkg)cover=1; /* The TV shelf draws a title when no artwork exists. */
        else
#endif
        cover = core == 6u ? 1 : has_cover(root, core, ent->d_name);
        if (cover < 0) {
            last_error = errno;
            break;
        }
        if (cover && append_value(&index->names, &index->count,
                                  &index->capacity, ent->d_name)) {
            last_error = ENOMEM;
            break;
        }
    }
    if (closedir(dir) && !last_error) {
        last_error = errno;
        rc = -1;
    }
#ifdef TV18_INDEX
    idx_finish(&hint,!rc && !last_error);
#endif
    return rc;
}

#ifdef AX7020_SEGA_SHARED
/* All dedicated files precede the compatibility directory. The index is
 * immutable once published, including while the shelf copies its job. */
int menu_sega_folder(unsigned index){
    const struct cached_core_index *library=&cached[5];
    return library->valid && index<library->dedicated ?
           sega_media_mode(library->names[index]) : SEGA_SMS;
}
#endif

static int build_core_index(unsigned slot, const char *root)
{
    unsigned core=package_backend(slot);
    struct rom_target target;
    if(rom_target_at(slot,&target))return -1;
    struct cached_core_index *index;
    uint64_t started, finished;
    int rc=0;

    if (core < 1u || core > AX7020_CORE_COUNT || !root || !*root)
        return -1;
    index = &cached[slot];
    if (index->valid && !strcmp(index->root, root))
        return 0;
    free(index->names);
    memset(index, 0, sizeof(*index));
    last_error = 0;
    if (strlen(root) >= sizeof(index->root)) {
        last_error = ENAMETOOLONG;
        return -1;
    }
    started = clock_ms();
#ifdef AX7020_SEGA_SHARED
    if(slot==5){
        rc=scan_game_dir(slot,root,index,target,SEGA_GG);
        if(!rc)rc=scan_game_dir(slot,root,index,target,SEGA_SG1000);
        index->dedicated=index->count;
    }
#endif
    if(!rc)rc=scan_game_dir(slot,root,index,target,SEGA_SMS);
    finished = clock_ms();
    if (started && finished >= started) {
        printf("RESIDENT_PREWARM core=%u files=%llu elapsed_ms=%llu rc=%d slot=%u\n",
               core, (unsigned long long)index->count,
               (unsigned long long)(finished - started), rc, slot);
        fflush(stdout);
    }
    if (rc || last_error) {
        free(index->names);
        memset(index, 0, sizeof(*index));
        return -3;
    }
    if(core==6u && index->count>1)
        qsort(index->names,index->count,sizeof *index->names,compare_cart_names);
    memcpy(index->root, root, strlen(root) + 1u);
    index->valid = 1;
    return 0;
}

#ifdef AX7020_GAME_IMPORT
/* Called on the home page once the indexing worker has joined. */
void menu_invalidate_cores(unsigned mask){
    for(unsigned i=1;i<=package_count();i++)if(mask&(1u<<(i-1)))cached[i].valid=0;
}
#endif
int menu_sd_last_error(void) { return last_error; }
int menu_prewarm_sd_for_core(unsigned core)
{
    const char *root = getenv("AX7020_GAME_ROOT");
    if (!root || !*root)
        root = "/mnt/sd";
    return build_core_index(core, root);
}
uint64_t menu_cached_rom_count(unsigned core)
{
    return core >= 1u && core <= package_count() && cached[core].valid ?
           cached[core].count : 0u;
}
#ifdef TV11_SHELF
#include "shelf.h"
#include "menu_async.h"
const char *shelf_index_name(unsigned slot,unsigned index){
    /* Acquire the worker's published index. Ignore partial or stale slots. */
    if(!slot || slot>package_count() || menu_async_state(slot)!=1)return NULL;
    const struct cached_core_index *c=&cached[slot];
    return c->valid && index<c->count?c->names[index]:NULL;
}
#endif
/* Only shorten the on-screen label. All loads use the full indexed path. */
static int add_label(unsigned core,const char *name) {
    size_t n=strlen(name);
    if(core==6u && classic_title(name))return menu_add(classic_title(name));
    if(core==6u && n==15 && !strncasecmp(name,"kof200",6) && !strcasecmp(name+7,"-aes.neo")){
        char title[]="KOF 2000.neo";
        title[7]=name[6];
        return menu_add(title);
    }
    if(core==6u && n==13 && !strncasecmp(name,"kof9",4) && !strcasecmp(name+5,"-aes.neo")){
        char title[]="KOF 94.neo";
        title[5]=name[4];
        return menu_add(title);
    }
    if (core!=4 || n<=MENU_NAME_MAX) return menu_add(name);
    char label[MENU_NAME_MAX+1];
    memcpy(label,name,25);
    memcpy(label+25,"...",3);
    memcpy(label+28,name+n-4,5);
    return menu_add(label);
}
int menu_scan_sd_for_core(unsigned slot) {
    unsigned core=package_backend(slot);
    const char *root = getenv("AX7020_GAME_ROOT");
    size_t i;
    uint64_t started, finished;
    clear_index(); last_error = 0;
    if (menu_select_core(core) || core < 1u || core > AX7020_CORE_COUNT) {
        menu_reset(); last_error = EINVAL; return -1;
    }
    if (!root || !*root)
        root = "/mnt/sd";
    started = clock_ms();
    if (build_core_index(slot, root)) {
        menu_reset();
        return -3;
    }
    menu_reload_begin();
    for (i = 0; i < cached[slot].count; ++i) {
        if (add_label(core,cached[slot].names[i]) != 1 ||
            append_name(cached[slot].names[i])) {
            last_error = ENOMEM;
            clear_index();
            menu_reset();
            return -3;
        }
    }
    finished = clock_ms();
    if (started && finished >= started) {
        printf("RESIDENT_SCAN core=%u files=%llu elapsed_ms=%llu cached=1\n",
               core, (unsigned long long)name_count,
               (unsigned long long)(finished - started));
        fflush(stdout);
    }
    valid = 1;
    return 0;
}
int menu_scan_sd(void) { return menu_scan_sd_for_core(1); }
int menu_refresh_page(void) {
    size_t i;
    if (!valid) return menu_scan_sd_for_core(menu_core());
    menu_reload_begin();
    for (i = 0; i < name_count; i++) (void)add_label(menu_core(),names[i]);
    return 0;
}
const char *menu_index_name(uint32_t index) { return valid && index < name_count ? names[index] : NULL; }
