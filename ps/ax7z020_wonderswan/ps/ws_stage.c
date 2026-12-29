#define _POSIX_C_SOURCE 200809L
#include "ws_stage.h"
#include "../../ax7z020_linux/port/rom_source.h"
#include <strings.h>

struct source {
    const ws_lease *lease;
    int fd;
    uint32_t size;
};

static int held(void *ctx) {
    const ws_lease *l = ((struct source *)ctx)->lease;
    return !l->mail->quarantined && l->held(l->ctx) == 1;
}

static int command(struct source *s, uint8_t op, uint32_t addr, uint32_t data,
                   uint8_t strb, uint32_t *out) {
    return !held(s) || sms_mailbox_command(s->lease->mail,op,addr,data,strb,out)
           || !held(s) ? -1 : 0;
}

static int read_cart(void *ctx, uint32_t off, void *dst, size_t n) {
    struct source *s = ctx;
    return held(s) ? rom_read_at(s->fd,s->size,off,dst,n) : -1;
}

static int sync_range(void *ctx, void *dst, size_t n) {
    struct source *s = ctx;
    return held(s) ? s->lease->sync_device(s->lease->ctx,dst,n) : -1;
}

static int set_rom(void *ctx, uint32_t base, uint32_t mask, int mode) {
    uint32_t value;
    return mode || base != WS_ROM_BASE ? -1 : command(ctx,ROM_V1_SET,base,mask,15,&value);
}

static int invalidate(void *ctx) {
    uint32_t value;
    return command(ctx,ROM_V1_INVALIDATE,0,0,0,&value);
}

static int stage(struct source *s, int bios_dir, int wsc, unsigned rotation,
                 unsigned rate, const uint8_t *save, size_t save_len, ws_cart_info *info) {
    static const size_t sizes[] = {0,8192,32768,131072,262144,524288};
    const ws_lease *l = s->lease;
    uint8_t tail[10], boot[8192];
    uint32_t value, bytes, mask, length;
    if ((s->size & (s->size-1)) || s->size > l->capacity ||
        read_cart(s,s->size-10,tail,sizeof tail) || tail[5] > 5 || (tail[7]&1)) return -1;
    size_t n = sizes[tail[5]];
    if ((save && n != save_len) || (!save && save_len) ||
        (n && l->capacity < WS_SAVE_OFFSET+n)) return -1;
    unsigned color = wsc || (tail[1]&1);
    uint32_t len = color ? 8192 : 4096;
    int fd = rom_open_at(bios_dir,color ? "boot1.rom" : "boot.rom",len,len,&length);
    if (fd < 0) return -1;
    int rc = rom_read_at(fd,length,0,boot,len);
    close(fd);
    if (rc || command(s,ROM_V1_PROBE,0,0,0,&value) || value != ROM_V1_MAGIC ||
        command(s,0x7d,0,0,0,&value) || value != 0x57535432u ||
        command(s,1,0,0,0,&value) || (value & 0xf7u) != 5u) return -1;
    if (n) {
        uint8_t *p = l->window + WS_SAVE_OFFSET;
        if (!held(s)) return -1;
        if (save) memmove(p,save,n); else memset(p,0xff,n);
        if (sync_range(s,p,n)) return -1;
    }
    rom_window_ops io = {s,held,read_cart,sync_range,set_rom,invalidate};
    if (rom_window_stage(&io,0,s->size,0,l->window,l->capacity,l->base,&bytes,&mask)
        || memcmp(l->window+bytes-10,tail,10)) return -1;
    uint32_t cfg = tail[4] | (tail[5]<<8) | (color<<16) | (rotation<<17) | (rate<<19);
    if (command(s,0x30,0,cfg,15,&value)) return -1;
    for (unsigned i=0; i<len; i+=2)
        if (command(s,0x31,i,boot[i] | (boot[i+1]<<8),3,&value)) return -1;
    if (command(s,1,0,0,0,&value) || (value & 0xf7u) != 0x85u) return -1;
    if (info) *info=(ws_cart_info){bytes,(uint32_t)n,color};
    return 0;
}

static int load_at(const ws_lease *l, int games_fd, const char *name, int bios_fd,
                unsigned rotation, unsigned rate, const uint8_t *save, size_t save_len, ws_cart_info *info) {
    if (!l || !l->mail || !l->held || !l->sync_device || !l->window ||
        l->base != WS_ROM_BASE || rotation > WS_CCW || rate > WS_NATIVE || !name) return -1;
    const char *ext = strrchr(name,'.');
    if (!ext || ext==name || (strcasecmp(ext,".ws") && strcasecmp(ext,".wsc"))) return -1;
    struct source s = {l,-1,0};
    if (!held(&s)) return -1;
    s.fd = rom_open_at(games_fd,name,65536,ROM_V1_MAX,&s.size);
    if (s.fd < 0) return -1;
    int rc = stage(&s,bios_fd,!strcasecmp(ext,".wsc"),rotation,rate,save,save_len,info);
    close(s.fd);
    return rc;
}

int ws_stage_at(const ws_lease *l, int games, const char *name, int bios,
                unsigned rotation, unsigned rate, const uint8_t *save, size_t save_len) {
    return load_at(l,games,name,bios,rotation,rate,save,save_len,NULL);
}
int ws_stage_info_at(const ws_lease *l, int games, const char *name, int bios,
                     unsigned rotation, unsigned rate, ws_cart_info *info) {
    if (!info) return -1;
    *info=(ws_cart_info){0};
    return load_at(l,games,name,bios,rotation,rate,NULL,0,info);
}
