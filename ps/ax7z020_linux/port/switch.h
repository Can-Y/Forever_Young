/* Opt-in only for a confirmed G3V2 port during the temporary test.
 * 057e:2009 alone does not identify the receiver. */
#pragma once
#include "rx.h"
static void sw_restore(int fd){
    unsigned interface=0;
    struct usbdevfs_ioctl driver={.ifno=0,.ioctl_code=USBDEVFS_CONNECT};
    ioctl(fd,USBDEVFS_RELEASEINTERFACE,&interface);
    if(ioctl(fd,USBDEVFS_IOCTL,&driver)<0 && errno!=ENODEV)perror("CONNECT");
    close(fd);
}
static int sw_open(struct rx *r,unsigned dev){
    if(!dev||dev>127)return -1;
    char path[48];
    snprintf(path,sizeof path,"/dev/bus/usb/001/%03u",dev);
    int fd=open(path,O_RDWR|O_CLOEXEC|O_NOFOLLOW);
    if(fd<0)return -1;
    const unsigned char match[]={
        18,1,0,2,0,0,0,64,0x7e,5,9,32,0,2,1,2,3,1,
        9,2,41,0,1,1,0,160,250,9,4,0,0,2,3,0,0,0,9,33,17,1,0,1,34,203,0,
        7,5,129,3,64,0,8,7,5,1,3,64,0,8};
    unsigned char buf[128];
    struct usbdevfs_disconnect_claim dc={.interface=0,.flags=USBDEVFS_DISCONNECT_CLAIM_IF_DRIVER,.driver="usbhid"};
    struct usbdevfs_getdriver driver={0};
    if(read(fd,buf,sizeof buf)!=(int)sizeof match || memcmp(buf,match,sizeof match) ||
       ioctl(fd,USBDEVFS_GETDRIVER,&driver)<0 || strcmp(driver.driver,"usbhid") ||
       ioctl(fd,USBDEVFS_DISCONNECT_CLAIM,&dc)<0){close(fd);return -1;}
    r->fd=fd;
    /* No pairing, LED, calibration or storage commands. */
    const unsigned char cmds[]={2,3,2,4,0};
    for(unsigned i=0;i<sizeof cmds;i++){
        unsigned char out[64]={0x80,cmds[i]};
        if(!cmds[i]){out[0]=1;out[1]=0;out[10]=3;out[11]=0x30;}
        struct usbdevfs_bulktransfer tx={.ep=1,.len=64,.timeout=120,.data=out};
        if(ioctl(fd,USBDEVFS_BULK,&tx)!=64){perror("HANDSHAKE");goto fail;}
        usleep(18000);
    }
    if(rx_submit(r)==0)return 0;
fail:
    sw_restore(fd);r->fd=-1;
    return -1;
}
