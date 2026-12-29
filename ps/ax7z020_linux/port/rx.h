/* Only the otherwise unbound game interface of this receiver. No USB OUT. */
#pragma once
#include <errno.h>
#include <fcntl.h>
#include <linux/usbdevice_fs.h>
#include <poll.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <unistd.h>
struct rx {
    int fd,size;
    struct usbdevfs_urb urb;
    unsigned char packet[64];
};
static void rx_close(struct rx *r){
    if(r->fd>=0)close(r->fd); /* usbfs cancels outstanding URBs on close */
    r->fd=-1;
}
static int rx_submit(struct rx *r){
    memset(&r->urb,0,sizeof(r->urb));
    r->urb.type=USBDEVFS_URB_TYPE_INTERRUPT;
    r->urb.endpoint=0x81;
    r->urb.buffer=r->packet;
    r->urb.buffer_length=r->size?r->size:32;
    return ioctl(r->fd,USBDEVFS_SUBMITURB,&r->urb);
}
static int rx_open(struct rx *r,unsigned bus,unsigned dev){
    if(bus<1 || bus>255 || dev<1 || dev>127)return -1;
    char path[48];
    snprintf(path,sizeof path,"/dev/bus/usb/%03u/%03u",bus,dev);
    int fd=open(path,O_RDWR|O_CLOEXEC|O_NOFOLLOW);
    if(fd<0)return -1;
    unsigned char d[512];
    int n=read(fd,d,sizeof d);
    unsigned ifc=0;
    struct usbdevfs_getdriver driver={0};
    /* Recheck live identity and configuration on this fd before claim. */
    if(n<36 || d[0]!=18 || d[1]!=1 || memcmp(d+8,"\x3d\x41\x31\x21",4)
        || d[18]!=9 || d[19]!=2 || memcmp(d+27,"\x09\x04\x00\x00\x02\xff\x5d\x01",8))goto fail;
    int found=0;
    for(int i=36;i+2<=n && d[i]>=2 && i+d[i]<=n;i+=d[i]){
        if(d[i+1]==4)break;
        if(d[i+1]==5 && d[i]>=7 && !memcmp(d+i+2,"\x81\x03\x20\x00",4))found=1;
    }
    if(!found || ioctl(fd,USBDEVFS_GETDRIVER,&driver)>=0 || errno!=ENODATA ||
       ioctl(fd,USBDEVFS_CLAIMINTERFACE,&ifc)<0)goto fail;
    r->fd=fd;
    if(rx_submit(r)==0)return 0;
    r->fd=-1;
fail:
    close(fd);
    return -1;
}
static int rx_next(struct rx *r,unsigned char out[32]){
    void *p=NULL;
    if(ioctl(r->fd,USBDEVFS_REAPURBNDELAY,&p)<0)
        return errno==EAGAIN||errno==EINTR?0:-1;
    if(p!=&r->urb || r->urb.status || r->urb.actual_length<0 || r->urb.actual_length>r->urb.buffer_length)return -1;
    int n=r->urb.actual_length;
    memcpy(out,r->packet,n);
    if(rx_submit(r)<0)return -1;
    return n;
}
