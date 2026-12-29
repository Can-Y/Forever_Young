#pragma once
#include <stdint.h>
#include <string.h>
enum {HOME26=256,START26=8,SELECT26=4};
struct source26 {uint32_t port,keys;unsigned kind;};
struct seat26 {uint32_t port,keys;unsigned kind,online,armed;uint64_t lost;};
struct pair26 {
    struct seat26 seat[2];
    uint64_t chord;
    unsigned swapped,waiting,claimed;
};
static void flip26(struct pair26 *p){
    struct seat26 tmp=p->seat[0];p->seat[0]=p->seat[1];p->seat[1]=tmp;
    for(int i=0;i<2;i++){p->seat[i].armed=0;p->seat[i].keys=0;}
}
static void allocate26(struct pair26 *p,const struct source26 *src,unsigned n,int shelf,uint64_t now){
    for(int j=0;j<2;j++){
        struct seat26 *s=p->seat+j;
        if(!s->port)continue;
        unsigned i=0;while(i<n && src[i].port!=s->port)i++;
        if(i==n){
            if(s->online)s->lost=now;
            s->online=s->armed=s->keys=0;
            if(shelf&&now-s->lost>=5000)memset(s,0,sizeof *s);
        }
    }
    if(shelf&&!p->seat[0].port && p->seat[1].online)flip26(p);
    for(unsigned i=0;i<n;i++){
        if(!src[i].port)continue;
        int j=0;while(j<2 && p->seat[j].port!=src[i].port)j++;
        if(j==2){
            for(j=0;j<2 && p->seat[j].port;j++);
            if(j==2)continue;
        }
        struct seat26 *s=p->seat+j;
        if(!s->online||s->kind!=src[i].kind)s->armed=0;
        s->port=src[i].port;s->kind=src[i].kind;s->online=1;
        if(!src[i].keys)s->armed=1;
        s->keys=s->armed?src[i].keys:0;
    }
    struct seat26 *a=p->seat,*b=a+1;
    if(!shelf || !a->online || !b->online){
        p->chord=0;p->swapped=0;
        if(!a->online&&!b->online)p->claimed=0;
        return;
    }
    if(!p->claimed && !!(a->keys&START26)!=!!(b->keys&START26)){
        p->claimed=1;
        if(b->keys&START26)flip26(p);
    }
    if(a->keys==START26 && b->keys==START26){
        if(!p->chord)p->chord=now;
        if(!p->swapped&&now-p->chord>=2000){
            flip26(p);p->swapped=1;p->claimed=1;
        }
    }else {p->chord=0;p->swapped=0;}
}
static unsigned labels26(const struct pair26 *p){
    unsigned ret=0;
    for(int i=0;i<2;i++){
        const struct seat26 *s=p->seat+i;
        unsigned k=s->online?s->kind:s->port?7:0;
        ret|=(k|((s->port&255u)<<8))<<(16*i);
    }
    return ret;
}
