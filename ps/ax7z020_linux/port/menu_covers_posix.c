#include "../../common/core_count.h"
#define _POSIX_C_SOURCE 200809L
#include "menu_covers.h"
#include "menu.h"
#ifdef AX7020_TV_MENU
#include "tv_menu.h"
#endif
#include "menu_sd.h"
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../../common/sega_media.h"
#include <unistd.h>
static uint32_t le32(const unsigned char *p) { return (uint32_t)p[0]|((uint32_t)p[1]<<8)|((uint32_t)p[2]<<16)|((uint32_t)p[3]<<24); }
static int read_exact(int fd,void *buf,size_t n) {
    size_t pos=0; while(pos<n) { ssize_t got=read(fd,(unsigned char *)buf+pos,n-pos);if(got<0 && errno==EINTR)continue;if(got<=0)return -1;pos+=(size_t)got; } return 0;
}
#ifdef AX7020_TV_MENU
#include "tv_covers.inc"
#ifdef TV11_SHELF
#include "shelf_covers.inc"
#endif
#else
#define COVER_CACHE_PAGES 3u
#define COVER_BYTES 96000u
typedef struct { uint32_t start; uint64_t age; unsigned char state[MENU_PAGE_SIZE]; unsigned char data[MENU_PAGE_SIZE][COVER_BYTES]; } cover_page;
static cover_page pages[COVER_CACHE_PAGES];
static uint64_t age_counter;
void menu_covers_reset(void) { unsigned i; for (i=0;i<COVER_CACHE_PAGES;i++) { pages[i].start=UINT32_MAX;pages[i].age=0; } age_counter=0; }
static cover_page *page_get(uint32_t start,uint32_t current) {
    unsigned i,victim=0; uint64_t oldest=UINT64_MAX;
    for(i=0;i<COVER_CACHE_PAGES;i++) if(pages[i].start==start) { pages[i].age=++age_counter;return &pages[i]; }
    for(i=0;i<COVER_CACHE_PAGES;i++) { if(pages[i].start==UINT32_MAX) {victim=i;break;} if(pages[i].start!=current && pages[i].age<oldest) {oldest=pages[i].age;victim=i;} }
    pages[victim].start=start;pages[victim].age=++age_counter;memset(pages[victim].state,0,sizeof pages[victim].state);return &pages[victim];
}
static int page_step(cover_page *page,int visible) {
    static const char *const dirs[]={"icons","covers/GB","covers/GBA",
                                     "covers/SNES","covers/SMS","covers/NeoGeo","covers/GBC"};
    unsigned i,core=menu_core(); const char *root=getenv("AX7020_GAME_ROOT");
    if (!root || !*root) root="/mnt/sd";
    if (core<1 || core>AX7020_CORE_COUNT) return -1;
    for(i=0;i<MENU_PAGE_SIZE && page->start+i<menu_count();i++) if(!page->state[i]) {
        unsigned char h[54];char path[PATH_MAX];const char *name=menu_index_name(page->start+i);size_t n,suffix=(core==2 || (core==5 && sega_media_mode(name)>SEGA_SMS))?3u:4u;int fd;
        page->state[i]=2;
        if(!name)continue;
        n=strlen(name);
        /* SNES labels can be shortened. Use the original index basename
         * for its cover, just as the ROM loader does. */
        if(n<=suffix || (core==4 ? n>64u : (n>MENU_NAME_MAX || n-suffix>28u)))continue;
        if(snprintf(path,sizeof path,"%s/%s/%.*s.bmp",root,dirs[core-1],(int)(n-suffix),name)>=(int)sizeof path) return 0;
        fd=open(path,O_RDONLY|O_CLOEXEC|O_NOFOLLOW);if(fd<0)return 0;
        if(!read_exact(fd,h,sizeof h) && h[0]=='B' && h[1]=='M' && le32(h+10)==54u && le32(h+14)==40u && le32(h+18)==200u && le32(h+22)==160u && h[26]==1u && !h[27] && h[28]==24u && !h[29] && !le32(h+30) && !read_exact(fd,page->data[i],COVER_BYTES)) page->state[i]=1;
        (void)close(fd);return page->state[i]==1 && visible ? 1 : 0;
    }
    return -1;
}
int menu_cover_pump(void) {
    uint32_t current=(menu_selected()/MENU_PAGE_SIZE)*MENU_PAGE_SIZE;int rc;
    if(!menu_count())return 0;
    rc=page_step(page_get(current,current),1);if(rc>=0)return rc;
    if(current+MENU_PAGE_SIZE<menu_count()) {rc=page_step(page_get(current+MENU_PAGE_SIZE,current),0);if(rc>=0)return 0;}
    if(current>=MENU_PAGE_SIZE) {rc=page_step(page_get(current-MENU_PAGE_SIZE,current),0);if(rc>=0)return 0;}
    return 0;
}
void menu_draw_covers(uint32_t *fb,uint32_t w,uint32_t h,uint32_t stride) {
    uint32_t start,i,y,x;cover_page *page;
    if(!fb || w!=1920u || h!=1080u || stride<w || !menu_count())return;
    start=(menu_selected()/MENU_PAGE_SIZE)*MENU_PAGE_SIZE;page=page_get(start,start);
    for(i=0;i<MENU_PAGE_SIZE && start+i<menu_count();i++)if(page->state[i]==1)
      for(y=0;y<160u;y++)for(x=0;x<200u;x++) {
        const unsigned char *p=&page->data[i][(159u-y)*600u+x*3u];
        fb[(150u+(i/6u)*260u+12u+y)*stride+48u+(i%6u)*304u+40u+x]=((uint32_t)p[2]<<16)|((uint32_t)p[1]<<8)|p[0];
      }
}
#endif
