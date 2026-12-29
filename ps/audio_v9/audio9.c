#define _GNU_SOURCE
#include "audio9.h"
/* The TV11 build force-includes the signed backend configuration. */
#include "fpga_version.h"
#include <arpa/inet.h>
#include <sys/mman.h>
#include <sys/random.h>
#include <sys/socket.h>
#include <unistd.h>
#include <stdio.h>
#include <string.h>
#include <time.h>
#include <stdatomic.h>
#include <pthread.h>

/* Only for the six AU9 MMIO backends. MD and Neo Geo are owned by the
 * same thread as their existing command port / audio pump. */
static pthread_t worker;
static atomic_int stopping;
static int running;
static void *pump(void *unused);

enum { PORT=4258, HEADER=36, DATA=0, ACK=1, END=2 };
static const uint32_t stamps[8]=A9_STAMPS;
static struct {
    unsigned core,rate,epoch,pseq,bufsize,pos,peer_start;
    unsigned sends,lost,drops,previous,highwater,active,peak;
    int fd;
    struct sockaddr_in peer;
    uint64_t until;
    volatile uint32_t *regs;
    uint8_t bytes[HEADER+256*4];
} stream={.fd=-1};

static uint64_t micros(void){
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC,&t);
    return (uint64_t)t.tv_sec*1000000u+t.tv_nsec/1000;
}
static void put(unsigned off,uint32_t v){
    v=htonl(v);
    memcpy(stream.bytes+off,&v,4);
}
static void emit(unsigned kind,unsigned backlog,unsigned token){
    unsigned n=kind==DATA?stream.pos:0;
    uint8_t *b=stream.bytes;
    memcpy(b,"FZA9",4);
    b[4]=(uint8_t)stream.core;b[5]=(uint8_t)kind;
    b[6]=(uint8_t)(n>>8);b[7]=(uint8_t)n;
    put(8,stream.rate);put(12,stream.epoch);put(16,stream.pseq);
    put(20,backlog);put(24,stream.drops);put(28,token);
    put(32,(uint32_t)micros());
    if(sendto(stream.fd,b,HEADER+n*4,MSG_DONTWAIT|MSG_NOSIGNAL,
              (struct sockaddr *)&stream.peer,sizeof stream.peer)!=(ssize_t)(HEADER+n*4))stream.lost++;
    if(kind==DATA){stream.sends++;stream.pseq++;stream.pos=0;}
}
static int subscribed(void){
    if(stream.fd<0)return 0;
    uint8_t msg[16];
    struct sockaddr_in addr={0};
    socklen_t len=sizeof addr;
    int n=recvfrom(stream.fd,msg,sizeof msg,MSG_DONTWAIT,(struct sockaddr *)&addr,&len);
    uint64_t now=micros();
    if(n==8 && !memcmp(msg,"A9P1",4) && addr.sin_addr.s_addr==htonl(0xc0a80103u)){
        if(now>=stream.until || addr.sin_port!=stream.peer.sin_port){
            stream.pos=0;stream.peer_start=1;
            stream.epoch++;stream.pseq=0;
        }
        stream.peer=addr;stream.until=now+1800000;
        uint32_t token;
        memcpy(&token,msg+4,4);
        emit(ACK,0,ntohl(token));
    }
    return now<stream.until;
}
static void add(uint32_t sample,unsigned pending){
    for(unsigned i=0;i<2;i++){
        int x=(int16_t)(sample>>(16*i));
        unsigned amp=(unsigned)(x<0?-x:x);
        if(amp>stream.peak)stream.peak=amp;
    }
    if(sample)stream.active++;
    memcpy(stream.bytes+HEADER+stream.pos*4,&sample,4);
    if(++stream.pos==stream.bufsize)emit(DATA,pending,0);
}
static volatile uint32_t *regs(int fd){
    void *p=mmap(NULL,4096,PROT_READ,MAP_SHARED,fd,FPGA_VERSION_PHYS);
    return p==MAP_FAILED?NULL:p;
}
int a9_boot_gba_needed(int memfd){
    volatile uint32_t *r=regs(memfd);
    if(!r)return -1;
    uint32_t stamp=r[0];
    munmap((void *)r,4096);
    if(stamp==stamps[3])return 0;
    return stamp==A9_BOOT_GBA?1:-1;
}
void a9_finish(void){
    if(running){
        atomic_store(&stopping,1);
        pthread_join(worker,NULL);
        running=0;
    }
    if(!stream.core)return;
    if(stream.fd>=0){
        if(stream.until && micros()<stream.until)emit(END,0,0);
        close(stream.fd);
    }
    if(stream.regs)munmap((void *)stream.regs,4096);
    printf("A9_STOP core=%u packets=%u send_errors=%u nonzero=%u peak=%u fifo_lost=%u max_pending=%u\n",
      stream.core,stream.sends,stream.lost,stream.active,stream.peak,stream.drops,stream.highwater);
    memset(&stream,0,sizeof stream);stream.fd=-1;
}
static void a9_open(unsigned id,unsigned rate,unsigned bufsize){
    stream.core=id;
    stream.rate=rate;
    stream.bufsize=bufsize;
    if(getrandom(&stream.epoch,4,GRND_NONBLOCK)!=4)stream.epoch=(uint32_t)micros();
    struct sockaddr_in addr={.sin_family=AF_INET,.sin_port=htons(PORT)};
    inet_pton(AF_INET,"192.168.1.222",&addr.sin_addr);
    stream.fd=socket(AF_INET,SOCK_DGRAM|SOCK_NONBLOCK|SOCK_CLOEXEC,0);
    if(stream.fd<0 || bind(stream.fd,(struct sockaddr *)&addr,sizeof addr)){
        puts("A9_OFFLINE");a9_finish();return;
    }
    printf("A9_START core=%u rate=%u epoch=%u\n",stream.core,stream.rate,stream.epoch);
    if(stream.regs){
        atomic_store(&stopping,0);
        if(pthread_create(&worker,NULL,pump,NULL)){
            puts("A9_WORKER_FAILED");a9_finish();
        }else running=1;
    }
}
static void begin_external_mmio(unsigned id,int memfd,uint32_t expected_stamp){
    a9_finish();
    if(!id)return;
    volatile uint32_t *r=regs(memfd);
    if(!r)return;
    if(r[0]!=expected_stamp || r[4]!=(0x41553900u|id)){
        printf("A9_UNAVAILABLE core=%u stamp=%08x id=%08x\n",id,r[0],r[4]);
        munmap((void *)r,4096);return;
    }
    stream.regs=r;
    a9_open(id,48000,240);
}
void a9_begin_cps(unsigned kind,int memfd,uint32_t expected_stamp){
    begin_external_mmio(kind==22?22u:kind==1?9u:kind==15?10u:kind==2?11u:0u,memfd,expected_stamp);
}
void a9_begin_lynx(int memfd,uint32_t expected_stamp){
    begin_external_mmio(21u,memfd,expected_stamp);
}
void a9_begin_psx(int memfd,uint32_t stamp){begin_external_mmio(13u,memfd,stamp);}
void a9_begin_sgx(int memfd,uint32_t expected_stamp){
    begin_external_mmio(16u,memfd,expected_stamp);
}
void a9_begin_ws(int memfd,uint32_t expected_stamp){
    begin_external_mmio(17u,memfd,expected_stamp);
}
void a9_begin_ngp(unsigned id,int memfd,uint32_t expected_stamp){
    if(id==18 || id==19)begin_external_mmio(id,memfd,expected_stamp);
}
void a9_begin_fds(int fd,uint32_t stamp){begin_external_mmio(20u,fd,stamp);}
void a9_begin_pce(int memfd,uint32_t expected_stamp){
    begin_external_mmio(12u,memfd,expected_stamp);
}
void a9_begin_a2600(int memfd,uint32_t expected_stamp){
    begin_external_mmio(14u,memfd,expected_stamp);
}
void a9_begin_atari(int memfd,uint32_t expected_stamp){
    begin_external_mmio(15u,memfd,expected_stamp);
}
void a9_begin(unsigned core,int memfd,int md8,int external){
    a9_finish();
    if(core<1||core>7 || (external && !md8))return;
    if(core!=6 && !md8){
        volatile uint32_t *r=regs(memfd);
        if(!r)return;
        if(r[0]!=stamps[core] || r[4]!=(0x41553900u|core)){
            printf("A9_UNAVAILABLE core=%u stamp=%08x\n",core,r[0]);
            munmap((void *)r,4096);return;
        }
        stream.regs=r;
    }
    a9_open(md8?8:core,md8?16000:core==6?55556:48000,md8?80:core==6?256:240);
}
static void counters(unsigned pending,unsigned dropped,unsigned mask){
    if(!stream.peer_start){
        stream.drops+=(dropped-stream.previous)&mask;
        if(pending>stream.highwater)stream.highwater=pending;
    }
    stream.previous=dropped;
}
static void drain(void){
    volatile uint32_t *r=stream.regs;
    if(!subscribed())return;
    unsigned n=r[5]&4095;
    if(n>2048)n=2048;
    counters(n,r[7],0xffffff);
    if(stream.peer_start){
        /* The free-running FIFO may contain the menu or the previous game. */
        for(unsigned i=0;i<n;i++)(void)r[6];
        stream.previous=r[7];stream.peer_start=0;return;
    }
    for(unsigned i=0;i<n;i++)add(r[6],n-1-i);
}
static void *pump(void *unused){
    (void)unused;
    while(!atomic_load(&stopping)){
        drain();
        usleep(1000);
    }
    return NULL;
}
void a9_neo(const uint32_t *p,size_t n){
    if(stream.core!=6 || !subscribed())return;
    if(n>stream.highwater)stream.highwater=(unsigned)n;
    for(size_t i=0;i<n;i++)add(p[i],(unsigned)(n-i-1));
}
int a9_md(int (*cmd)(unsigned,unsigned,unsigned,unsigned *)){
    if(stream.core!=8 || !subscribed())return 0;
    unsigned status;
    if(cmd(9,0,0,&status))return -1;
    unsigned n=status&4095;
    if(n>2048)return -1;
    counters(n,(status>>16)&32767,32767);
    /* Drop stale samples at subscribe, in bounded bursts to protect video. */
    if(stream.peer_start && n<192)stream.peer_start=0;
    for(unsigned i=1;i<n && i<=256;i++){
        unsigned word;
        if(cmd(10,0,0,&word))return -1;
        if(!stream.peer_start)add(word,n-1-i);
    }
    return 0;
}
