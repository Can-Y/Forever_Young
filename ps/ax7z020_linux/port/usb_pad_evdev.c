#define _GNU_SOURCE
#include "usb_pad_evdev.h"
#include "g3.h"
#include <errno.h>
#include <fcntl.h>
#include <linux/input.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <unistd.h>

#define BITS_PER_LONG (8u*sizeof(unsigned long))
#define WORDS(n) (((n)+BITS_PER_LONG-1u)/BITS_PER_LONG)
#define HAS(a,n) (((a)[(n)/BITS_PER_LONG] >> ((n)%BITS_PER_LONG)) & 1ul)
static const unsigned keys[]={BTN_SOUTH,BTN_EAST,BTN_SELECT,BTN_WEST,BTN_START,BTN_NORTH,
 BTN_MODE,BTN_TL,BTN_TR,BTN_DPAD_UP,BTN_DPAD_DOWN,BTN_DPAD_LEFT,BTN_DPAD_RIGHT};
static const unsigned axes[]={ABS_X,ABS_Y,ABS_HAT0X,ABS_HAT0Y};
void usb_pad_evdev_init(struct usb_pad_evdev *u){if(u){memset(u,0,sizeof(*u));u->fd=-1;}}
void usb_pad_evdev_close(struct usb_pad_evdev *u){if(!u)return;if(u->fd>=0)close(u->fd);u->fd=-1;u->combined=u->rx_bits=u->second=u->port26=u->trigger_bits=0;u->trigger_next=0;sync27(&u->pending,0);u->path[0]=0;u->vendor=u->product=0;u->settling=0;usb_pad_reset(&u->pad);}
static int snapshot(struct usb_pad_evdev *u){
 unsigned long pressed[WORDS(KEY_CNT)]={0};struct input_absinfo a;unsigned i;
 if(ioctl(u->fd,EVIOCGKEY(sizeof(pressed)),pressed)<0)return -1;
 usb_pad_reset(&u->pad);
 for(i=0;i<sizeof(keys)/sizeof(keys[0]);i++){
    unsigned mapped=g3_key(u->vendor,u->product,keys[i]);
    int value=HAS(pressed,keys[i]);
    if(mapped==BTN_MODE && g3_key(u->vendor,u->product,KEY_HOMEPAGE)==BTN_MODE)
        value|=HAS(pressed,KEY_HOMEPAGE);
    usb_pad_event(&u->pad,EV_KEY,mapped,value);
 }
 for(i=0;i<sizeof(axes)/sizeof(axes[0]);i++){
  memset(&a,0,sizeof(a));
  if(ioctl(u->fd,EVIOCGABS(axes[i]),&a)<0)continue;
  if((axes[i]==ABS_X||axes[i]==ABS_Y) && usb_pad_axis_config(&u->pad,axes[i],a.minimum,a.maximum))continue;
  usb_pad_event(&u->pad,EV_ABS,axes[i],a.value);
 }
 usb_pad_event(&u->pad,EV_SYN,SYN_REPORT,0);return 0;
}
static struct usb_pad_evdev *skip26;
static int busy26;
static int connect_gamepad(struct usb_pad_evdev *u){
 unsigned i;char path[32];
 for(i=0;i<64;i++){
  unsigned long ev[WORDS(EV_CNT)]={0},key[WORDS(KEY_CNT)]={0};struct input_id id;int fd;
  if(snprintf(path,sizeof(path),"/dev/input/event%u",i)<0)return -1;
  if(skip26 && skip26->fd>=0 && !strcmp(path,skip26->path))continue;
  fd=open(path,O_RDONLY|O_CLOEXEC|O_NONBLOCK|O_NOFOLLOW);
  if(fd<0){
    if(errno==EBUSY || errno==ENOSPC){
        char path26[100]; unsigned vid=0,pid=0;
        snprintf(path26,sizeof path26,"/sys/class/input/event%u/device/id/vendor",i);
        FILE *f=fopen(path26,"re");
        if(f){if(fscanf(f,"%x",&vid)!=1)vid=0;fclose(f);}
        snprintf(path26,sizeof path26,"/sys/class/input/event%u/device/id/product",i);
        f=fopen(path26,"re");
        if(f){if(fscanf(f,"%x",&pid)!=1)pid=0;fclose(f);}
        if((vid==0x3537&&(pid==0x1093||pid==0x1094))||(vid==0x79&&pid==0x181c)){
            snprintf(path26,sizeof path26,"/sys/class/input/event%u/device/name",i);
            f=fopen(path26,"re");
            if(f){char name[100];if(fgets(name,sizeof name,f) && !strstr(name,"Keyboard") && !strstr(name,"Mouse"))busy26=1;fclose(f);}
        }
    }
    continue;
  }
  memset(&id,0,sizeof(id));
  if(ioctl(fd,EVIOCGID,&id)<0 || id.bustype!=BUS_USB ||
     ioctl(fd,EVIOCGBIT(0,sizeof(ev)),ev)<0 || !HAS(ev,EV_KEY) ||
     ioctl(fd,EVIOCGBIT(EV_KEY,sizeof(key)),key)<0 || !HAS(key,BTN_SOUTH) || !HAS(key,BTN_EAST)){
   close(fd);continue;
  }
  u->fd=fd;u->vendor=id.vendor;u->product=id.product;
  memcpy(u->path,path,strlen(path)+1u);
  if(snapshot(u)==0)return 1;
  usb_pad_evdev_close(u);
 }
 return 0;
}
static int poll_wired(struct usb_pad_evdev *u,uint64_t now_ms,uint32_t *out){
 unsigned batches;
 if(!u||!out){errno=EINVAL;return -1;}
 *out=0;
 if(u->fd<0){if(now_ms<u->next_scan_ms)return 0;u->next_scan_ms=now_ms+500u;if(connect_gamepad(u)<=0)return 0;u->settling=1;u->ready_at_ms=now_ms+50u;}
 for(batches=0;batches<8;batches++){
  struct input_event events[32];ssize_t n=read(u->fd,events,sizeof(events));size_t i,count;
  if(n<0){if(errno==EINTR||errno==EAGAIN||errno==EWOULDBLOCK)break;goto disconnected;}
  if(n==0 || n%(ssize_t)sizeof(events[0]))goto disconnected;
  count=(size_t)n/sizeof(events[0]);
  for(i=0;i<count;i++){
   if(usb_pad_needs_resync(&u->pad)){
    if(events[i].type==EV_SYN && events[i].code==SYN_REPORT && snapshot(u)<0)goto disconnected;
   }else usb_pad_event(&u->pad,events[i].type,events[i].type==EV_KEY?g3_key(u->vendor,u->product,events[i].code):events[i].code,events[i].value);
   if(usb_pad_needs_resync(&u->pad)){
       sync27(&u->pending,0);
   }else if(!u->settling && events[i].type==EV_SYN && events[i].code==SYN_REPORT){
       push27(&u->pending,(uint32_t)now_ms,u->pad.published_snes);
   }
  }
 }
 if(u->settling){
  if(now_ms<u->ready_at_ms)return 0;
  if(snapshot(u)<0)goto disconnected;
  u->settling=0;
  sync27(&u->pending,u->pad.published_snes);
 }
 u->pad.published_snes=next27(&u->pending,(uint32_t)now_ms);
 *out=(u->pad.published_snes&0x7ffu)|((u->pad.published_snes&0x1800u)>>9);return 0;
disconnected:
 usb_pad_evdev_close(u);u->next_scan_ms=now_ms+500u;return 0;
}
#include "bridge.inc"
int usb_pad_evdev_poll(struct usb_pad_evdev *u,uint64_t now_ms,uint32_t *out){
 int rc=usb_pad_evdev_poll_extended(u,now_ms,out);if(!rc)*out&=0x1ffu;return rc;
}
