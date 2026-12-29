#define _GNU_SOURCE
#include <assert.h>
#include "usb_pad_evdev.c"

static void ev(int fd,unsigned code,int down){
 struct input_event e[2]={{.type=EV_KEY,.code=code,.value=down},{.type=EV_SYN,.code=SYN_REPORT}};
 assert(write(fd,e,sizeof e)==sizeof e);
}
static void wired(unsigned id,unsigned pid,unsigned key){
 struct usb_pad_evdev u;
 int fd[2];assert(pipe2(fd,O_NONBLOCK|O_CLOEXEC)==0);
 usb_pad_evdev_init(&u);u.fd=fd[0];u.vendor=id;u.product=pid;
 uint32_t out;
 for(unsigned i=0;i<100;i++){
    for(unsigned j=0;j<4;j++){ev(fd[1],key,1);ev(fd[1],key,0);}
    for(unsigned j=0;j<8;j++){
      assert(!poll_wired(&u,100+i*100+j*2,&out));
      assert(out==(1-(j&1)));
    }
 }
 ev(fd[1],key,1);ev(fd[1],key,0);ev(fd[1],key,1);
 assert(!poll_wired(&u,12000,&out)&&out==1);
 close(fd[1]);assert(!poll_wired(&u,12002,&out)&&out==0&&u.fd==-1);
 printf("PASS %04x:%04x 400 taps in batches of four, unplug\n",id,pid);
}
int main(void){
 wired(0x3537,0x1093,BTN_SOUTH);
 wired(0x79,0x181c,BTN_EAST);
 for(unsigned period=16;period<=20;period++)for(unsigned phase=0;phase<period;phase++){
   struct pulse27 p[2]={0};
   struct pad_queue q[2]={{.epoch=1},{.epoch=1}};
   unsigned last[2]={0},n[2]={0};
   for(unsigned t=0;t<5000;t++){
     unsigned a=(t%50)<2?1:0,b=((t+25)%50)<3?2:0;
     pad_publish(&q[0],hold27(&p[0],t,a,1),t);pad_publish(&q[1],hold27(&p[1],t,b,1),t);
     if(t%period!=phase)continue;
     for(unsigned i=0;i<2;i++){
       unsigned x=game_consume27(&q[i],t);
       assert(!x||x==(1u<<i));
       if(x&&!last[i])n[i]++;
       last[i]=x;
     }
   }
   if(n[0]!=100||n[1]!=100){printf("MISS period=%u phase=%u p1=%u p2=%u\n",period,phase,n[0],n[1]);return 1;}
 }
 struct pulse27 st={0};
 assert(hold27(&st,0,64,1)==64);
 assert(hold27(&st,2,128,1)==128);
 assert(hold27(&st,4,128,0)==0);
 assert(!hold27(&st,5,0,1));
 assert(!hold27(&st,12,256,1));
 assert(hold27(&st,UINT32_MAX-4,1,1)==1);
 assert(hold27(&st,5,0,1)==1);
 assert(!hold27(&st,18,0,1));
 puts("PASS sampled taps, reversal, disconnect, Guide, wrap");
 return 0;
}

