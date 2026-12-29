#ifndef LYNX_K07_LOADER_H
#define LYNX_K07_LOADER_H
#include "tv11.h"
#include "fw_sha256.h"

typedef int (*k07_command)(unsigned,unsigned,unsigned,unsigned *);
struct k07_ctx {
    const rom_window_ops *ops;
    struct k07_source source;
    k07_command command;
};
static inline int k07_held(void *arg) {
    struct k07_ctx *c=arg;
    return c->ops->held_and_drained(c->ops->ctx);
}
static inline int k07_read(void *arg,uint32_t offset,void *dst,size_t n) {
    struct k07_ctx *c=arg;
    return rom_read_at(c->source.fd,c->source.length,offset,dst,n);
}
static inline int k07_flush(void *arg,void *dst,size_t n) {
    struct k07_ctx *c=arg;
    return c->ops->flush(c->ops->ctx,dst,n);
}
static inline int k07_set(void *arg,uint32_t base,uint32_t mask,int config) {
    struct k07_ctx *c=arg;
    return c->command(3,base,mask|((uint32_t)config<<24),NULL);
}
static inline int k07_inv(void *arg) {
    struct k07_ctx *c=arg;
    return c->command(4,0,0,NULL);
}
static inline int k07_boot(const char *folder,uint8_t *boot) {
    static const uint8_t expected[32]={
        0xc2,0x6a,0x36,0xc1,0x99,0x0b,0xcf,0x84,0x11,0x55,0xe5,0xa6,0xfe,0xa4,0xd2,0xee,
        0x1a,0x4d,0x53,0xb3,0xcc,0x77,0x2e,0x70,0xf2,0x57,0xa9,0x62,0xad,0x43,0xb3,0x83};
    uint32_t size;
    int fd=rom_open(folder,"boot.rom",512,512,&size);
    if(fd<0)return -1;
    int rc=rom_read_at(fd,size,0,boot,512);
    close(fd);
    if(rc)return -1;
    fw_sha256 hash;
    uint8_t actual[32];
    fw_sha256_init(&hash);
    fw_sha256_update(&hash,boot,512);
    fw_sha256_finish(&hash,actual);
    return memcmp(actual,expected,32) ? -1 : 0;
}
static inline int k07_stage(int dir,const char *name,const char *bios_dir,
        const rom_window_ops *ops,k07_command command,void *window,size_t cap,
        uint32_t *bytes,uint32_t *mask) {
    if(!bytes || !mask)return -1;
    *bytes=*mask=0;
    if(!ops || !ops->held_and_drained || !ops->flush || !command || !window)return -1;
    struct k07_ctx c={.ops=ops,.command=command};
    unsigned id=0;
    if(k07_held(&c)!=1 || command(0x7d,0,0,&id) || id!=0x4c4e5831u)return -2;
    uint8_t boot[512];
    if(k07_boot(bios_dir,boot) || k07_open(dir,name,&c.source))return -1;
    rom_window_ops local={&c,k07_held,k07_read,k07_flush,k07_set,k07_inv};
    uint32_t n,m;
    int rc=rom_window_stage(&local,c.source.skip,c.source.info.bytes,c.source.info.config,
                            window,cap,LNX_BASE,&n,&m);
    close(c.source.fd);
    if(rc || n!=c.source.info.bytes || m!=c.source.info.mask)return -1;
    for(unsigned i=0;i<512;i++)
        if(k07_held(&c)!=1 || command(7,i,boot[i],NULL))return -2;
    if(k07_held(&c)!=1)return -2;
    *bytes=n; *mask=m;
    return 0;
}
#endif
