#ifndef AX7020_USB_PAD_EVDEV_H
#define AX7020_USB_PAD_EVDEV_H
#include "usb_pad.h"
#include "edges.h"
#include <stdint.h>
struct usb_pad_evdev {
 int fd;
 struct usb_pad pad;
 uint64_t next_scan_ms;
 uint64_t ready_at_ms;
 unsigned settling;
 unsigned vendor,product;
 struct states27 pending;
 char path[32];
 uint32_t combined,rx_bits,second,port26,trigger_bits;
 uint64_t trigger_next;
};
unsigned pad26_labels(void);
int rx_share_init(void);
void rx_context(unsigned mode);
unsigned rx_publish(uint64_t now);
void rx_release(void);
void usb_pad_evdev_init(struct usb_pad_evdev *);
void usb_pad_evdev_close(struct usb_pad_evdev *);
/* No controller is a non-error and produces zero levels. A disconnected
 * controller releases all buttons; discovery is retried without blocking. */
int usb_pad_evdev_poll(struct usb_pad_evdev *,uint64_t now_ms,uint32_t *levels);
int usb_pad_evdev_poll_extended(struct usb_pad_evdev *,uint64_t now_ms,uint32_t *levels);
#endif
