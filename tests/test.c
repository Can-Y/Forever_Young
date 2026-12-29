#include <assert.h>
#include <stdio.h>
#include "seats.h"
#include "map.h"
#include "swmap.h"
#include "g3.h"
#include "queue.h"
#include "neogeo_input_map.h"
int main(void){
    struct pair26 p={0};
    struct source26 src[]={{41,0,1},{42,0,2}};
    allocate26(&p,src,2,1,10);
    assert(p.seat[0].port==41 && p.seat[1].port==42);
    assert((labels26(&p)&0xff00ff)==0x20001); src[1].keys=START26;allocate26(&p,src,2,1,20);
    assert(p.seat[0].port==42 && !p.seat[0].keys);
    src[1].keys=0;allocate26(&p,src,2,1,30);
    src[0].keys=START26;allocate26(&p,src,2,1,40);
    assert(p.seat[0].port==42);
    assert((labels26(&p)&0xff00ff)==0x10002); src[1].keys=START26;
    allocate26(&p,src,2,0,50);allocate26(&p,src,2,0,5000);
    assert(p.seat[0].port==42);
    allocate26(&p,src,2,1,5001);allocate26(&p,src,2,1,7000);
    assert(p.seat[0].port==42);
    allocate26(&p,src,2,1,7001);allocate26(&p,src,2,1,11000);
    assert(p.seat[0].port==41&&!p.seat[0].keys&&!p.seat[1].keys);
    src[0].keys=src[1].keys=0;allocate26(&p,src,2,1,11001);
    src[0].keys=65;src[1].keys=130;allocate26(&p,src,2,0,11002);
    assert(p.seat[0].keys==65&&p.seat[1].keys==130);
    allocate26(&p,src+1,1,0,11003);allocate26(&p,src+1,1,0,20000);
    assert(!p.seat[0].keys&&!p.seat[0].online&&p.seat[1].keys==130);
    src[0].kind=4;allocate26(&p,src,2,0,21000);
    assert(!p.seat[0].keys&&p.seat[0].port==41);
    src[0].keys=0;allocate26(&p,src,2,0,21001);
    src[0].keys=1;allocate26(&p,src,2,0,21002);
    assert(p.seat[0].keys==1&&p.seat[1].keys==130);
    allocate26(&p,src+1,1,1,21003);allocate26(&p,src+1,1,1,26003);
    assert(p.seat[0].port==42&&!p.seat[0].keys);
    assert(g3_key(0x79,0x181c,305)==BTN_SOUTH && g3_key(0x79,0x181c,172)==BTN_MODE);
    assert(g3_key(0x3537,0x1093,305)==305);
    unsigned char a[20]={0,20,4,16},b[64]={48,0,0,8,128,8,0,248,127};
    assert(pad_decode(a,20)==65 && sw_decode(b,64)==65);
    for(unsigned i=0;i<8192;i++){
        assert(neogeo_input_map(i)<=1023);
        assert((pad_legacy(i)&~2047u)==0);
    }
    puts("PASS seats, reconnect, neutral, swap timing, P1/P2 isolation, DInput, XInput, Switch, mapping bounds");
    return 0;
}

