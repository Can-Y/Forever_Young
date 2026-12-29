/* This runs beside the existing library cache. The display never waits
 * on FAT and the worker never dereferences the live catalog or index. */
#include "shelf.h"
#ifdef TV_FAVORITES
#include "favorites.h"
#endif
#include "menu_async.h"
#include <pthread.h>
struct shelf_job {
    unsigned generation,slot,first,n,package;
    char root[PATH_MAX],art[SHELF_ITEMS][40],name[SHELF_ITEMS][65];
};
struct shelf_page {struct jacket jacket[SHELF_ITEMS];};
static struct {
    pthread_mutex_t lock;
    pthread_cond_t wake;
    struct shelf_job job;
    struct shelf_page displayed,completed;
    unsigned generation,complete,queued,started;
    unsigned slot,first,page[MENU_SLOT_MAX+1];
    uint64_t deadline;
    int submitted;
} shelf={.lock=PTHREAD_MUTEX_INITIALIZER,.wake=PTHREAD_COND_INITIALIZER};
static void free_page(struct shelf_page *page){
    for(unsigned i=0;i<SHELF_ITEMS;i++)discard(&page->jacket[i]);
}
static void shelf_load_one(struct jacket *j,const struct shelf_job *job,unsigned k){
    const char *name=job->name[k],*ext=strrchr(name,'.');
    if(!ext || ext==name || strpbrk(name,"/\\:"))return;
    for(int legacy=0;legacy<=1;legacy++){
        char path[PATH_MAX];
        int n=snprintf(path,sizeof path,"%s/%s%s/%.*s.bmp",job->root,
                       legacy?"":"fpgaer-linux/art6/",job->art[k],(int)(ext-name),name);
        if(n<0 || n>=(int)sizeof path || load_bmp(j,path,legacy&&!(job->package&(1u<<k))))continue;
        unsigned w=SHELF_W,h=w*j->height/j->width;
        if(h>SHELF_H){h=SHELF_H;w=h*j->width/j->height;}
        if(scale_jacket(j,w,h))discard(j);
        free(j->pixels);j->pixels=NULL;
        break;
    }
}
static void *shelf_worker(void *arg){
    (void)arg;
    for(;;){
        pthread_mutex_lock(&shelf.lock);
        while(!shelf.queued)pthread_cond_wait(&shelf.wake,&shelf.lock);
        struct shelf_job job=shelf.job;
        shelf.queued=0;
        pthread_mutex_unlock(&shelf.lock);
        struct shelf_page result={0};
        for(unsigned k=0;k<job.n;k++){
            pthread_mutex_lock(&shelf.lock);
            int stale=job.generation!=shelf.generation;
            pthread_mutex_unlock(&shelf.lock);
            if(stale)break;
            shelf_load_one(&result.jacket[k],&job,k);
        }
        pthread_mutex_lock(&shelf.lock);
        if(job.generation==shelf.generation){
            free_page(&shelf.completed);
            shelf.completed=result;
            shelf.complete=job.generation;
            memset(&result,0,sizeof result);
        }
        pthread_mutex_unlock(&shelf.lock);
        free_page(&result);
    }
    return NULL;
}
void shelf_cancel(void){
    if(!shelf.slot)return;
    pthread_mutex_lock(&shelf.lock);
    if(!++shelf.generation)++shelf.generation;
    shelf.queued=shelf.complete=shelf.submitted=0;
    shelf.slot=0;
    free_page(&shelf.completed);
    pthread_mutex_unlock(&shelf.lock);
    free_page(&shelf.displayed);
}
void shelf_invalidate(void){
    shelf_cancel();
    shelf_cards_reset();
    memset(shelf.page,0,sizeof shelf.page);
}
void shelf_advance(unsigned slot,int delta){
    uint64_t count=0;
    if(!slot || slot>MENU_SLOT_MAX || menu_async_count(slot,&count) || count<=SHELF_ITEMS)return;
    unsigned pages=(unsigned)((count+SHELF_ITEMS-1)/SHELF_ITEMS);
    shelf.page[slot]=(shelf.page[slot]+(delta<0?pages-1:1))%pages;
}
unsigned shelf_first(unsigned slot){
    return slot && slot<=MENU_SLOT_MAX?shelf.page[slot]*SHELF_ITEMS:0;
}
static int shelf_update_page(unsigned slot,uint64_t now){
#ifdef TV_FAVORITES
    static unsigned previous_mask;
    int fav=slot==FAV_VIEW;
    unsigned first,mask=0;
    uint64_t count=0;
    int ready;
    if(fav){
        first=favorites_selected()/FAV_PAGE*FAV_PAGE;
        count=favorites_size();ready=1;
        for(unsigned i=1;i<=package_count();i++)if(menu_async_state(i))mask|=1u<<i;
        if(mask!=previous_mask){shelf_cancel();previous_mask=mask;}
    }else{
        if(!slot || slot>MENU_SLOT_MAX){shelf_cancel();return 0;}
        ready=menu_async_count(slot,&count)==0;
        if(ready && shelf_first(slot)>=count)shelf.page[slot]=0;
        first=shelf_first(slot);
    }
#else
    uint64_t count=0;
    if(!slot || slot>MENU_SLOT_MAX){shelf_cancel();return 0;}
    int ready=menu_async_count(slot,&count)==0;
    if(ready && shelf_first(slot)>=count)shelf.page[slot]=0;
    unsigned first=shelf_first(slot);
#endif
    if(slot!=shelf.slot || first!=shelf.first){
        shelf_cancel();
        if(!shelf.generation)shelf.generation=1;
        shelf.slot=slot;shelf.first=first;shelf.deadline=now+105;
        return 1;
    }
    if(!ready || !count || now<shelf.deadline)return 0;
    if(!shelf.submitted){
        struct rom_target target={0};
#ifdef TV_FAVORITES
        if(!fav)
#endif
        if(rom_target_at(slot,&target))return 0;
        struct shelf_job job={.generation=shelf.generation,.first=first,.slot=slot,.package=target.package?~0u:0u};
        const char *root=getenv("AX7020_GAME_ROOT");
        if(!root || !*root)root="/mnt/sd";
        if(strlen(root)>=sizeof job.root)return 0;
        strcpy(job.root,root);
        while(job.n<SHELF_ITEMS && first+job.n<count){
            unsigned ord=first+job.n,which=slot;
            struct rom_target item=target;
#ifdef TV_FAVORITES
            if(fav){
                if(job.n>=FAV_PAGE)break;
                which=favorites_resolve(ord,&ord);
                if(!which || rom_target_at(which,&item)){job.n++;continue;}
                if(item.package)job.package|=1u<<job.n;
            }
#endif
            const char *s=shelf_index_name(which,ord);
            if(!s || strlen(s)>64)return 0;
#ifdef AX7020_SEGA_SHARED
            if(which==5)sega_paths(&item,menu_sega_folder(ord));
#endif
            strcpy(job.art[job.n],item.art);
            strcpy(job.name[job.n++],s);
        }
        shelf.submitted=1;
        if(!shelf.started){
            pthread_t id;
            if(pthread_create(&id,NULL,shelf_worker,NULL))return 0;
            pthread_detach(id);shelf.started=1;
        }
        pthread_mutex_lock(&shelf.lock);
        shelf.job=job;shelf.queued=1;
        pthread_cond_signal(&shelf.wake);
        pthread_mutex_unlock(&shelf.lock);
    }
    int redraw=0;
    pthread_mutex_lock(&shelf.lock);
    if(shelf.complete==shelf.generation){
        shelf.displayed=shelf.completed;
        memset(&shelf.completed,0,sizeof shelf.completed);
        shelf.complete=0;redraw=1;
    }
    pthread_mutex_unlock(&shelf.lock);
    return redraw;
}
int shelf_update(unsigned slot,uint64_t now){return shelf_update_page(slot,now);}
#ifdef TV_FAVORITES
int favorites_art(uint64_t now){return shelf_update_page(FAV_VIEW,now);}
#endif
int shelf_has_art(unsigned slot,unsigned ordinal){
#ifdef TV_FAVORITES
    if(slot==FAV_VIEW)return shelf.slot==slot && ordinal<FAV_PAGE &&
        shelf.first==favorites_selected()/FAV_PAGE*FAV_PAGE && shelf.displayed.jacket[ordinal].scaled;
#endif
    return slot==shelf.slot && shelf.first==shelf_first(slot) && ordinal<SHELF_ITEMS &&
           shelf.displayed.jacket[ordinal].scaled!=NULL;
}
void shelf_draw(uint32_t *fb,unsigned pitch,unsigned slot,unsigned ordinal,int x,int y){
    if(!shelf_has_art(slot,ordinal))return;
    const struct jacket *j=&shelf.displayed.jacket[ordinal];
    unsigned w=j->scaled_w,h=j->scaled_h;
    x+=(SHELF_W-w)/2;y+=(SHELF_H-h)/2;
    if(x<0 || y<0 || x+(int)w>1920 || y+(int)h>1080 || pitch<1920)return;
    for(unsigned k=0;k<h;k++)memcpy(fb+(y+k)*pitch+x,j->scaled+k*w,w*4);
}
