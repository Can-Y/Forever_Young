#define _FILE_OFFSET_BITS 64
#define _POSIX_C_SOURCE 200809L
#include "core_packages.h"
#include "k02.h"
#include "console_frontend.h"
#include "../experiments/console_switch_adapter_20261210/threecore_switch_linux.h"
#include "fw_sha256.h"
#include "release_key.h"
#include "optional/monocypher-ed25519.h"
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <unistd.h>

/* Published once before the index worker starts. Only the UI thread changes
 * active_slot or stages a target. The original target is always restored. */
#ifdef AX7020_SEGA_SLOTS
static struct core_package sega_home[]={
    {.id="GG", .name="Game Gear", .extension=".gg", .backend=5, .rom="/mnt/sd/games/GG"},
    {.id="SG-1000", .name="SG-1000", .extension=".sg", .backend=5, .rom="/mnt/sd/games/SG-1000"}
};
_Static_assert(MENU_HOME_COUNT-AX7020_CORE_COUNT==sizeof sega_home/sizeof *sega_home,"home slots");
#endif
static struct core_package packages[MENU_SLOT_MAX-MENU_HOME_COUNT];
static unsigned count,active_slot,pending_slot;
static struct threecore_target *targets;
static unsigned k02_fresh_slot;

/* One serial import server, separate from live UI, art and scan workers.
 * Don't invalidate their pointers when a new ID sorts before an existing one. */
static struct core_package imported[MENU_SLOT_MAX-MENU_HOME_COUNT];
static _Thread_local unsigned import_count;
/* Only expand a verified atari-v1 manifest. The slots share its physical
 * directory, digest and stamp. Prefer the combined image over a standalone
 * slot with the same ID, without touching either package on disk. */
static int expand_atari(struct core_package *list,unsigned *used,
                        const struct core_package *image,const char *root){
    const char *ids[]={"A2600","A5200","A7800"};
    const char *extensions[]={".a26",".a52",".a78"};
    struct core_package slots[3];
    unsigned keep=0;
    for(unsigned i=0;i<3;i++){
        slots[i]=*image;
        slots[i].atari=i+1;
        strcpy(slots[i].id,ids[i]);
        strcpy(slots[i].extension,extensions[i]);
        snprintf(slots[i].name,sizeof slots[i].name,"Atari %s",ids[i]+1);
        slots[i].name_cn[0]=0;
        if(snprintf(slots[i].rom,sizeof slots[i].rom,"%s/games/%s",root,ids[i])>=(int)sizeof slots[i].rom)
            return -1;
    }
    for(unsigned i=0;i<*used;i++)
        if(strcmp(list[i].id,ids[0]) && strcmp(list[i].id,ids[1]) && strcmp(list[i].id,ids[2]))keep++;
    if(keep+3>MENU_SLOT_MAX-MENU_HOME_COUNT)return -1;
    keep=0;
    for(unsigned i=0;i<*used;i++)
        if(strcmp(list[i].id,ids[0]) && strcmp(list[i].id,ids[1]) && strcmp(list[i].id,ids[2]))
            list[keep++]=list[i];
    for(unsigned i=0;i<3;i++){
        unsigned pos=0;
        while(pos<keep && strcmp(list[pos].id,ids[i])<0)pos++;
        memmove(list+pos+1,list+pos,(keep-pos)*sizeof *list);
        list[pos]=slots[i];
        keep++;
    }
    *used=keep;
    return 0;
}
unsigned package_count(void){return MENU_HOME_COUNT+(import_count?import_count:count);}
void package_import_note(const struct core_package *pkg){
    if(!import_count){
        memcpy(imported,packages,sizeof packages);
        import_count=count;
    }
    if(pkg->atari){
        expand_atari(imported,&import_count,pkg,"/mnt/sd");
        return;
    }
    unsigned pos=0;
    while(pos<import_count && strcmp(imported[pos].id,pkg->id)<0)pos++;
    if(pos==import_count || strcmp(imported[pos].id,pkg->id)){
        if(import_count>=MENU_SLOT_MAX-MENU_HOME_COUNT)return;
        memmove(imported+pos+1,imported+pos,(import_count-pos)*sizeof *pkg);
        import_count++;
    }
    imported[pos]=*pkg;
}
unsigned package_active(void){return active_slot;}
int package_linear(unsigned slot){
    const struct core_package *p=package_get(slot);
    return p && p->linear;
}
const char *package_image_id(unsigned backend,const char *fallback){
    const struct core_package *p=package_get(pending_slot?pending_slot:active_slot);
    return p && p->external && p->backend==backend?p->id:fallback;
}
int package_is_md(void){
    const struct core_package *pkg=package_get(active_slot);
    return pkg && pkg->mega_drive;
}
int package_md_v8(void){
    const struct core_package *p=package_get(pending_slot?pending_slot:active_slot);
    return p && p->md_v8;
}
int k02_psx(void){
    const struct core_package *p=package_get(pending_slot?pending_slot:active_slot);
    return p && p->backend==5 && p->external && !strcmp(p->id,"PSX");
}
unsigned package_ngp(void){
    const struct core_package *p=package_get(pending_slot?pending_slot:active_slot);
    if(!p || !p->external || p->backend!=5)return 0;
    return !strcmp(p->id,"NGP")?18u:!strcmp(p->id,"NGPC")?19u:0;
}
int package_pending_linear(void){
    const struct core_package *p=package_get(pending_slot);
    return p && p->linear && !p->cps && !package_ngp() && !k02_psx();
}
unsigned package_cps(void){
    const struct core_package *p=package_get(pending_slot);
    if(!p || p->backend!=5)p=package_get(active_slot);
    return p?p->cps:0;
}
int package_cps_hi64(void){
    const struct core_package *p=package_get(pending_slot);
    if(!p || p->backend!=5)p=package_get(active_slot);
    return p && p->cps_hi64;
}
const struct core_package *package_get(unsigned slot){
#ifdef AX7020_SEGA_SLOTS
    if(slot>AX7020_CORE_COUNT && slot<=MENU_HOME_COUNT)
        return &sega_home[slot-AX7020_CORE_COUNT-1];
#endif
    return slot>MENU_HOME_COUNT && slot<=package_count() ?
        &(import_count?imported:packages)[slot-MENU_HOME_COUNT-1] : NULL;
}
unsigned package_backend(unsigned slot){
    const struct core_package *p=package_get(slot);
    return p?p->backend:slot<=AX7020_CORE_COUNT?slot:0;
}
const char *package_rom_dir(unsigned backend,const char *fallback){
    const struct core_package *p=package_get(active_slot);
    return p && p->backend==backend?p->rom:fallback;
}

uint32_t package_stamp(unsigned backend,uint32_t fallback){
    const struct core_package *p=package_get(pending_slot);
    if(!p || p->backend!=backend)p=package_get(active_slot);
    return p && p->backend==backend && p->external?p->stamp:fallback;
}

int package_id_allowed(const char *id){
    if(!strcmp(id,"PSX"))return 0; /* pinned RAM slot only */
    size_t n=strlen(id);
    if(!n || n>24 || id[0]=='-' || id[0]=='_')return 0;
    for(size_t i=0;i<n;i++)
        if(!strchr("ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-",id[i]))return 0;
#ifdef AX7020_SEGA_SLOTS
    for(unsigned i=0;i<sizeof sega_home/sizeof *sega_home;i++)
        if(!strcmp(id,sega_home[i].id))return 0;
#endif
#ifdef AX7020_SEGA_SHARED
    /* These are data directories of the SMS library, not SD packages. */
    if(!strcmp(id,"GG") || !strcmp(id,"SG-1000"))return 0;
#endif
    static const char *const reserved[]={"NES","GB","GBA","SNES","SMS","NEOGEO","GBC"};
    for(unsigned i=0;i<sizeof reserved/sizeof *reserved;i++)
        if(!strcmp(id,reserved[i]))return 0;
    return 1;
}

/* v1 uses a flat JSON object with literal strings. Reject duplicate/unknown
 * keys, escapes, truncation, trailing data and embedded NULs. */
static const char *space(const char *s){return s+strspn(s," \r\n\t");}
static const char *literal(const char *s,char *out,size_t cap){
    if(*s++!='"')return NULL;
    while(*s!='"'){
        if((unsigned char)*s<32 || *s=='\\' || cap--<=1)return NULL;
        *out++=*s++;
    }
    *out=0;
    return space(s+1);
}
static int parse(struct core_package *p,const char *s,const char *id){
    char format[16],loader[16],firmware[16],key[20];
#define FIELD(k,v) {k,v,sizeof(v)}
    struct field {const char *key;char *out;size_t cap;} fields[]={
        FIELD("format",format),FIELD("id",p->id),FIELD("name",p->name),
        FIELD("loader",loader),FIELD("extension",p->extension),
        FIELD("firmware",firmware),FIELD("name_cn",p->name_cn)
    };
#undef FIELD
    unsigned seen=0;
    s=space(s);
    if(*s++!='{')return -1;
    for(;;){
        s=literal(space(s),key,sizeof key);
        if(!s || *s++!=':')return -1;
        unsigned i=0;
        while(i<sizeof fields/sizeof *fields && strcmp(key,fields[i].key))i++;
        if(i==sizeof fields/sizeof *fields || (seen&(1u<<i)))return -1;
        seen|=1u<<i;
        s=literal(space(s),fields[i].out,fields[i].cap);
        if(!s || !fields[i].out[0])return -1;
        if(*s=='}')break;
        if(*s++!=',')return -1;
    }
    if(*space(s+1) || (seen&63)!=63 || strcmp(format,"AX7020-v1") ||
       strcmp(p->id,id))return -1;
    for(const unsigned char *c=(const unsigned char *)p->name;*c;c++)
        if(*c>126)return -1;
    p->external=!strcmp(firmware,"core.bin");
    if(!p->external && strcmp(firmware,"builtin"))return -1;
#ifdef AX7020_CPS_TV11
    static const struct {const char *id,*loader;unsigned kind,hi64;} cps_loaders[]={
        {"GNG","gng-k08",22,0},
        {"CPS1","cps1-tv11d",1,0},{"CPS15","cps15-tv11d",15,0},
        {"CPS2","cps2-tv11d",2,0},{"CPS2","cps2-hi64",2,1}
    };
    int saw_cps_id=0;
    for(unsigned i=0;i<sizeof cps_loaders/sizeof *cps_loaders;i++){
        if(strcmp(id,cps_loaders[i].id))continue;
        saw_cps_id=1;
        if(strcmp(loader,cps_loaders[i].loader) || strcmp(p->extension,".rom") ||
           !p->external || !targets[5].source_name)continue;
        p->backend=5;p->cps=cps_loaders[i].kind;p->cps_hi64=cps_loaders[i].hi64;p->linear=1;
        return 0;
    }
    if(saw_cps_id)return -1;
#endif
    if(!strcmp(id,"LYNX") || !strcmp(loader,"lynx-v1")){
        if(strcmp(id,"LYNX") || strcmp(loader,"lynx-v1") || !p->external ||
           strcmp(p->extension,".lnx") || !targets[5].source_name)return -1;
        p->backend=5; p->linear=1;
        return 0;
    }
    if(!strcmp(loader,"md-rom1") || !strcmp(loader,"md-rom1-v8")){
        if(!p->external || strcmp(id,"MD") || strcmp(p->extension,".md") ||
           !targets[5].source_name)return -1;
        p->backend=5;
        p->linear=p->mega_drive=1;
        p->md_v8=!strcmp(loader,"md-rom1-v8");
        return 0;
    }
    if(!strcmp(loader,"atari-v1")){
        if(!p->external || strcmp(id,"ATARI") || strcmp(p->extension,".a26") ||
           !targets[5].source_name)return -1;
        p->backend=5;p->linear=1;p->atari=1;
        return 0;
    }
    if(!strcmp(id,"NGP") || !strcmp(id,"NGPC")){
        int color=!strcmp(id,"NGPC");
        if(!p->external || !targets[5].source_name ||
           strcmp(loader,color?"ngpc-tv11":"ngp-tv11") ||
           strcmp(p->extension,color?".ngc":".ngp"))return -1;
        p->backend=5;p->linear=1;return 0;
    }
    if(!strcmp(id,"FDS") || !strcmp(loader,"fds-v1")){
        if(strcmp(id,"FDS") || strcmp(loader,"fds-v1") || !p->external ||
           strcmp(p->extension,".fds") || !targets[1].source_name)return -1;
        p->backend=1;
        return 0;
    }
    if(!strcmp(loader,"linear-v1")){
        /* The capture/input/return shell is shared with the SMS backend.
         * Never send ROM1 commands to a built-in or unsigned image. */
        if(!p->external || !targets[5].source_name || p->extension[0]!='.' ||
           strlen(p->extension)<3 || strspn(p->extension+1,"abcdefghijklmnopqrstuvwxyz0123456789")!=strlen(p->extension+1))
            return -1;
        p->backend=5;
        p->linear=1;
        return 0;
    }
    static const struct {const char *name,*extension;unsigned backend;} profiles[]={
        {"nes",".nes",1},{"gb",".gb",2},{"snes",".sfc",4},{"snes",".smc",4},
        {"sms",".sms",5},{"sms",".bin",5},
#ifdef AX7020_SMS_GG_SG
        {"sms",".gg",5},{"sms",".sg",5},
#endif
#ifdef AX7020_GBC_IMAGE
        {"gbc",".gbc",7},
#endif
    };
    for(unsigned i=0;i<sizeof profiles/sizeof *profiles;i++){
        if(strcmp(loader,profiles[i].name) || strcmp(p->extension,profiles[i].extension))continue;
        p->backend=profiles[i].backend;
        return targets[p->backend].source_name?0:-1;
    }
    return -1;
}

static int read_file(int dir,const char *name,unsigned char *out,size_t cap){
    int fd=openat(dir,name,O_NOFOLLOW|O_CLOEXEC|O_NONBLOCK|O_RDONLY);
    if(fd<0)return -1;
    struct stat st;
    int n=-1;
    if(!fstat(fd,&st) && S_ISREG(st.st_mode) && st.st_size>0 &&
       (uint64_t)st.st_size<=cap && read(fd,out,cap)==st.st_size)n=(int)st.st_size;
    close(fd);
    return n;
}
static int verify_image(int fd,struct core_package *p){
    struct stat st;
    if(fstat(fd,&st) || !S_ISREG(st.st_mode) || st.st_size!=4045564)return -1;
    fw_sha256 hash;
    fw_sha256_init(&hash);
    unsigned char buf[16384];
    for(off_t offset=0;offset<st.st_size;){
        ssize_t n=read(fd,buf,sizeof buf);
        if(n<=0 || (!offset && (n<52 || memcmp(buf+48,"\x66\x55\x99\xaa",4))))return -1;
        if(!offset){
            /* Same USR_ACCESS write as io36/menu.py. Its value is covered by
             * the signed digest. Hardware still has to report it on attach. */
            for(ssize_t i=52;i+8<=n && i+8<=4096;i+=4){
                if(memcmp(buf+i,"\x01\xa0\x01\x30",4))continue;
                p->stamp=(uint32_t)buf[i+4] | (uint32_t)buf[i+5]<<8 |
                         (uint32_t)buf[i+6]<<16 | (uint32_t)buf[i+7]<<24;
                break;
            }
            if(!p->stamp || (p->cps==22 && p->stamp!=0x474e0801u))return -1;
        }
        fw_sha256_update(&hash,buf,(size_t)n);
        offset+=n;
    }
    fw_sha256_finish(&hash,p->digest);
    return 0;
}
static int inspect(int dir,const char *id,struct core_package *p){
    unsigned char message[72+2048+1]="FZCORE02",signature[64];
    char *json=(char *)message+72;
    int n=read_file(dir,"core.json",message+72,2048);
    if(n<=0 || memchr(json,0,n) || parse(p,json,id))return -1;
    if(!p->external){
        struct stat st;
        return fstatat(dir,"core.bin",&st,AT_SYMLINK_NOFOLLOW)<0 && errno==ENOENT?0:-1;
    }
    if(read_file(dir,"core.sig",signature,sizeof signature)!=64)return -1;
    int fd=openat(dir,"core.bin",O_NOFOLLOW|O_RDONLY|O_CLOEXEC|O_NONBLOCK);
    if(fd<0)return -1;
    int rc=verify_image(fd,p);
    close(fd);
    if(rc)return -1;
    if((!strcmp(id,"NGP") && p->stamp!=0x4b051201u) ||
       (!strcmp(id,"NGPC") && p->stamp!=0x4b051301u))return -1;
    /* Bind the release to this exact board/backend build. The existing
     * staging path rechecks the payload hash before programming the PL. */
    memcpy(message+8,targets[p->backend].sha256,32);
    memcpy(message+40,p->digest,32);
    int valid=crypto_ed25519_check(signature,release_key,message,72+n);
#ifdef TV11_AUDIO9
    /* Keep the two previously supported TV11 package identities for
     * backend 5. Only its built-in FPGA image changed after v18. */
#ifdef TV19_SMS_PREDECESSOR
    if(valid && p->backend==5){
        static const uint8_t sms18[32]=TV19_SMS_PREDECESSOR;
        memcpy(message+8,sms18,sizeof sms18);
        valid=crypto_ed25519_check(signature,release_key,message,72+n);
    }
#endif
    if(valid && p->backend==1 && !strcmp(p->id,"FDS")){
        static const uint8_t nes25[32]={10,7,2,15,22,207,52,2,61,214,76,62,38,100,118,201,249,77,219,252,71,62,103,145,139,56,168,95,10,43,33,73}, fds25[32]={146,242,240,247,86,156,253,211,6,99,218,78,106,203,234,28,5,163,52,60,71,46,70,246,31,114,175,70,93,53,153,195};
        if(!memcmp(p->digest,fds25,32)){
            memcpy(message+8,nes25,32);
            valid=crypto_ed25519_check(signature,release_key,message,72+n);
        }
    }
    if(valid && strcmp(p->id,"FDS")){
        static const uint8_t previous[8][32]=A9_TV11_PREDECESSORS;
        memcpy(message+8,previous[p->backend],32);
        valid=crypto_ed25519_check(signature,release_key,message,72+n);
    }
#endif
    return valid?-2:0;
}
int package_validate_dir(int fd,const char *id,struct core_package *out){
    if(!targets || !package_id_allowed(id))return -1;
    memset(out,0,sizeof *out);
    return inspect(fd,id,out);
}

/* VFAT cannot exchange two nonempty directories atomically. If a reset
 * occurs between renames, bring back only a fully validated predecessor. */
static void restore_interrupted(int parent){
    int fd=openat(parent,".",O_DIRECTORY|O_CLOEXEC|O_RDONLY);
    if(fd<0)return;
    DIR *dirs=fdopendir(fd);
    if(!dirs){close(fd);return;}
    struct dirent *e;
    while((e=readdir(dirs))){
        if(strncmp(e->d_name,".prev-",6))continue;
        const char *id=e->d_name+6;
        struct stat st;
        if(!package_id_allowed(id) || !fstatat(parent,id,&st,AT_SYMLINK_NOFOLLOW) || errno!=ENOENT)continue;
        int old=openat(parent,e->d_name,O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC|O_RDONLY);
        if(old<0)continue;
        struct core_package saved;
        int ok=!package_validate_dir(old,id,&saved);
        close(old);
        if(ok && !renameat(parent,e->d_name,parent,id)){
            fsync(parent);
            printf("CORE_RESTORED id=%s\n",id);
        }
    }
    closedir(dirs);
}
#ifdef AX7020_TV_MENU
#include "system_art.inc"
#endif
void package_discover(const char *root,struct threecore_target *table){
#ifdef AX7020_TV_MENU
    system_art_reset();
#endif
    targets=table;
    k02_fresh_slot=0;import_count=count=active_slot=0;
    char path[512];
    if(!root || !table || snprintf(path,sizeof path,"%s/cores",root)>=(int)sizeof path)return;
#ifdef AX7020_SEGA_SLOTS
    for(unsigned i=0;i<sizeof sega_home/sizeof *sega_home;i++){
        struct core_package *p=&sega_home[i];
        int len=snprintf(p->rom,sizeof p->rom,"%s/games/%s",root,p->id);
        if(len<0 || len>=(int)sizeof p->rom)p->rom[0]=0;
    }
#endif
    int fd=open(path,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
    if(fd<0)return;
    restore_interrupted(fd);
    DIR *dir=fdopendir(fd);
    if(!dir){close(fd);return;}
    struct core_package atari={0};
    struct dirent *ent;
    DIR *legacy=dir;
    DIR *extra=NULL;
    for(int source=0;source<2;source++){
      if(source){
        int n=snprintf(path,sizeof path,"%s/v22/cores",root);
        if(n<0 || n>=(int)sizeof path)break;
        fd=open(path,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
        if(fd<0)break;
        extra=fdopendir(fd);
        if(!extra){close(fd);break;}
        dir=extra;
      }
      while((ent=readdir(dir))){
        const char *id=ent->d_name;
        static const char *const bundled[]={"ATARI","FDS","GNG","LYNX","NGP","NGPC","SGX","WS"};
        unsigned index=0;
        while(index<sizeof bundled/sizeof *bundled && strcmp(id,bundled[index]))index++;
        if((index<sizeof bundled/sizeof *bundled)!=source)continue;
        if(!package_id_allowed(id))continue;
        unsigned pos=0;
        while(pos<count && strcmp(packages[pos].id,id)<0)pos++;
        if(pos>=sizeof packages/sizeof *packages)continue;
        int sub=openat(fd,id,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
        if(sub<0)continue;
        struct core_package p={0};
        int rc=inspect(sub,id,&p);
        close(sub);
        if(rc || snprintf(p.source,sizeof p.source,"%s/%s",path,id)>=(int)sizeof p.source ||
           snprintf(p.rom,sizeof p.rom,"%s/games/%s",root,id)>=(int)sizeof p.rom){
            printf("CORE_PACKAGE rejected id=%s\n",id);
            continue;
        }
        if(p.atari){atari=p;continue;}
        if(count<sizeof packages/sizeof *packages)count++;
        memmove(packages+pos+1,packages+pos,(count-pos-1)*sizeof p);
        packages[pos]=p;
    }
    }
    if(atari.atari && expand_atari(packages,&count,&atari,root))
        puts("CORE_PACKAGE ATARI needs three available slots");
    if(extra && count<sizeof packages/sizeof *packages && table[5].source_name &&
       !k02_add(root,&packages[count]))count++;
#ifdef AX7020_TV_MENU
    if(extra)system_art_load(dirfd(extra));
    system_art_load(dirfd(legacy));
#endif
    if(extra)closedir(extra);
    closedir(legacy);
    for(unsigned i=0;i<count;i++)
        printf("CORE_PACKAGE slot=%u id=%s backend=%u external=%u\n",
               MENU_HOME_COUNT+i+1,packages[i].id,packages[i].backend,packages[i].external);
}


int k02_reserve_start(void){
    if(!k02_psx() || !active_slot || k02_fresh_slot!=active_slot)return 0;
    k02_fresh_slot=0;
    return 1;
}
static int route(struct console_frontend *f,unsigned backend,unsigned slot){
    pending_slot=slot;
    int rc=f->ops->switch_core(f->ctx,f->active,backend);
    pending_slot=0;
    if(!rc){
        f->active=backend;
        active_slot=slot;
        k02_fresh_slot=k02_psx()?slot:0;
    }else if(rc!=-1)f->state=CONSOLE_QUARANTINED;
    return rc;
}
int package_switch(struct console_frontend *f,unsigned slot){
    const struct core_package *prev=package_get(active_slot),*p=package_get(slot);
    unsigned backend=package_backend(slot);
    if(!backend)return -1;
    if(f->active==backend){
        if(slot==active_slot || ((!p || !p->external) && (!prev || !prev->external)) ||
           (p && prev && p->atari && prev->atari && p->stamp==prev->stamp &&
            !memcmp(p->digest,prev->digest,sizeof p->digest))){
            active_slot=slot;
            return 0;
        }
        /* The hardware router treats old==new as a no-op. Return through
         * the resident GBA shell before switching compatible PL variants. */
        if(f->ops->ready(f->ctx,3)!=1)return -1;
        int rc=route(f,3,3);
        if(rc)return rc;
    }
    if(!p || !p->external)return route(f,backend,slot);
    struct threecore_target *target=&targets[backend],original=*target;
    target->source_dir=p->source;
    target->source_name="core.bin";
    if(!strcmp(p->id,"PSX")){
        target->firmware_name="fc-psx.bin";
        target->source_dir="/cores";
        target->source_name="psx.bin";
    }
    memcpy(target->sha256,p->digest,32);
    int rc=route(f,backend,slot);
    *target=original;
    return rc;
}
