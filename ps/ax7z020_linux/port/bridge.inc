/* The supervisor reads each controller exactly once. Shared memory is
   anonymous and never persisted to the game library. */
#include <sys/mman.h>
#include <sys/stat.h>
#include "wireless.h"
#include "queue.h"
#include "seats.h"
#include "triggers26.h"
struct players26 {
    struct pad_queue menu;
    struct pad_queue lane[2];
    uint32_t labels,scene;
};
static struct players26 *shared26;
static struct pair26 players;
static struct usb_pad_evdev wired26[2];
static struct wireless radio26={.dev={.fd=-1}};
static int reader26;
static struct pulse27 pulse[2];
static unsigned port26(const char *s){
    unsigned h=2166136261u;
    if(!s || !*s)return 0;
    const char *p=strchr(s,'-');
    if(p && p==s+1)s=p+1;
    while(*s && *s!='/'){h=(h^(uint8_t)*s++)*16777619u;}
    return h?h:1;
}
static uint32_t wired_port26(struct usb_pad_evdev *u){
    char buf[160]={0};
    if(ioctl(u->fd,EVIOCGPHYS(sizeof buf-1),buf)>=0){
        char *s=strrchr(buf,'-');
        if(s && s[1])return port26(s+1);
    }
    return port26(strrchr(u->path,'/')+1);
}
static int driver26(const char *op,const char *id){
    char path[128];
    snprintf(path,sizeof path,"/sys/bus/usb/drivers/usbhid/%s",op);
    int fd=open(path,O_WRONLY|O_CLOEXEC|O_NOFOLLOW);
    if(fd<0)return -1;
    ssize_t n=write(fd,id,strlen(id));close(fd);
    return n==(ssize_t)strlen(id)?0:-1;
}
static char aux26[80];
static unsigned device26;
static uint64_t next26;
static int aux_match26(void){
    unsigned prod=rx_attr("1-1.1","idProduct",16);
    return rx_attr("1-1.1","idVendor",16)==0x3537 && (prod==0x1093||prod==0x1094) &&
           rx_attr("1-1.1:1.1","bInterfaceNumber",16)==1 &&
           rx_attr("1-1.1","devnum",10)==device26;
}
static void aux_restore26(void){
    if(!aux26[0])return;
    if(aux_match26() && driver26("bind",aux26) && access("/sys/bus/usb/devices/1-1.1:1.1/driver",F_OK)){
        perror("PAD26 aux rebind");return;
    }
    aux26[0]=0;puts("PAD26 AUX_RESTORED");
}
static int aux_suspend26(uint64_t now){
    if(aux26[0]||now<next26)return 0;
    next26=now+10000;
    unsigned id=rx_attr("1-1.2","idVendor",16),pid=rx_attr("1-1.2","idProduct",16);
    if(!((id==0x79&&pid==0x181c)||(id==0x413d&&pid==0x2131)||(id==0x057e&&pid==0x2009)))return 0;
    device26=rx_attr("1-1.1","devnum",10);
    if(!device26 || !aux_match26() || driver26("unbind","1-1.1:1.1"))return 0;
    strcpy(aux26,"1-1.1:1.1");puts("PAD26 AUX_RETRY");return 1;
}
int rx_share_init(void){
    shared26=mmap(NULL,sizeof *shared26,PROT_READ|PROT_WRITE,MAP_SHARED|MAP_ANONYMOUS,-1,0);
    if(shared26==MAP_FAILED){shared26=NULL;return -1;}
    for(unsigned i=0;i<2;i++)usb_pad_evdev_init(wired26+i);
    return 0;
}
void rx_context(unsigned mode){
    static unsigned last,serial;
    reader26=1;
    if(!shared26 || last==mode)return;
    last=mode;
    QSTORE(shared26->scene,mode);
    for(unsigned i=0;i<2;i++){
        struct pad_queue *q=&shared26->lane[i];
        QSTORE(q->epoch,mode?0:++serial);
        QSTORE(q->tail,QLOAD(q->head));
    }
    QSTORE(shared26->menu.epoch,mode?++serial:0);
    QSTORE(shared26->menu.tail,QLOAD(shared26->menu.head));
}
unsigned pad26_labels(void){return shared26?QLOAD(shared26->labels):0;}
static unsigned sample26(struct source26 src[3],uint64_t now){
    unsigned n=0;
    for(int i=0;i<2;i++){
        struct usb_pad_evdev *u=wired26+i;
        skip26=wired26+1-i;
        uint32_t legacy=0;
        int res=poll_wired(u,now,&legacy);
        skip26=NULL;
        if(res||u->fd<0){u->port26=0;continue;}
        if(!u->port26)u->port26=wired_port26(u);
        if(u->settling)continue;
        unsigned bits=u->pad.published_snes;
        if(now>=u->trigger_next){
            u->trigger_bits=k02_triggers(u->fd,u->vendor,u->product)<<1;
            u->trigger_next=now+10;
        }
        unsigned kind=u->vendor==0x3537?1:u->vendor==0x79&&u->product==0x181c?2:5;
        src[n++]=(struct source26){u->port26,bits|u->trigger_bits,kind};
    }
    uint32_t raw=wireless_poll(&radio26,now);
    if(radio26.dev.fd>=0&&radio26.armed){
        src[n++]=(struct source26){port26(rx_port26),raw,radio26.dev.size==64?4:3};
    }
    return n;
}
unsigned rx_publish(uint64_t now){
    struct source26 src[3];
    static unsigned previous;
    static uint64_t restore;
    busy26=0;
    unsigned n=sample26(src,now);
    if(!restore && n<2 && (busy26 || radio26.err==ENOSPC) && aux_suspend26(now)){
        for(int i=0;i<2;i++)wired26[i].next_scan_ms=0;
        radio26.scan=0;radio26.err=0;restore=now+350;
    }
    if(restore && now>=restore){aux_restore26();restore=aux26[0]?now+2000:0;}
    unsigned scene=QLOAD(shared26->scene);
    allocate26(&players,src,n,scene==1,now);
    unsigned labels=labels26(&players);
    uint32_t a=players.seat[0].keys,b=players.seat[1].keys;
    if(labels!=previous){
        printf("PAD26 seats=%08x p1=%08x/%u p2=%08x/%u\n",labels,players.seat[0].port,players.seat[0].kind,players.seat[1].port,players.seat[1].kind);
        fflush(stdout);previous=labels;
        QSTORE(shared26->labels,labels);
    }
    for(unsigned j=0;j<2;j++){
        unsigned output=hold27(&pulse[j],(uint32_t)now,players.seat[j].keys,
                              !scene && players.seat[j].online && players.seat[j].armed);
        pad_publish(&shared26->lane[j],output,(uint32_t)now);
    }
    (void)b;
    uint32_t ui=a;
    if(scene==1 && players.seat[1].online)ui&=~8u;
    if((ui&12u)==12u)ui&=~12u;
    pad_publish(&shared26->menu,ui,(uint32_t)now);
    return a;
}
void rx_release(void){
    for(int i=0;i<2;i++)usb_pad_evdev_close(wired26+i);
    wireless_close(&radio26);aux_restore26();
    memset(pulse,0,sizeof pulse);
    memset(&players,0,sizeof players);
    memset(shared26,0,sizeof *shared26);
}
int usb_pad_evdev_poll_extended(struct usb_pad_evdev *u,uint64_t now,uint32_t *out){
    if(!shared26){
        int rc=poll_wired(u,now,out);
        if(!rc)u->combined=(u->fd<0||u->settling)?0:u->pad.published_snes;
        return rc;
    }
    *out=0;
    if(!reader26)return 0;
    unsigned scene=QLOAD(shared26->scene),input[2]={0,0};
    if(scene){
        input[0]=pad_consume(&shared26->menu,(uint32_t)now);
    }else{
        unsigned labels=QLOAD(shared26->labels);
        for(unsigned j=0;j<2;j++){
            struct pad_queue *q=&shared26->lane[j];
            unsigned kind=(labels>>(j*16))&7u;
            int live=kind>0 && kind<7;
            if(!live)QSTORE(q->tail,QLOAD(q->head));
            input[j]=live?game_consume27(q,(uint32_t)now):0;
        }
    }
    *out=pad_legacy(input[0]);u->rx_bits=input[0];u->combined=input[0]&8191u;
    u->second=input[1]&8191u;
    return 0;
}
