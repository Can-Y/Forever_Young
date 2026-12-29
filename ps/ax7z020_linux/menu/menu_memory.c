#define _POSIX_C_SOURCE 200809L
#include "menu_memory.h"
#include "core_packages.h"
#include "menu_sd.h"
#include "tv_menu.h"
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <unistd.h>

/* One process owns the menu. Update only the older of two fixed-size
 * records, so a torn write never requires a valid directory rename. */
enum { CORES=MENU_HOME_COUNT, NAME_BYTES=65, SAVE_DELAY_MS=400 };
struct settings {
    unsigned char magic[4];
    uint32_t sequence;
    unsigned char chinese,core;
    char file[CORES][NAME_BYTES];
    uint32_t crc;
};
#ifdef AX7020_SEGA_SLOTS
_Static_assert(sizeof(struct settings)==600,"nine-system settings format changed");
static const char *const slots[]={"menu9-a.cfg","menu9-b.cfg"};
#elif defined(AX7020_GBC_IMAGE)
_Static_assert(sizeof(struct settings)==472,"seven-core settings format changed");
static const char *const slots[]={"menu7-a.cfg","menu7-b.cfg"};
#else
_Static_assert(sizeof(struct settings)==404,"settings format changed");
static const char *const slots[]={"menu-a.cfg","menu-b.cfg"};
#endif
static struct settings current;
static int directory_fd=-1, dirty;
static uint64_t deadline;

static uint32_t checksum(const struct settings *s){
    const unsigned char *bytes=(const unsigned char *)s;
    uint32_t crc=~0u;
    for(size_t i=0;i<sizeof(*s)-4;i++){
        crc^=bytes[i];
        for(int bit=0;bit<8;bit++)crc=(crc>>1)^((crc&1)?0xedb88320u:0u);
    }
    return ~crc;
}
#ifdef TV11_SHELF
/* The v11 menu7 record remains byte compatible. A separate sidecar
 * restores a dynamic package by ID, only for the matching record. */
static char library_id[25];
static const char *const library_files[]={"shelf-a.cfg","shelf-b.cfg"};
static void remember_library(uint32_t sequence){
    unsigned char buf[33]={0};
    memcpy(buf,&sequence,4);
    memcpy(buf+4,library_id,sizeof library_id);
    uint32_t crc=checksum(&current);memcpy(buf+29,&crc,4);
    int fd=openat(directory_fd,library_files[sequence&1u],
                  O_WRONLY|O_CREAT|O_TRUNC|O_NOFOLLOW|O_CLOEXEC,0600);
    if(fd<0)return;
    if(write(fd,buf,sizeof buf)!=(ssize_t)sizeof buf || fsync(fd))puts("SHELF_MEMORY write failed");
    close(fd);fsync(directory_fd);
}
static void restore_library(struct console_input *input){
    library_id[0]=0;
    int fd=openat(directory_fd,library_files[current.sequence&1u],
                  O_RDONLY|O_NOFOLLOW|O_NONBLOCK|O_CLOEXEC);
    if(fd<0)return;
    unsigned char buf[34];
    int n=read(fd,buf,sizeof buf);close(fd);
    if(n!=33 || memcmp(buf,&current.sequence,4) || memcmp(buf+29,&current.crc,4) ||
       buf[28] || !buf[4])return;
    for(unsigned i=CORES+1;i<=package_count();i++){
        const struct core_package *p=package_get(i);
        if(p && !strcmp(p->id,(const char *)buf+4)){
            strcpy(library_id,p->id);input->picker.selected=i-1;break;
        }
    }
}
#endif
static int read_slot(unsigned slot,struct settings *s){
    int fd=openat(directory_fd,slots[slot],O_RDONLY|O_CLOEXEC|O_NOFOLLOW|O_NONBLOCK);
    if(fd<0)return 0;
    struct stat st;
    int valid=!fstat(fd,&st) && S_ISREG(st.st_mode) && st.st_size==(off_t)sizeof(*s) &&
        read(fd,s,sizeof(*s))==(ssize_t)sizeof(*s);
    close(fd);
    if(!valid || memcmp(s->magic,"TVM1",4) || s->crc!=checksum(s) ||
       (s->sequence&1u)!=slot || s->chinese>1 || !s->core || s->core>CORES)return 0;
    for(unsigned i=0;i<CORES;i++){
        if(!memchr(s->file[i],0,NAME_BYTES) || strpbrk(s->file[i],"/\\"))return 0;
    }
    return 1;
}
void menu_memory_open(const char *directory,struct console_input *input){
    if(directory_fd>=0)close(directory_fd);
    directory_fd=open(directory,O_RDONLY|O_DIRECTORY|O_CLOEXEC|O_NOFOLLOW);
    dirty=0;
    current=(struct settings){.magic={'T','V','M','1'},.core=input->picker.selected+1,.chinese=tv_chinese()};
    if(directory_fd<0){
        printf("MENU_MEMORY unavailable errno=%d\n",errno);
        return;
    }
    int found=0;
    for(unsigned i=0;i<2;i++){
        struct settings candidate;
        if(read_slot(i,&candidate) &&
           (!found || (int32_t)(candidate.sequence-current.sequence)>0)){
            current=candidate;
            found=1;
        }
    }
    if(current.chinese!=tv_chinese())tv_toggle_language();
    input->picker.selected=current.core-1;
#ifdef TV11_SHELF
    restore_library(input);
#endif
    printf("MENU_MEMORY %s seq=%u core=%u zh=%u\n",found?"restore":"default",
           current.sequence,current.core,current.chinese);
}
static int save_slot(void){
    struct settings next=current;
    next.sequence++;
    next.crc=checksum(&next);
    int fd=openat(directory_fd,slots[next.sequence&1u],
                  O_WRONLY|O_CREAT|O_TRUNC|O_NOFOLLOW|O_CLOEXEC,0600);
    if(fd<0)return -1;
    ssize_t n=write(fd,&next,sizeof(next));
    int failed=n!=(ssize_t)sizeof(next) || fsync(fd);
    if(close(fd) || failed || fsync(directory_fd))return -1;
    current=next;
#ifdef TV11_SHELF
    remember_library(current.sequence);
#endif
    return 0;
}
void menu_memory_flush(void){
    if(!dirty || directory_fd<0)return;
    if(save_slot()){
        printf("MENU_MEMORY write failed errno=%d\n",errno);
        return;
    }
    dirty=0;
    printf("MENU_MEMORY saved seq=%u core=%u zh=%u game=%s\n",current.sequence,
           current.core,current.chinese,current.file[current.core-1]);
}
void menu_memory_step(struct console_input *input,unsigned old_state,uint64_t now){
    if(directory_fd<0)return;
    struct console_frontend *f=input->frontend;
    if(f->state!=CONSOLE_CORE_MENU && f->state!=CONSOLE_GAME_LIST)return;
    unsigned core=f->state==CONSOLE_CORE_MENU?input->picker.selected+1:f->active;
#ifdef AX7020_CORE_PACKAGES
    /* The two Sega libraries have stable slots. SD packages do not. */
    if(f->state==CONSOLE_GAME_LIST && package_active())core=package_active();
#endif
#ifdef TV11_SHELF
    const struct core_package *entry=core>CORES?package_get(core):NULL;
    const char *id=entry?entry->id:"";
    if(strcmp(library_id,id) || current.chinese!=tv_chinese()){
        strcpy(library_id,id);current.chinese=tv_chinese();
        dirty=1;deadline=now+SAVE_DELAY_MS;
    }
    if(entry){
        if(dirty && (now>=deadline || old_state!=f->state))menu_memory_flush();
        return;
    }
#endif
    if(!core || core>CORES)return;
    int changed=current.chinese!=tv_chinese() || current.core!=core;
    current.core=core;
    current.chinese=tv_chinese();
    if(f->state==CONSOLE_GAME_LIST && menu_count()){
        char *saved=current.file[core-1];
        if(old_state==CONSOLE_CORE_MENU){
            if(*saved)for(uint32_t i=0;i<menu_count();i++){
                const char *file=menu_index_name(i);
                if(file && !strcasecmp(file,saved)){
                    if(i && !menu_restore_selection(i)) (void)menu_refresh_page();
                    break;
                }
            }
            printf("MENU_MEMORY list core=%u index=%u file=%s\n",core,
                   menu_selected(),menu_index_name(menu_selected()));
        }
        const char *file=menu_index_name(menu_selected());
        if(file && strlen(file)<NAME_BYTES && strcmp(saved,file)){
            memset(saved,0,NAME_BYTES);
            memcpy(saved,file,strlen(file));
            changed=1;
        }
    }
    if(changed){
        dirty=1;
        deadline=now+SAVE_DELAY_MS;
    }
    if(dirty && (now>=deadline || old_state!=f->state)){
        deadline=now+5000;
        menu_memory_flush();
    }
}
