#ifndef SNES_MM2S_MAILBOX_H
#define SNES_MM2S_MAILBOX_H
#include <stdint.h>
#include "dfx_cmd_driver.h"
/* Experimental, single-owner mailbox. Buffer indices 0/1 must match the
 * hardware's 0x0e800000/0x0e840000 decode. The caller must recover the whole
 * platform after unknown completion; no implicit retry or reset is safe. */
typedef struct { struct dfx_cmd_device *dev; uint32_t frame[2]; unsigned pending,word; int failed; } snes_mm2s_mailbox;
int snes_mm2s_mailbox_init(snes_mm2s_mailbox *,struct dfx_cmd_device *,uint32_t,uint32_t);
/* 0 pending, 1 completed, negative failure. Enter only with MM2S stopped and drained. */
int snes_mm2s_mailbox_enter(snes_mm2s_mailbox *);
/* Exit only after MM2S has stopped and every read retired; clear any active
 * fence first with prepare(). Both actions remain asynchronous. */
int snes_mm2s_mailbox_exit(snes_mm2s_mailbox *);
int snes_mm2s_mailbox_prepare(void *,uint32_t);
int snes_mm2s_mailbox_retire(void *,uint32_t);
#endif
