#ifndef LYNX_K07_TV11_H
#define LYNX_K07_TV11_H

#include "../lynx_stage.h"
#include "../../ax7z020_linux/port/rom_source.h"
#include <strings.h>

struct k07_source {
    int fd;
    uint32_t length, skip;
    struct lnx_info info;
};

/* Only a known power-of-two size is eligible for a raw .lnx. Never
 * reinterpret a malformed LYNX header as a headerless cartridge. */
static inline int k07_open(int dir, const char *name, struct k07_source *s) {
    const char *dot = name ? strrchr(name,'.') : NULL;
    if (!dot || dot == name || strcasecmp(dot,".lnx")) return -1;
    s->fd = rom_open_at(dir,name,65536,1048576+64,&s->length);
    if (s->fd < 0) return -1;
    uint8_t h[LNX_HEADER];
    if (rom_read_at(s->fd,s->length,0,h,sizeof h)) goto bad;
    s->skip = 64;
    if (memcmp(h,"LYNX",4)) {
        if (s->length > 524288 || (s->length & (s->length-1))) goto bad;
        memset(h,0,sizeof h);
        memcpy(h,"LYNX",4);
        h[5] = s->length >> 16;
        h[8] = 1;
        s->skip = 0;
    }
    if (lnx_parse(h,sizeof h,s->length + 64 - s->skip,&s->info)) goto bad;
    return 0;
bad:
    close(s->fd);
    return -1;
}

static inline int k07_supported(int dir,const char *name) {
    struct k07_source s;
    if (k07_open(dir,name,&s)) return 0;
    close(s.fd);
    return 1;
}
#endif
