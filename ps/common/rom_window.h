#ifndef AX7020_ROM_WINDOW_H
#define AX7020_ROM_WINDOW_H
#include <stdint.h>
#include <stddef.h>

/* ROM1 uses the resident mailbox, video capture and ABI32 input shell.
 * Board code supplies the leased physical window. No address comes from SD. */
#define ROM_V1_PROBE 0x7eu
#define ROM_V1_MAGIC 0x524f4d31u
#define ROM_V1_SET 3u
#define ROM_V1_INVALIDATE 4u
#define ROM_V1_MAX 0x1000000u
typedef struct {
    void *ctx;
    int (*held_and_drained)(void *);
    int (*read_at)(void *,uint32_t,void *,size_t);
    int (*flush)(void *,void *,size_t);
    int (*set_rom)(void *,uint32_t,uint32_t,int);
    int (*invalidate)(void *);
} rom_window_ops;

static inline int rom_window_stage(const rom_window_ops *ops,uint32_t skip,uint32_t size,
                                   int mode,void *buffer,size_t cap,uint32_t base,
                                   uint32_t *bytes,uint32_t *mask){
    if(bytes)*bytes=0;
    if(mask)*mask=0;
    if(!ops || !ops->held_and_drained || !ops->read_at || !ops->flush ||
       !ops->set_rom || !ops->invalidate || !bytes || !mask || !buffer ||
       !size || size>ROM_V1_MAX || skip>UINT32_MAX-size || (base&7u))return -1;
    uint32_t span=1;
    while(span<size)span<<=1;
    if(span>cap || base>UINT32_MAX-(span-1))return -1;
    unsigned char *dst=buffer;
    for(uint32_t off=0;off<size;){
        uint32_t n=size-off>4096?4096:size-off;
        if(ops->held_and_drained(ops->ctx)!=1 || ops->read_at(ops->ctx,skip+off,dst+off,n))return -1;
        off+=n;
    }
    if(ops->held_and_drained(ops->ctx)!=1)return -1;
    for(uint32_t off=size;off<span;off++)dst[off]=0xff;
    if(ops->flush(ops->ctx,dst,span) || ops->held_and_drained(ops->ctx)!=1 ||
       ops->set_rom(ops->ctx,base,span-1,mode) || ops->held_and_drained(ops->ctx)!=1 ||
       ops->invalidate(ops->ctx) || ops->held_and_drained(ops->ctx)!=1)return -1;
    *bytes=size;
    *mask=span-1;
    return 0;
}
#endif
