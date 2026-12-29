#define _GNU_SOURCE
#include "md_session.h"
#ifdef TV11_AUDIO9
#include "audio9.h"
void md_pcm_open(void){}
void md_pcm_close(void){}
int md_pcm_tick(uint64_t now,md_command cmd){(void)now;return a9_md(cmd);}
#else
#include <arpa/inet.h>
#include <errno.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

/* Opt in from the TV11 LAN client. No samples leave the console until a
 * keepalive arrives. Neither a slow client nor packet loss stalls video. */
enum { PORT=4258, SAMPLES=160 };
static struct {
    int fd;
    struct sockaddr_in peer;
    uint64_t expires;
    unsigned pos,seq,sent,lost,nonzero,dropped,baseline;
    uint32_t packet[3+SAMPLES];
} pcm={.fd=-1};

void md_pcm_close(void){
    if(pcm.fd>=0){
        printf("MD_PCM packets=%u send_errors=%u active_words=%u fifo_drops=%u\n",
               pcm.sent,pcm.lost,pcm.nonzero,pcm.dropped);
        close(pcm.fd);
    }
    memset(&pcm,0,sizeof pcm);
    pcm.fd=-1;
}
void md_pcm_open(void){
    md_pcm_close();
    struct sockaddr_in addr={.sin_family=AF_INET,.sin_port=htons(PORT)};
    inet_pton(AF_INET,"192.168.1.222",&addr.sin_addr);
    pcm.fd=socket(AF_INET,SOCK_DGRAM|SOCK_NONBLOCK|SOCK_CLOEXEC,0);
    if(pcm.fd<0 || bind(pcm.fd,(struct sockaddr *)&addr,sizeof addr)){
        printf("MD_PCM_OFFLINE errno=%d\n",errno);md_pcm_close();return;
    }
    memcpy(pcm.packet,"MD8A",4);
    pcm.packet[2]=htonl(16000);
    puts("MD_PCM_READY rate=16000 channels=2");
}
int md_pcm_tick(uint64_t now,md_command cmd){
    if(pcm.fd<0)return 0;
    struct sockaddr_in peer;
    socklen_t len=sizeof peer;
    char msg[32];
    int n=recvfrom(pcm.fd,msg,sizeof msg,MSG_DONTWAIT,(struct sockaddr *)&peer,&len);
    if(n==8 && !memcmp(msg,"MD8PLAY1",8) && peer.sin_addr.s_addr==htonl(0xc0a80103u)){
        if(now>=pcm.expires || peer.sin_port!=pcm.peer.sin_port){
            pcm.pos=0;
            pcm.baseline=UINT32_MAX;
        }
        pcm.peer=peer;pcm.expires=now+3500;
    }
    if(now>=pcm.expires)return 0;
    unsigned status;
    if(cmd(9,0,0,&status))return -1;
    unsigned available=status&4095,over=(status>>16)&32767;
    if(pcm.baseline==UINT32_MAX)pcm.baseline=over;
    if(over>=pcm.baseline)pcm.dropped+=over-pcm.baseline;
    pcm.baseline=over;
    if(available>2048)return -1;
    /* Keep one BRAM look-ahead word. A poll has a fixed traffic budget. */
    for(unsigned i=1;i<available && i<=256;i++){
        unsigned word;
        if(cmd(10,0,0,&word))return -1;
        if(word)pcm.nonzero++;
        pcm.packet[3+pcm.pos++]=word;
        if(pcm.pos==SAMPLES){
            pcm.packet[1]=htonl(pcm.seq++);
            if(sendto(pcm.fd,pcm.packet,sizeof pcm.packet,MSG_DONTWAIT|MSG_NOSIGNAL,
                      (struct sockaddr *)&pcm.peer,sizeof pcm.peer)!=(ssize_t)sizeof pcm.packet)pcm.lost++;
            else pcm.sent++;
            pcm.pos=0;
        }
    }
    return 0;
}
#endif
