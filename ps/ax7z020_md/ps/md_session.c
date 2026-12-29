#define _GNU_SOURCE
#include "md_session.h"
#include "save_posix.h"
#include "fw_sha256.h"
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <sys/stat.h>
#include <errno.h>

/* A/B journal keyed by the exact, de-headered ROM. Each copy includes its
 * own digest so a torn write cannot silently replace the last good save. */
enum { MD_MAX=32768, META=48, CHECK=32 };
struct save_copy {
    uint8_t magic[8],rom_id[32];
    uint32_t generation,size;
    uint8_t bytes[MD_MAX+CHECK];
};
_Static_assert(offsetof(struct save_copy,bytes)==META,"save layout");
static struct {
    struct save_copy current,scratch;
    char path[512],file[2][72];
    unsigned active,size;
} journal;

static void sha(const void *src,size_t size,uint8_t *out){
    fw_sha256 hash;
    fw_sha256_init(&hash);
    fw_sha256_update(&hash,src,size);
    fw_sha256_finish(&hash,out);
}
static unsigned be32(const uint8_t *p){
    return (uint32_t)p[0]<<24|(uint32_t)p[1]<<16|(uint32_t)p[2]<<8|p[3];
}
unsigned md_sram_size(const uint8_t *rom,size_t length){
    if(!rom || length<512 || memcmp(rom+432,"RA\xf8\x20",4))return 0;
    unsigned start=be32(rom+436),end=be32(rom+440);
    if(start!=0x200001 || end<=start || !(end&1) || end>0x20ffff)return 0;
    return (end-start)/2+1;
}
const char *md_last_save(void){return journal.file[journal.active];}
static int valid(struct save_copy *s,const uint8_t id[32]){
    uint8_t digest[32];
    if(memcmp(s->magic,"MD8SAVE1",8) || memcmp(s->rom_id,id,32) ||
       s->size!=journal.size || !s->generation)return 0;
    sha(s,META+s->size,digest);
    return !memcmp(digest,s->bytes+s->size,32);
}
int md_restore_cart(const char *dir,const uint8_t *rom,uint32_t bytes,md_command cmd){
    struct stat st;
    uint8_t id[32];
    memset(&journal,0,sizeof journal);
    unsigned size=md_sram_size(rom,bytes);
    if(!size)return 0;
    if(!dir || !cmd || strlen(dir)>=sizeof journal.path)return -1;
    if(mkdir(dir,0755) && errno!=EEXIST)return -1;
    if(lstat(dir,&st) || !S_ISDIR(st.st_mode))return -1;
    journal.size=size;
    strcpy(journal.path,dir);
    sha(rom,bytes,id);
    char hex[65];
    for(unsigned i=0;i<32;i++)snprintf(hex+2*i,3,"%02x",id[i]);
    int damaged=0;
    for(unsigned slot=0;slot<2;slot++){
        snprintf(journal.file[slot],72,"%s.%c.sav",hex,'a'+slot);
        struct save_copy *s=&journal.scratch;
        int rc=save_posix_load(dir,journal.file[slot],s,META+size+CHECK);
        if(rc==1)continue;
        if(rc || !valid(s,id)){damaged++;continue;}
        if(s->generation>journal.current.generation){
            journal.current=*s;
            journal.active=slot;
        }
    }
    struct save_copy *s=&journal.current;
    if(!s->generation){
        if(damaged){puts("MD_SAVE_CORRUPT");return -1;}
        memcpy(s->magic,"MD8SAVE1",8);memcpy(s->rom_id,id,32);s->size=size;
        journal.active=1;
        printf("MD_SRAM_NEW bytes=%u\n",size);
        return 0;
    }
    for(unsigned i=0;i<size;i++){
        if(s->bytes[i]!=0xff && cmd(7,i,s->bytes[i],NULL))return -2;
    }
    printf("MD_SRAM_RESTORED bytes=%u generation=%u degraded=%d\n",size,s->generation,damaged);
    return 0;
}
int md_save_cart(md_command cmd){
    if(!journal.size)return 0;
    uint32_t status;
    if(cmd(1,0,0,&status) || (status&0x71)!=1)return -2;
    if(!(status&8)){puts("MD_SRAM_CLEAN");return 0;}
    struct save_copy *s=&journal.current;
    if(s->generation==UINT32_MAX)return -1;
    for(unsigned i=0;i<s->size;i++){
        unsigned value;
        if(cmd(6,i,0,&value) || value>255)return -2;
        s->bytes[i]=(uint8_t)value;
    }
    s->generation++;
    sha(s,META+s->size,s->bytes+s->size);
    const char *file=journal.file[journal.active^1];
    size_t len=META+s->size+CHECK;
    if(save_posix_commit(journal.path,file,s,len) ||
       save_posix_load(journal.path,file,&journal.scratch,len) ||
       memcmp(&journal.scratch,s,len)){
        puts("MD_SRAM_WRITE_FAILED");
        return -1;
    }
    if(cmd(8,0,0,NULL))return -2;
    journal.active^=1;
    printf("MD_SRAM_COMMITTED bytes=%u generation=%u file=%s\n",s->size,s->generation,file);
    return 0;
}
