/* The 3537:1093 report has X/Y/Z/Rz sticks plus accelerator and brake.
 * Do not mix a centered right stick into either pressure button. */
#pragma once
#include <linux/input.h>
#include <stdint.h>
#include <sys/ioctl.h>
#ifndef K02_IOCTL
#define K02_IOCTL ioctl
#endif
#define K02_BITS (8u*sizeof(unsigned long))
static inline int k02_bit(const unsigned long *a,unsigned bit){
    return (int)((a[bit/K02_BITS]>>(bit%K02_BITS))&1ul);
}
static inline unsigned k02_triggers(int fd,unsigned vendor,unsigned product){
    unsigned long keys[KEY_MAX/K02_BITS+1]={0},abs[ABS_MAX/K02_BITS+1]={0};
    if(fd<0||K02_IOCTL(fd,EVIOCGKEY(sizeof keys),keys)<0)return 0;
    unsigned bits=(k02_bit(keys,BTN_TL2)?0x1000u:0)|(k02_bit(keys,BTN_TR2)?0x2000u:0);
    if(K02_IOCTL(fd,EVIOCGBIT(EV_ABS,sizeof abs),abs)<0)return bits;
    const int pedals=k02_bit(abs,ABS_BRAKE)&&k02_bit(abs,ABS_GAS);
    /* Accept Z/Rz as split triggers only on controllers with separate
       right-stick axes. Never fall back to them on the GameSir. */
    if(!pedals && ((vendor==0x3537 && product==0x1093) ||
       !k02_bit(abs,ABS_RX)||!k02_bit(abs,ABS_RY)||
       !k02_bit(abs,ABS_Z)||!k02_bit(abs,ABS_RZ)))return bits;
    for(unsigned side=0;side<2;side++){
        int axis=pedals?(side?ABS_GAS:ABS_BRAKE):(side?ABS_RZ:ABS_Z);
        struct input_absinfo a={0};
        if(K02_IOCTL(fd,EVIOCGABS(axis),&a)<0||a.maximum<=a.minimum)continue;
        int64_t span=(int64_t)a.maximum-a.minimum;
        int64_t pos=(int64_t)a.value-a.minimum;
        /* A centered 128/255 must not count as a press even with noise. */
        if(pos<=span && pos*5>=span*3)bits|=1u<<(12+side);
    }
    return bits;
}

