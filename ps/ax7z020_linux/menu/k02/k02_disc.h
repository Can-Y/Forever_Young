#pragma once
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <errno.h>

typedef int (*psx_command)(unsigned,unsigned,unsigned,unsigned *);
struct psx_media {
    int fd;
    unsigned cards, sectors, reads, toc[400], words;
};
enum { PSX_RAW=2352, PSX_CARD=131072, PSX_LEAD=150 };

static unsigned psx_bcd(unsigned n){return n/10*16+n%10;}
static unsigned psx_msf(unsigned lba){
    return psx_bcd(lba/4500)*256+psx_bcd(lba/75%60);
}
static int psx_cue(struct psx_media *m){
    off_t size;
    int fd=psx_regular("disc.cue",&size);
    if(fd==-2)return 0;
    if(fd<0)return -1;
    FILE *f=fdopen(fd,"r");
    if(!f){close(fd);return -1;}
    char line[512],file[256],kind[32],extra;
    unsigned tracks=0,start=0,index=0,gap=0;
    int indexed=0,rc=-1;
    while(fgets(line,sizeof line,f)){
        if(!strchr(line,'\n')&&!feof(f))goto done;
        char *p=line+strspn(line," \t\r\n");
        if(!*p||!strncmp(p,"REM ",4)||!strncmp(p,"TITLE ",6)||!strncmp(p,"PERFORMER ",10))continue;
        unsigned n,mm,ss,ff;
        if(sscanf(p,"FILE \"%255[^\"]\" %31s %c",file,kind,&extra)==2 ||
           sscanf(p,"FILE %255s %31s %c",file,kind,&extra)==2){
            if(m->fd>=0||tracks||strcmp(kind,"BINARY")||strpbrk(file,"/\\:")||file[0]=='.')goto done;
            m->fd=psx_regular(file,&size);
            if(m->fd<0||size<=0||size%PSX_RAW||size/PSX_RAW>449849)goto done;
            m->sectors=(unsigned)(size/PSX_RAW);
        }else if(sscanf(p,"TRACK %u %31s %c",&n,kind,&extra)==2){
            if(m->fd<0||n!=tracks+1||n>99||(tracks&&!indexed))goto done;
            if(tracks?strcmp(kind,"AUDIO"):(strcmp(kind,"MODE2/2352")&&strcmp(kind,"MODE1/2352")))goto done;
            tracks=n;indexed=0;gap=0;
        }else if(sscanf(p,"INDEX %u %u:%u:%u %c",&index,&mm,&ss,&ff,&extra)==4){
            if(!tracks||indexed||index>1||mm>99||ss>=60||ff>=75)goto done;
            unsigned pos=mm*4500+ss*75+ff;
            if(pos>=m->sectors||(tracks==1?pos!=0:pos<=start))goto done;
            if(!index){if(gap||tracks==1)goto done;gap=pos;continue;}
            if(gap&&gap>=pos)goto done;
            indexed=1;start=pos;
            unsigned lba=pos+PSX_LEAD;
            if(tracks>1)m->toc[4*(tracks-1)+1]=lba-1;
            m->toc[tracks*4]=tracks==1?0:lba;
            m->toc[tracks*4+2]=psx_msf(lba)|(tracks>1?65536u:0u);
        }else goto done;
    }
    if(!indexed||!tracks||ferror(f))goto done;
    m->toc[0]=(psx_bcd(tracks)<<8)|tracks;
    m->toc[1]=m->sectors+PSX_LEAD;
    m->toc[2]=psx_msf(m->toc[1]);
    m->toc[4*tracks+1]=m->toc[1]-1;
    m->words=4*(tracks+1);
    rc=0;
done:
    fclose(f);
    if(rc&&m->fd>=0){close(m->fd);m->fd=-1;}
    return rc;
}

static int psx_sector(struct psx_media *m,psx_command issue){
    if(m->fd<0)return 0;
    unsigned v;
    if(issue(40,0,0,&v))return -1;
    if(!(v>>31))return 0;
    unsigned lba=v&0x7ffff;
    if(m->reads<24 || !(m->reads%128))printf("PSX_CD_REQ n=%u lba=%u\n",m->reads,lba);
    uint32_t words[PSX_RAW/4]={0};
    if(lba>=m->sectors+PSX_LEAD)return -1;
    if(lba>=PSX_LEAD && pread(m->fd,words,sizeof words,(off_t)(lba-PSX_LEAD)*PSX_RAW)!=PSX_RAW)return -1;
    if(issue(41,lba,PSX_RAW,NULL))return -1;
    for(unsigned i=0;i<PSX_RAW/4;i+=2)
        if(issue(42,words[i],words[i+1],NULL))return -1;
    m->reads++;
    if(m->reads<=24)printf("PSX_CD_DONE n=%u lba=%u\n",m->reads,lba);
    return 1;
}

