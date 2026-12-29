#ifndef AX7020_USB_PAD_H
#define AX7020_USB_PAD_H
#include <stdint.h>
/* Nine-bit physical-controller ABI: A, B, Select, Start, Up, Down,
 * Left, Right, Menu/OK. Values are published at SYN_REPORT boundaries. */
struct usb_pad {
 unsigned char south,east,select,west,start,north,mode,shoulder_l,shoulder_r;
 unsigned char up,down,left,right;
 int hat_x,hat_y,axis_x,axis_y,xmin,xmax,ymin,ymax;
 unsigned x_valid,y_valid,dropped;
 uint32_t published, published_snes;
};
void usb_pad_init(struct usb_pad *);
void usb_pad_reset(struct usb_pad *);
int usb_pad_axis_config(struct usb_pad *,unsigned axis,int min,int max);
int usb_pad_event(struct usb_pad *,unsigned type,unsigned code,int value);
int usb_pad_needs_resync(const struct usb_pad *);
uint32_t usb_pad_levels(const struct usb_pad *);
/* Bits 9 and 10 hold GBA L and R. The legacy function remains nine-bit. */
uint32_t usb_pad_extended_levels(const struct usb_pad *);
/* Split32 SNES logical map: legacy positions, independent West/North at 11/12. */
uint32_t usb_pad_snes_levels(const struct usb_pad *);
#endif
