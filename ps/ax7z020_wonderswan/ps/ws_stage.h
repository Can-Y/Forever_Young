#ifndef AX7020_WS_STAGE_H
#define AX7020_WS_STAGE_H
#include <stdint.h>
#include <stddef.h>
#include "../../common/rom_window.h"
#include "../../ax7z020_sms/ps/sms_mailbox_client.h"

/* A single lease covers both slices of resident_menu's 32 MiB mapping.
 * held must verify the same owner/epoch, capture retirement and cartridge idle.
 * sync_device must cover the requested range, including the SRAM slice. */
typedef struct {
    void *ctx;
    int (*held)(void *);
    int (*sync_device)(void *, void *, size_t);
    sms_mailbox_client *mail;
    uint8_t *window;
    size_t capacity;
    uint32_t base;
} ws_lease;

enum { WS_ROM_BASE = 0x08000000, WS_SAVE_OFFSET = 0x01000000 };
enum { WS_AUTO, WS_LANDSCAPE, WS_CW, WS_CCW };
enum { WS_60, WS_50, WS_NATIVE };

/* Does not issue START. The TV11 backend arms capture before opcode 5. */
int ws_stage_at(const ws_lease *lease, int games_fd, const char *name, int bios_fd,
                unsigned rotation, unsigned rate, const uint8_t *save, size_t save_len);
typedef struct {uint32_t bytes, sram; unsigned color;} ws_cart_info;
int ws_stage_info_at(const ws_lease *lease, int games, const char *name, int bios,
                     unsigned rotation, unsigned rate, ws_cart_info *info);
#endif
