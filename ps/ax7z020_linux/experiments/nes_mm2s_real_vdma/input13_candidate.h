#ifndef INPUT13_CANDIDATE_H
#define INPUT13_CANDIDATE_H
#include "gpio9.h"
#include "gpio13out.h"
#include "input_abi.h"
#include "usb_pad_evdev.h"
#include <stdint.h>
/* The old ABI13 path is retained only as a transport fallback. The active
 * path is selected from the core profile/mask; no core width is stored here.
 * Caller owns the platform lease and the DMA mode change. */
struct input13 {struct gpio9 physical;struct gpio13out output;struct usb_pad_evdev usb;
 int physical_open;unsigned active_bits;unsigned heartbeat,full;uint64_t next_ms;
 const struct input_abi_profile *profile;uint32_t core_mask;
 int memfd,split32,snes_layout,neogeo_layout;volatile uint8_t *buttons32,*control32;};
int input13_open(struct input13 *);
int input13_bind_profile(struct input13 *,const struct input_abi_profile *,
                         uint32_t);
int input13_bind_core(struct input13 *,unsigned);
int input13_split32_present(void);
/* Set only while the display DMA is stopped and drained; input13_read emits
 * the new value on its next poll. The caller must wait for hardware mode ACK. */
int input13_full(struct input13 *,unsigned);
int input13_read(void *,uint32_t *);
int input13_unbind(struct input13 *);
int input13_rebind_physical(struct input13 *);
void input13_close(struct input13 *);
#endif
