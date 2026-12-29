/* User-supplied Bootix DMG. Read once per GB boot, never execute on PS. */
#define _GNU_SOURCE
#include "gb_bootix_dmg.h"
#include "fw_sha256.h"
#include <fcntl.h>
#include <sys/stat.h>
#include <string.h>
#include <unistd.h>

int load_bootix(uint8_t destination[256]) {
    static const uint8_t expected[32] = {195,19,67,82,128,221,168,204,250,224,120,108,113,89,170,183,145,160,9,48,96,81,1,198,71,121,79,100,191,161,123,94};
    struct stat st;
    int fd = open("/mnt/sd/bios/GB/bootix_dmg.bin", O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC);
    if (fd < 0) return -1;
    int ok = !fstat(fd, &st) && S_ISREG(st.st_mode) && st.st_size == 256 &&
             read(fd, destination, 256) == 256;
    close(fd);
    if (!ok) return -1;
    fw_sha256 h;
    uint8_t digest[32];
    fw_sha256_init(&h);
    fw_sha256_update(&h, destination, 256);
    fw_sha256_finish(&h, digest);
    return memcmp(expected, digest, 32) ? -1 : 0;
}
