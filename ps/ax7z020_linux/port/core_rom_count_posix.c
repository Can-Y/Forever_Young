#define _POSIX_C_SOURCE 200809L
#include "core_rom_count_posix.h"
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include "../../common/sega_media.h"
#include <strings.h>
#include <sys/stat.h>

static int same_name(const char *a, const char *b)
{
    return a && b && !strcasecmp(a, b);
}

static int excluded(const struct core_profile *p, const char *name)
{
    if (p->id == 1u)
        return same_name(name, "DIAG.NES") ||
               same_name(name, "DIAGNOSTIC.NES") ||
               same_name(name, "SAVETEST.NES");
    if (p->id == 3u)
        return same_name(name, "GBA_SRAM_SMOKE.GBA") ||
               same_name(name, "GBA_DIAG_02CF8855.GBA") ||
               same_name(name, "GBA_TEST_BIOS_95E6.GBA");
    if (p->id == 6u)
        return same_name(name, "NEOGEO.ZIP");
    return 0;
}

static int has_suffix(const char *name, const char *suffix)
{
    size_t n, s;
    if (!name || !suffix)
        return 0;
    n = strlen(name);
    s = strlen(suffix);
    return n > s && !strcasecmp(name + n - s, suffix);
}

static int rom_name(const struct core_profile *p, const char *name)
{
    if (!p || !name || !name[0] || excluded(p, name))
        return 0;
    if (p->id == 4u)
        return has_suffix(name, ".sfc") || has_suffix(name, ".smc");
    if (p->id == 5u)
        return sega_media_mode(name) != SEGA_INVALID;
    if (p->id == 6u)
        return has_suffix(name, ".zip") || has_suffix(name, ".neo");
    return p->extension && has_suffix(name, p->extension);
}

int core_rom_count_posix_profile_filtered(const struct core_profile *profile,
                                          core_rom_count_filter filter,
                                          void *filter_ctx, uint64_t *count)
{
    DIR *dir;
    struct dirent *entry;
    uint64_t n = 0;
    int saved_errno;

    if (!profile || !count || !profile->rom_dir || !profile->rom_dir[0]) {
        errno = EINVAL;
        return -1;
    }
    *count = 0;
    dir = opendir(profile->rom_dir);
    if (!dir) {
        if (errno == ENOENT || errno == ENOTDIR)
            return 0;
        return -1;
    }
    errno = 0;
    while ((entry = readdir(dir)) != NULL) {
        struct stat st;
        if (!strcmp(entry->d_name, ".") || !strcmp(entry->d_name, ".."))
            continue;
        if (fstatat(dirfd(dir), entry->d_name, &st, AT_SYMLINK_NOFOLLOW)) {
            saved_errno = errno;
            (void)closedir(dir);
            errno = saved_errno;
            return -1;
        }
        if (!S_ISREG(st.st_mode) || !rom_name(profile, entry->d_name))
            continue;
        if (filter) {
            char path[1024];
            if (snprintf(path, sizeof(path), "%s/%s", profile->rom_dir,
                         entry->d_name) >= (int)sizeof(path)) {
                saved_errno = ENAMETOOLONG;
                (void)closedir(dir);
                errno = saved_errno;
                return -1;
            }
            if (filter(profile->id, path, filter_ctx) != 1) {
                errno = 0;
                continue;
            }
            errno = 0;
        }
        if (n == UINT64_MAX) {
            (void)closedir(dir);
            errno = EOVERFLOW;
            return -1;
        }
        ++n;
    }
    if (errno) {
        saved_errno = errno;
        (void)closedir(dir);
        errno = saved_errno;
        return -1;
    }
    if (closedir(dir))
        return -1;
    *count = n;
    return 0;
}

int core_rom_count_posix_profile(const struct core_profile *profile,
                                 uint64_t *count)
{
    return core_rom_count_posix_profile_filtered(profile, NULL, NULL, count);
}
