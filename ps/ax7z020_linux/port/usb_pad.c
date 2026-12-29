#include "usb_pad.h"
#include <linux/input.h>
#include <string.h>

void usb_pad_init(struct usb_pad *p){if(p)memset(p,0,sizeof(*p));}
void usb_pad_reset(struct usb_pad *p){usb_pad_init(p);}
int usb_pad_axis_config(struct usb_pad *p,unsigned axis,int min,int max){
 int64_t center;
 if(!p || min>=max)return -1;
 center=(int64_t)min+((int64_t)max-min)/2;
 if(axis==ABS_X){p->xmin=min;p->xmax=max;p->axis_x=(int)center;p->x_valid=1;return 0;}
 if(axis==ABS_Y){p->ymin=min;p->ymax=max;p->axis_y=(int)center;p->y_valid=1;return 0;}
 return -1;
}
static int axis_direction(int value,int min,int max){
 int64_t span=(int64_t)max-min,center=(int64_t)min+span/2,delta=(int64_t)value-center;
 if(delta*5>span)return 1;
 if(delta*5< -span)return -1;
 return 0;
}
static uint32_t levels(const struct usb_pad *p){
 int x=p->x_valid?axis_direction(p->axis_x,p->xmin,p->xmax):0;
 int y=p->y_valid?axis_direction(p->axis_y,p->ymin,p->ymax):0;
 return (p->south?1u:0u)|(p->east?2u:0u)|((p->select||p->west)?4u:0u)|
 ((p->start||p->north)?8u:0u)|((p->up||p->hat_y<0||y<0)?16u:0u)|
 ((p->down||p->hat_y>0||y>0)?32u:0u)|((p->left||p->hat_x<0||x<0)?64u:0u)|
 ((p->right||p->hat_x>0||x>0)?128u:0u)|(p->mode?256u:0u)|
 (p->shoulder_l?512u:0u)|(p->shoulder_r?1024u:0u);
}
int usb_pad_event(struct usb_pad *p,unsigned type,unsigned code,int value){
 unsigned char down;
 if(!p)return -1;
 if(type==EV_SYN && code==SYN_DROPPED){p->dropped=1;p->published=0;p->published_snes=0;return 1;}
 if(p->dropped)return 1;
 if(type==EV_SYN && code==SYN_REPORT){p->published=levels(p);p->published_snes=(p->published & ~12u) | (p->select?4u:0u) | (p->start?8u:0u) | (p->west?2048u:0u) | (p->north?4096u:0u);return 0;}
 if(type==EV_ABS){switch(code){case ABS_X:p->axis_x=value;break;case ABS_Y:p->axis_y=value;break;
 case ABS_HAT0X:p->hat_x=value;break;case ABS_HAT0Y:p->hat_y=value;break;default:break;}return 0;}
 if(type!=EV_KEY)return 0;
 down=(value!=0);
 switch(code){case BTN_SOUTH:p->south=down;break;case BTN_EAST:p->east=down;break;
 case BTN_SELECT:p->select=down;break;case BTN_WEST:p->west=down;break;
 case BTN_START:p->start=down;break;case BTN_NORTH:p->north=down;break;
 case BTN_TL:p->shoulder_l=down;break;case BTN_TR:p->shoulder_r=down;break;
 case BTN_MODE:p->mode=down;break;case BTN_DPAD_UP:p->up=down;break;
 case BTN_DPAD_DOWN:p->down=down;break;case BTN_DPAD_LEFT:p->left=down;break;
 case BTN_DPAD_RIGHT:p->right=down;break;default:break;}
 return 0;
}
int usb_pad_needs_resync(const struct usb_pad *p){return p && p->dropped;}
uint32_t usb_pad_levels(const struct usb_pad *p){return p?(p->published&0x1ffu):0;}
uint32_t usb_pad_extended_levels(const struct usb_pad *p){return p?(p->published&0x7ffu):0;}
uint32_t usb_pad_snes_levels(const struct usb_pad *p){return p?p->published_snes:0;}
