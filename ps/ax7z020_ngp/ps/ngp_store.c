// NGP1 Linux backend matching tools/flash.py. One exclusive owner per file.
#define _POSIX_C_SOURCE 200809L
#include "ngp_store.h"
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
enum { HEAD=44, PAGE=256, RECORD=258, TAIL=4 };
static uint32_t get32(const uint8_t *p){
    return p[0]|(p[1]<<8)|(p[2]<<16)|((uint32_t)p[3]<<24);
}
static void put32(uint8_t *p,uint32_t x){
    for(int i=0;i<4;i++) p[i]=(uint8_t)(x>>(8*i));
}
static uint32_t crc(const uint8_t *p,size_t n){
    uint32_t result=~0u;
    while(n--){
        result^=*p++;
        for(int i=0;i<8;i++)result=(result>>1)^((result&1)?0xedb88320u:0);
    }
    return ~result;
}
static int valid(const ngp_store *s){
    if(!s || !s->path || !s->original)return 0;
    size_t n=strlen(s->path);
    return n>7 && !strcmp(s->path+n-7,".ngpsav") && (s->bytes==524288 ||
            s->bytes==1048576 || s->bytes==2097152 || s->bytes==4194304);
}
static size_t limit(const ngp_store *s){return HEAD+TAIL+(s->bytes/PAGE)*RECORD;}
static int read_save(const ngp_store *s,uint8_t *out){
    FILE *f=fopen(s->path,"rb");
    if(!f){
        if(errno!=ENOENT)return -1;
        if(out)memcpy(out,s->original,s->bytes);
        return 0;
    }
    size_t cap=limit(s);
    uint8_t *buf=malloc(cap+1);
    if(!buf){fclose(f);return -1;}
    size_t n=fread(buf,1,cap+1,f);
    int bad=ferror(f);
    if(fclose(f))bad=1;
    if(bad || n<HEAD+TAIL || n>cap || memcmp(buf,"NGP1",4) ||
       get32(buf+4)!=s->bytes || memcmp(buf+8,s->sha256,32) ||
       get32(buf+n-TAIL)!=crc(buf,n-TAIL) ||
       (n-HEAD-TAIL)%RECORD || get32(buf+40)!=(n-HEAD-TAIL)/RECORD) {
        free(buf);return -1;
    }
    uint32_t next=0;
    for(size_t i=HEAD;i<n-TAIL;i+=RECORD){
        uint32_t page=buf[i]|(buf[i+1]<<8);
        if(page<next || page>=s->bytes/PAGE){free(buf);return -1;}
        next=page+1;
    }
    if(out){
        memcpy(out,s->original,s->bytes);
        for(size_t i=HEAD;i<n-TAIL;i+=RECORD)
            memcpy(out+(buf[i]|(buf[i+1]<<8))*PAGE,buf+i+2,PAGE);
    }
    free(buf);return 0;
}
int ngp_restore(const ngp_store *s,uint8_t *out){
    return valid(s) && out && out!=s->original ? read_save(s,out) : -1;
}
static int replace(const char *path,const uint8_t *buf,size_t size){
    char *dir=strdup(path),*tmp=malloc(strlen(path)+12);
    int result=-1,dfd=-1;
    if(!dir || !tmp)goto finish;
    char *slash=strrchr(dir,'/');
    if(slash)slash[slash==dir]=0;
    dfd=open(slash?dir:".",O_RDONLY|O_DIRECTORY);
    if(dfd<0)goto finish;
    sprintf(tmp,"%s.tmp.XXXXXX",path);
    int fd=mkstemp(tmp);
    if(fd<0)goto finish;
    FILE *f=fdopen(fd,"wb");
    if(!f){close(fd);unlink(tmp);goto finish;}
    int ok=fwrite(buf,1,size,f)==size && !fflush(f) && !fsync(fd);
    if(fclose(f))ok=0;
    if(ok && !rename(tmp,path))result=fsync(dfd);
    else unlink(tmp);
finish:
    if(dfd>=0)close(dfd);
    free(dir);free(tmp);
    return result;
}
int ngp_commit(void *store,const uint8_t *cart,uint32_t bytes,uint64_t dirty){
    const ngp_store *s=store;
    if(!valid(s) || !cart || bytes!=s->bytes || !dirty || read_save(s,NULL))return -1;
    uint8_t *buf=malloc(limit(s));
    if(!buf)return -1;
    memcpy(buf,"NGP1",4);put32(buf+4,bytes);memcpy(buf+8,s->sha256,32);
    size_t n=HEAD;
    // Include older clean changes, not just the sectors dirty this session.
    for(uint32_t p=0;p<bytes/PAGE;p++){
        if(!memcmp(s->original+p*PAGE,cart+p*PAGE,PAGE))continue;
        buf[n]=p&255;buf[n+1]=p>>8;
        memcpy(buf+n+2,cart+p*PAGE,PAGE);
        n+=RECORD;
    }
    put32(buf+40,(n-HEAD)/RECORD);
    put32(buf+n,crc(buf,n));
    int result=replace(s->path,buf,n+TAIL);
    free(buf);return result;
}
