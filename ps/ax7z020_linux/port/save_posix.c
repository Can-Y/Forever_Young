#define _POSIX_C_SOURCE 200809L
#include "save_posix.h"
#include <errno.h>
#include <fcntl.h>
#include <stdatomic.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>
static atomic_uint sequence;
static int filename_ok(const char *name) {
    size_t n = 0;
    if (!name || !*name || !strcmp(name, ".") || !strcmp(name, "..")) return 0;
    for (; name[n]; n++) if (n >= 255 || (unsigned char)name[n] < 32 || name[n] == '/' || name[n] == '\\' || name[n] == ':') return 0;
    return 1;
}
int save_posix_commit(const char *directory, const char *filename, const void *data, size_t length) {
    int dir = -1, fd = -1, result = -1, renamed = 0; unsigned attempt; char tmp[64]; size_t offset = 0;
    if (!directory || !filename_ok(filename) || !data || !length) { errno = EINVAL; return -1; }
    dir = open(directory, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
    if (dir < 0) return -1;
    tmp[0] = 0;
    for (attempt = 0; attempt < 32; attempt++) {
        unsigned id = atomic_fetch_add(&sequence, 1);
        snprintf(tmp, sizeof tmp, ".fc-save-%08lx-%08x.tmp", (unsigned long)getpid(), id);
        fd = openat(dir, tmp, O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW | O_CLOEXEC, 0600);
        if (fd >= 0 || errno != EEXIST) break;
    }
    if (fd < 0) { tmp[0] = 0; goto out; }
    while (offset < length) {
        ssize_t n = write(fd, (const unsigned char *)data + offset, length - offset);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) { if (!n) errno = EIO; goto out; }
        offset += (size_t)n;
    }
    if (fsync(fd)) goto out;
    if (close(fd)) { fd = -1; goto out; }
    fd = -1;
    if (renameat(dir, tmp, dir, filename)) goto out;
    renamed = 1;
    result = fsync(dir) ? -2 : 0;
out:
    { int saved = errno; if (fd >= 0) (void)close(fd); if (tmp[0] && !renamed) (void)unlinkat(dir, tmp, 0); (void)close(dir); errno = saved; }
    return result;
}
int save_posix_load(const char *directory, const char *filename, void *data, size_t length) {
    int dir, fd, result = -1; struct stat st; size_t offset = 0;
    if (!directory || !filename_ok(filename) || !data || !length) { errno = EINVAL; return -1; }
    dir = open(directory, O_RDONLY | O_DIRECTORY | O_CLOEXEC); if (dir < 0) return -1;
    fd = openat(dir, filename, O_RDONLY | O_NOFOLLOW | O_CLOEXEC);
    if (fd < 0) { result = errno == ENOENT ? 1 : -1; (void)close(dir); return result; }
    if (fstat(fd, &st) || !S_ISREG(st.st_mode) || st.st_size < 0 || (uint64_t)st.st_size != length) goto out;
    while (offset < length) {
        ssize_t n = read(fd, (unsigned char *)data + offset, length - offset);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) goto out;
        offset += (size_t)n;
    }
    result = 0;
out:
    { int saved = errno; (void)close(fd); (void)close(dir); errno = saved; }
    return result;
}
