#define _POSIX_C_SOURCE 200809L
#include "favorites.h"
#include "console_input.h"
#include "menu.h"
#include "menu_sd.h"
#include "menu_memory.h"
#include "menu_async.h"
#include "rom_catalog.h"
#include "shelf.h"
#include "joystick.h"
#include "fw_sha256.h"
#include <fcntl.h>
#include <unistd.h>
#include <errno.h>
#include <strings.h>
#include <stdlib.h>
#include <sys/stat.h>

struct snapshot {
    uint32_t magic,sequence,count;
    struct favorite_game item[FAV_MAX];
};
static struct snapshot saved,work;
static int directory=-1,active_copy=-1,visible,returning,broken;
static unsigned position;
static uint32_t previous;
static const char *const files[]={"favorites-a.dat","favorites-b.dat"};
static int valid(const struct favorite_game *e){
    if(!memchr(e->core,0,sizeof e->core) || !memchr(e->file,0,sizeof e->file) ||
       !e->core[0] || !e->file[0] || strpbrk(e->file,"/\\:") ||
       strspn(e->core,"ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-")!=strlen(e->core))return 0;
    for(const unsigned char *p=(const unsigned char *)e->file;*p;p++)
        if(*p<32 || *p>=127)return 0;
    return 1;
}
static int io(int fd,void *data,size_t left,int writing){
    uint8_t *p=data;
    while(left){
        ssize_t n=writing?write(fd,p,left):read(fd,p,left);
        if(n<0 && errno==EINTR)continue;
        if(n<=0)return -1;
        p+=n;left-=n;
    }
    return 0;
}
static size_t length(const struct snapshot *s){
    return 3*sizeof(uint32_t)+s->count*sizeof s->item[0];
}
static void digest(const struct snapshot *s,uint8_t out[32]){
    fw_sha256 ctx;fw_sha256_init(&ctx);
    fw_sha256_update(&ctx,(const uint8_t *)s,length(s));fw_sha256_finish(&ctx,out);
}
static int restore(int side){
    int fd=openat(directory,files[side],O_RDONLY|O_NOFOLLOW|O_NONBLOCK|O_CLOEXEC);
    if(fd<0)return errno==ENOENT?0:-1;
    struct stat st;
    uint8_t got[32],want[32];
    int ok=!fstat(fd,&st) && S_ISREG(st.st_mode) && st.st_size>=44 &&
        !io(fd,&work,12,0) && work.magic==0x31465a46 && work.count<=FAV_MAX &&
        (uint64_t)st.st_size==length(&work)+32 &&
        !io(fd,work.item,length(&work)-12,0) && !io(fd,got,sizeof got,0);
    close(fd);
    if(!ok)return -1;
    digest(&work,want);
    if(memcmp(got,want,32))return -1;
    for(unsigned i=0;i<work.count;i++){
        if(!valid(work.item+i))return -1;
        for(unsigned j=0;j<i;j++)
            if(!strcmp(work.item[i].core,work.item[j].core) &&
               !strcasecmp(work.item[i].file,work.item[j].file))return -1;
    }
    if(active_copy<0 || (int32_t)(work.sequence-saved.sequence)>0){
        saved=work;active_copy=side;
    }
    return 1;
}
void favorites_open(const char *path,uint32_t levels){
    if(directory>=0)close(directory);
    saved=(struct snapshot){.magic=0x31465a46};
    active_copy=-1;position=0;visible=returning=broken=0;previous=levels;
    directory=open(path,O_DIRECTORY|O_NOFOLLOW|O_RDONLY|O_CLOEXEC);
    if(directory>=0){
        int a=restore(0),b=restore(1);
        broken=active_copy<0 && (a<0 || b<0);
    }
    printf("FAVORITES_OPEN count=%u side=%d damaged=%d\n",saved.count,active_copy,broken);
}
static int commit(void){
    int side=active_copy==0?1:0;
    if(directory<0 || broken)return -1;
    struct stat st;
    if(!fstatat(directory,files[side],&st,AT_SYMLINK_NOFOLLOW) && !S_ISREG(st.st_mode))return -1;
    work.sequence=saved.sequence+1;
    uint8_t tag[32];digest(&work,tag);
    /* Only the inactive snapshot is replaced. Keep the last good one. */
    int fd=openat(directory,files[side],O_WRONLY|O_CREAT|O_TRUNC|O_NOFOLLOW|O_NONBLOCK|O_CLOEXEC,0644);
    if(fd<0)return -1;
    int bad=io(fd,&work,length(&work),1) || io(fd,tag,sizeof tag,1) || fsync(fd);
    if(close(fd) || bad || fsync(directory))return -1;
    saved=work;active_copy=side;
    printf("FAVORITES_SAVE count=%u side=%d\n",saved.count,side);
    return 0;
}
int favorites_visible(void){return visible;}
unsigned favorites_selected(void){return position;}
unsigned favorites_size(void){return saved.count;}
const struct favorite_game *favorites_get(unsigned i){
    return i<saved.count?saved.item+i:NULL;
}
static int find(unsigned slot,const char *file){
    struct rom_target t;
    if(!slot || !file || rom_target_at(slot,&t))return -1;
    for(unsigned i=0;i<saved.count;i++)
        if(!strcmp(t.id,saved.item[i].core) && !strcasecmp(file,saved.item[i].file))return (int)i;
    return -1;
}
int favorites_marked(unsigned slot,const char *file){return find(slot,file)>=0;}
static unsigned slot_for(unsigned i){
    if(i>=saved.count)return 0;
    for(unsigned s=1;s<=package_count();s++){
        struct rom_target t;
        if(!rom_target_at(s,&t) && !strcmp(t.id,saved.item[i].core))return s;
    }
    return 0;
}
unsigned favorites_priority(void){return visible?slot_for(position):0;}
unsigned favorites_resolve(unsigned i,unsigned *index){
    unsigned s=slot_for(i);uint64_t count;
    if(!s || menu_async_count(s,&count))return 0;
    for(unsigned j=0;j<count;j++){
        const char *file=shelf_index_name(s,j);
        if(file && !strcasecmp(saved.item[i].file,file)){*index=j;return s;}
    }
    return 0;
}
static void change(unsigned slot,const char *file,int index){
    work=saved;
    if(index>=0){
        unsigned i=(unsigned)index;
        if(i>=work.count)return;
        --work.count;
        memmove(work.item+i,work.item+i+1,(work.count-i)*sizeof work.item[0]);
    }else{
        struct rom_target t;
        if(work.count>=FAV_MAX){menu_set_status("FAVORITES FULL");return;}
        if(!file || strlen(file)>64 || rom_target_at(slot,&t) || strlen(t.id)>24)return;
        memmove(work.item+1,work.item,work.count*sizeof work.item[0]);
        memset(work.item,0,sizeof work.item[0]);
        strcpy(work.item->core,t.id);strcpy(work.item->file,file);
        if(!valid(work.item)){menu_set_status("FAVORITE SAVE FAILED");return;}
        work.count++;
    }
    if(commit()){menu_set_status("FAVORITE SAVE FAILED");return;}
    if(index<0)position=0;
    if(position>=saved.count)position=saved.count?saved.count-1:0;
    menu_set_status(index<0?"FAVORITE ADDED":"FAVORITE REMOVED");
    if(visible)shelf_cancel();
}
static void show(struct console_input *u,int on,uint32_t levels){
    visible=on;previous=levels;
    shelf_cancel();
    core_picker_sync(&u->picker,joystick_levels_to_menu(levels));
    menu_set_status(on && broken?"FAVORITE SAVE FAILED":NULL);
}
int favorites_return(struct console_input *u,uint32_t levels){
    if(!returning || u->frontend->state!=CONSOLE_GAME_LIST)return 0;
    returning=0;
    if(console_frontend_back(u->frontend))return 0;
    show(u,1,levels);return 1;
}
static int launch(struct console_input *u,uint32_t levels){
    unsigned idx=0,s=favorites_resolve(position,&idx);
    struct console_frontend *f=u->frontend;
    if(!s){
        unsigned slot=slot_for(position);
        menu_set_status(slot && !menu_async_state(slot)?"SCANNING GAMES":"FAVORITE UNAVAILABLE");
        return 1;
    }
    menu_set_status(NULL);
    int rc=console_frontend_select(f,s);
    if(rc)return rc;
    const char *file=idx<menu_count()?menu_index_name(idx):NULL;
    if(!file || strcasecmp(file,saved.item[position].file) || package_active()!=s ||
       menu_restore_selection(idx) || menu_refresh_page()){
        console_frontend_back(f);
        menu_set_status("FAVORITE UNAVAILABLE");return 1;
    }
    u->picker.selected=s-1;
    menu_sync_input(joystick_levels_to_menu(levels));
    menu_memory_step(u,CONSOLE_GAME_LIST,0);
    menu_memory_flush();
    show(u,0,levels);
    printf("FAVORITE_LAUNCH id=%s file=%s\n",saved.item[position].core,file);
    rc=console_frontend_load(f);
    if(!rc)returning=1;
    else if(f->state==CONSOLE_GAME_LIST){
        console_frontend_back(f);
        show(u,1,levels);
        menu_set_status("FAVORITE UNAVAILABLE");
    }
    return rc;
}
int favorites_input(struct console_input *u,uint32_t levels,int repeating,int *rc){
    uint32_t edge=levels&~previous;
    previous=levels;
    struct console_frontend *f=u->frontend;
    *rc=0;
    /* Clear the previous game's action message before moving the cursor.
     * Preserve the loader's own status and errors. */
    if((edge&255u) && !strncmp(menu_status(),"FAVORITE",8))menu_set_status(NULL);
    if(f->state==CONSOLE_GAME_LIST && levels==512 && (edge&512)){
        unsigned slot=package_active();
        if(!slot)slot=f->active;
        if(menu_count()){
            const char *file=menu_index_name(menu_selected());
            change(slot,file,find(slot,file));
        }
        return 1;
    }
    if(f->state!=CONSOLE_CORE_MENU)return 0;
    if(levels==512 && (edge&512)){
        if(!visible)show(u,1,levels);
        else if(saved.count)change(0,NULL,(int)position);
        return 1;
    }
    if(!visible)return 0;
    if(edge&2){show(u,0,levels);return 1;}
    if(!saved.count)return 1;
    if(!strcmp(menu_status(),"SCANNING GAMES")){
        unsigned s=slot_for(position);
        if(!s || menu_async_state(s)!=0)menu_set_status(NULL);
    }
    if(levels==1 && (edge&1)){*rc=launch(u,levels);return 1;}
    uint32_t nav=(repeating?levels:edge)&0xfc;
    if(nav){
        unsigned pages=(saved.count+FAV_PAGE-1)/FAV_PAGE;
        if(nav==64)position=position?position-1:saved.count-1;
        else if(nav==128)position=(position+1)%saved.count;
        else if(nav==16 || nav==32 || nav==4 || nav==8){
            unsigned page=(position/FAV_PAGE+(nav==16 || nav==4?pages-1:1))%pages;
            position=page*FAV_PAGE+position%FAV_PAGE;
            if(position>=saved.count)position=saved.count-1;
        }
        menu_set_status(NULL);
    }
    return 1;
}
