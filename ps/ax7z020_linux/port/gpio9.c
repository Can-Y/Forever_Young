#define _GNU_SOURCE
#include "gpio9.h"
#include <errno.h>
#include <fcntl.h>
#include <linux/gpio.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <unistd.h>

int gpio9_open(struct gpio9 *g) {
    struct gpiochip_info info;struct gpiohandle_request req;
    int found=-1,fd,err;unsigned i;char path[32];
    if(!g){errno=EINVAL;return -1;}g->fd=-1;
    for(i=0;i<64;i++) {
        if(snprintf(path,sizeof(path),"/dev/gpiochip%u",i)<0){errno=EINVAL;goto fail;}
        fd=open(path,O_RDONLY|O_CLOEXEC|O_NOFOLLOW);
        if(fd<0){if(errno==ENOENT || errno==ENODEV)continue;goto fail;}
        memset(&info,0,sizeof(info));
        if(ioctl(fd,GPIO_GET_CHIPINFO_IOCTL,&info)<0){err=errno;close(fd);errno=err;goto fail;}
        if(strncmp(info.label,"41200000.gpio",sizeof(info.label))) {close(fd);continue;}
        if(info.lines!=9 || found>=0){close(fd);errno=EINVAL;goto fail;}
        found=fd;
    }
    if(found<0){errno=ENODEV;return -1;}
    memset(&req,0,sizeof(req));req.flags=GPIOHANDLE_REQUEST_INPUT;req.lines=9;
    for(i=0;i<9;i++)req.lineoffsets[i]=i;
    memcpy(req.consumer_label,"fc-menu-joystick",sizeof("fc-menu-joystick"));
    if(ioctl(found,GPIO_GET_LINEHANDLE_IOCTL,&req)<0)goto fail;
    g->fd=req.fd;close(found);return 0;
fail:
    err=errno;if(found>=0)close(found);errno=err;return -1;
}
int gpio9_read(struct gpio9 *g,uint32_t *levels) {
    struct gpiohandle_data data;uint32_t v=0;unsigned i;
    if(!g || g->fd<0 || !levels){errno=EINVAL;return -1;}
    memset(&data,0,sizeof(data));if(ioctl(g->fd,GPIOHANDLE_GET_LINE_VALUES_IOCTL,&data)<0)return -1;
    for(i=0;i<9;i++){if(data.values[i]>1){errno=EIO;return -1;}v|=(uint32_t)data.values[i]<<i;}
    *levels=v;return 0;
}
void gpio9_close(struct gpio9 *g) {if(g && g->fd>=0){close(g->fd);g->fd=-1;}}
