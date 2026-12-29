#define _FILE_OFFSET_BITS 64
#define _POSIX_C_SOURCE 200809L
#include "k02.h"
#include "k02_pins.h"
#include "fw_sha256.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>
#include <fcntl.h>
#include <errno.h>

static int checked_open(int dir,const char *name,off_t length,const uint8_t digest[32]){
    int fd=openat(dir,name,O_RDONLY|O_NOFOLLOW|O_CLOEXEC|O_NONBLOCK);
    struct stat st;
    if(fd<0)return -1;
    if(fstat(fd,&st)||!S_ISREG(st.st_mode)||st.st_size!=length)goto bad;
    fw_sha256 hash;
    uint8_t buf[16384],actual[32];
    fw_sha256_init(&hash);
    for(off_t n=0;n<length;){
        ssize_t got=read(fd,buf,sizeof buf);
        if(got<=0)goto bad;
        n+=got;
        fw_sha256_update(&hash,buf,got);
    }
    fw_sha256_finish(&hash,actual);
    if(!memcmp(actual,digest,32)&&lseek(fd,0,SEEK_SET)==0)return fd;
bad:
    close(fd);
    return -1;
}
static int open_dir(const char *path){
    return open(path,O_DIRECTORY|O_RDONLY|O_NOFOLLOW|O_CLOEXEC);
}
int k02_add(const char *root,struct core_package *p){
    if(!root || !p || !*root)return -1;
    *p=(struct core_package){.id="PSX",.name="PlayStation (PSX)",.name_cn="PlayStation (PSX)",
        .extension=".cue",.backend=5,.external=1,.linear=1,.stamp=K02_STAMP};
    if(snprintf(p->source,sizeof p->source,"%s/v22/cores/PSX",root)>=(int)sizeof p->source||
       snprintf(p->rom,sizeof p->rom,"%s/games/PSX",root)>=(int)sizeof p->rom)return -1;
    int dir=open_dir("/cores");
    if(dir<0)return -1;
    int fd=checked_open(dir,"psx.bin",4045564,k02_pl_sha);
    close(dir);
    if(fd<0)return -1;
    close(fd);
    memcpy(p->digest,k02_pl_sha,32);
    return 0;
}

/* PSX retail adapter. Requires an enrolled layout and BIOS. */
#include "retail_pins.h"
#include "psx_card.h"
static const struct disc_pin *selected;
static const struct disc_pin *lookup(const char *name){
    if(name)for(unsigned i=0;i<sizeof discs/sizeof *discs;i++)
        if(!strcmp(discs[i].cue,name))return discs+i;
    return NULL;
}
int k02_known(const char *name){return lookup(name)!=NULL;}
static int disc_dir=-1,bios=-1;
static int psx_regular(const char *path,off_t *size){
    if(!strcmp(path,"disc.cue")){
        *size=selected->length;
        return checked_open(disc_dir,selected->cue,*size,selected->cue_sha);
    }
    if(strcmp(path,selected->bin))return -1;
    *size=selected->size;
    return checked_open(disc_dir,path,*size,selected->bin_sha);
}
#include "k02_disc.h"
static struct psx_media drive={.fd=-1};
void k02_close(void){
    if(drive.fd>=0)close(drive.fd);
    if(bios>=0)close(bios);
    if(disc_dir>=0)close(disc_dir);
    drive=(struct psx_media){.fd=-1};
    mc_close();selected=NULL;
    bios=disc_dir=-1;
}
int k02_disc(const char *name){
    const struct core_package *p=package_get(package_active());
    if(!p||!k02_psx()||p->stamp!=K02_STAMP||memcmp(p->digest,k02_pl_sha,32)||
       selected||drive.fd>=0||bios>=0||!(selected=lookup(name)))return -1;
    disc_dir=open_dir(p->rom);
    int sony=selected->id!=0;
    int dir=open_dir(p->source);
    if(dir<0||disc_dir<0){if(dir>=0)close(dir);k02_close();return -1;}
    bios=sony?checked_open(disc_dir,"scph5501.bin",524288,us_bios):
              checked_open(dir,"openbios.bin",524288,k02_bios_sha);
    close(dir);
    if(bios<0||psx_cue(&drive)||drive.fd<0||drive.sectors!=selected->size/2352||
       drive.words!=4*(selected->tracks+1)||drive.cards){
        k02_close();return -1;
    }
    close(disc_dir);disc_dir=-1;
    if(mc_open("/mnt/sd/saves",name)){k02_close();return -1;}
    drive.cards=1;
    printf("K02_DISC name=%s sectors=%u toc=%u cards=1 bios=%s source=%s\n",name,
           drive.sectors,drive.words,sony?"5501":"open","bin");
    return 0;
}

int k02_stage(uint8_t *base,psx_command issue){
    if(!base||!issue||bios<0||drive.fd<0)return -1;
    if(mc_stage(base))return -1;
    uint8_t *dest=base+0x600000;
    for(unsigned i=0;i<524288;i+=4096){
        uint8_t buf[4096];
        if(pread(bios,buf,sizeof buf,i)!=(ssize_t)sizeof buf)return -1;
        memcpy(dest+i,buf,sizeof buf);
        __sync_synchronize();
        if(memcmp(dest+i,buf,sizeof buf))return -1;
    }
    close(bios);bios=-1;
    for(unsigned i=0;i<drive.words;i++)if(issue(43,i,drive.toc[i],NULL))return -1;
    return 0;
}
int k02_service(psx_command issue){return psx_sector(&drive,issue);}
unsigned k02_reads(void){return drive.reads;}

int k23_edge_game(void){return 0;}
void k23_tick(const uint8_t *base,uint64_t now){mc_tick(base,now);}
int k23_finish(const uint8_t *base){return mc_finish(base);}
