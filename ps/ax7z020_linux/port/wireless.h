#pragma once
#include "switch.h"
#include "swmap.h"
#include "map.h"
#include <dirent.h>
#include <stdlib.h>

struct wireless {
    struct rx dev;
    uint64_t scan,ready,last;
    uint32_t bits;
    int armed,err;
};
static unsigned rx_attr(const char *entry,const char *key,int base){
    char path[384],s[32];
    int n=snprintf(path,sizeof path,"/sys/bus/usb/devices/%s/%s",entry,key);
    if(n<=0||n>=(int)sizeof path)return 0;
    FILE *f=fopen(path,"re");
    if(!f)return 0;
    unsigned value=fgets(s,sizeof s,f)?(unsigned)strtoul(s,NULL,base):0;
    fclose(f);
    return value;
}
static void wireless_close(struct wireless *w){
    if(w->dev.size==64 && w->dev.fd>=0){
        sw_restore(w->dev.fd);w->dev.fd=-1;
    }else rx_close(&w->dev);
    w->dev.size=0;w->bits=0;w->armed=0;
}
static char rx_port26[64];
static int discover(struct rx *dev){
    DIR *d=opendir("/sys/bus/usb/devices");
    if(!d)return -1;
    struct dirent *entry;
    int rc=-1,err=ENODEV;
    while((entry=readdir(d))){
        const char *s=entry->d_name;
        if(!strchr(s,'-') || strchr(s,':'))continue;
        unsigned vendor=rx_attr(s,"idVendor",16),pid=rx_attr(s,"idProduct",16);
        const char *port="1-1.2";
        int ns=port && !strcmp(port,"1-1.2") && !strcmp(s,port) && vendor==0x057e && pid==0x2009;
        if(!ns && (vendor!=0x413d||pid!=0x2131))continue;
        unsigned bus=rx_attr(s,"busnum",10),index=rx_attr(s,"devnum",10);
        dev->size=ns?64:32;
        rc=ns?sw_open(dev,index):rx_open(dev,bus,index);
        err=errno;
        if(!rc){snprintf(rx_port26,sizeof rx_port26,"%.63s",s);break;}
    }
    closedir(d);
    errno=err;
    return rc;
}
static uint32_t wireless_sample(struct wireless *w,const unsigned char *p,int n,uint64_t now){
    if(now-w->last>150){w->armed=0;w->bits=0;}
    int ns=w->dev.size==64;
    if(ns?(n>=12 && p[0]==0x30):(n==20 && p[0]==0 && p[1]==20)){
        w->last=now;
        unsigned next=ns?sw_decode(p,n):pad_decode(p,n);
        if(!next && now>=w->ready)w->armed=1;
        w->bits=w->armed?next:0;
    }
    /* Receiver emits continuous reports. Do not latch keys on loss. */
    if(now-w->last>150){w->armed=0;w->bits=0;}
    return w->bits;
}
static uint32_t wireless_poll(struct wireless *w,uint64_t now){
    unsigned char raw[64];
    if(w->dev.fd<0){
        if(now<w->scan)return 0;
        w->scan=now+750;
        if(discover(&w->dev)<0){
            if(w->err!=errno && errno!=ENODEV)fprintf(stderr,"PAD_RX unavailable errno=%d\n",errno);
            w->err=errno;
            return 0;
        }
        w->err=0;w->armed=0;w->bits=0;w->ready=now+50;w->last=now;
        puts(w->dev.size==64?"PAD_RX Switch":"PAD_RX connected 413d:2131");
    }
    int n=rx_next(&w->dev,raw);
    if(n<0 || now-w->last>1000){
        wireless_close(w);
        w->bits=0;w->armed=0;w->scan=now+500;
        return 0;
    }
    return wireless_sample(w,raw,n,now);
}
