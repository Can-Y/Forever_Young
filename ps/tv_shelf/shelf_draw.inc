/* TV11 home candidate. Only blit visible pixels: neighbors can scroll
 * past the edges. Content is always keyed to the current slot, not PL. */
#include "shelf.h"
#include "rom_catalog.h"
#include "menu_async.h"
static int home_offset;
void shelf_scroll(int offset){home_offset=offset;}
static const char *system_title(unsigned slot){
    const struct core_package *p=package_get(slot);
    if(p)return tv_package_name(p);
    return TR(slot==1?"Nintendo NES":tv_full[slot-1],tv_cn[slot-1]);
}
/* Cache the native-size system tile. Only the compositor samples it while
 * scrolling. Do not re-rasterize every logo at every animation frame. */
enum { HOME_CACHE=10 };
struct system_tile {
    unsigned slot,lang,enabled,known;
    uint64_t count,used;
    uint32_t rgb[SYSTEM_ART_WIDTH*SYSTEM_ART_HEIGHT];
};
static struct system_tile tiles[HOME_CACHE];
static uint64_t tile_clock;
void shelf_cards_reset(void){
    for(unsigned k=0;k<HOME_CACHE;k++)tiles[k].used=0;
}
static const uint32_t *system_pixels(unsigned i){
    unsigned enabled=(core_ready_mask>>(package_backend(i+1)-1))&1u;
    unsigned known=(core_rom_known>>i)&1u;
    struct system_tile *out=&tiles[0];
    for(unsigned k=0;k<HOME_CACHE;k++){
        struct system_tile *entry=&tiles[k];
        if(entry->used && entry->slot==i+1){
            out=entry;
            if(entry->lang==(unsigned)chinese && entry->enabled==enabled &&
               entry->known==known && entry->count==core_rom_counts[i]){
                entry->used=++tile_clock;return entry->rgb;
            }
            break;
        }
        if(entry->used<out->used)out=entry;
    }
    out->used=++tile_clock;out->slot=i+1;out->lang=chinese;
    out->enabled=enabled;out->known=known;out->count=core_rom_counts[i];
    memset(out->rgb,0,sizeof out->rgb);
    tv_system_card((tv_surface){out->rgb,SYSTEM_ART_WIDTH},i,0,0,
                   SYSTEM_ART_WIDTH,SYSTEM_ART_HEIGHT,0);
    return out->rgb;
}
static void home_tile(tv_surface t,unsigned i,int pos){
    enum {W=SYSTEM_ART_WIDTH,H=SYSTEM_ART_HEIGHT};
    int abspos=pos<0?-pos:pos;
    int focus=abspos>256?0:256-abspos;
    int w=292+(W-292)*focus/256,h=w*H/W;
    int cx=960+pos*313/256+(pos<0?-1:1)*(256-focus)*62/256;
    int x=cx-w/2,y=302-h/2;
    if(x>=1920 || x+w<=0)return;
    const uint32_t *card=system_pixels(i);
    if(focus){
        tv_box(t,x-10,y-10,w+20,h+20,20,tv_blend(INK,MINT,focus));
        tv_box(t,x-5,y-5,w+10,h+10,15,INK);
    }
    int left=x<0?-x:0,right=x+w>1920?1920-x:w;
    unsigned shade=abspos>512?136:abspos*136/512;
    unsigned samples[W],dark[W];
    for(int k=left;k<right;k++){
        samples[k]=k*W/w;
        int edge=x+k<960?x+k:1919-(x+k);
        dark[k]=edge<125?shade+(256-shade)*(125-edge)/125:shade;
    }
    for(int row=0;row<h;row++){
        const uint32_t *src=card+(row*H/h)*W;
        uint32_t *dst=t.fb+(y+row)*t.pitch;
        for(int k=left;k<right;k++){
            unsigned c=src[samples[k]];
            if(c)dst[x+k]=dark[k]?tv_blend(c,INK,dark[k]):c;
        }
    }
}
static void shelf_title(char *out,size_t cap,unsigned slot,const char *file){
#ifdef TV14_TITLES
    const char *mapped=title_for(slot,file,chinese);
    if(mapped){snprintf(out,cap,"%s",mapped);return;}
#endif
    const char *src=file;
    if(slot<=AX7020_CORE_COUNT)for(unsigned i=0;i<sizeof titles/sizeof titles[0];i++)
        if(titles[i].core==slot && !strcasecmp(file,titles[i].file)){
            src=chinese?titles[i].zh:titles[i].en;
            break;
        }
    snprintf(out,cap,"%s",src);
    if(src==file){
        const struct core_package *pkg=package_get(slot);
        if(pkg && pkg->mega_drive){
            static const struct {const char *file,*name;} names[]={
                {"Sonic.md","Sonic"},{"Sonic2.md","Sonic 2"},{"GoldenAxe.md","Golden Axe"},
                {"AladdinPAL.md","Aladdin (PAL)"},{"ContraHC.md","Contra Hard Corps"},
                {"GunstarJP.md","Gunstar (JP)"}
            };
            for(unsigned j=0;j<sizeof names/sizeof names[0];j++)if(!strcasecmp(file,names[j].file)){
                snprintf(out,cap,"%s",names[j].name);return;
            }
        }
        char *dot=strrchr(out,'.');
        if(dot)*dot=0;
        char *tail=strrchr(out,'_');
        if(tail && strlen(tail)==5 && strspn(tail+1,"0123456789ABCDEFabcdef")==4)*tail=0;
    }
}
static void centered_text(tv_surface t,unsigned cx,unsigned y,unsigned size,
                          unsigned color,const char *s,unsigned limit){
    char b[192];snprintf(b,sizeof b,"%s",s);
    if(tv_measure(size,b)>limit){
        size_t n=strlen(b);
        while(n && (tv_measure(size,b)+tv_measure(size,"...")>limit || n+4>sizeof b)){
            do {n--;} while(n && ((unsigned char)b[n]&192)==128);
            b[n]=0;
        }
        memcpy(b+n,"...",4);
    }
    unsigned width=tv_measure(size,b);
    tv_label(t,cx-width/2,y,size,color,b,limit);
}
#ifdef TV_FAVORITES
#include "favorites_draw.inc"
#endif
static void tv_picker(tv_surface t,unsigned selected){
#ifdef TV_FAVORITES
    if(favorites_visible()){favorites_draw(t);return;}
#endif
    unsigned systems=package_count();
    if(selected>=systems)selected=0;
    unsigned slot=selected+1,core=package_backend(slot);
    uint64_t count=0,total=0;
    char buf[160];
    tv_box(t,0,0,1920,1080,0,INK);
    tv_mark(t,85,57);
    tv_label(t,167,52,32,PAPER,"FPGAer Zone",300);
    tv_box(t,442,53,2,42,0,0x3a4050);
    tv_label(t,479,52,32,SOFT,TR("Systems","选择主机"),350);
    extern unsigned pad26_labels(void);
    unsigned states=pad26_labels();
    const char *labels[]={"--","GameSir","G3 D","G3 X","G3 NS","USB","USB","OFF"};
    for(unsigned j=0;j<2;j++){
        unsigned slot26=(states>>(16*j))&7;
        snprintf(buf,sizeof buf,"P%u   %s",1+j,labels[slot26]);
        tv_box(t,775+252*j,45,230,56,16,0x172336);
        tv_label(t,794+252*j,59,22,slot26 && slot26!=7 ? (j?0x75c7ff:0x66ffcf) : SOFT,buf,202);
    }
    for(unsigned i=0;i<systems;i++)if(core_rom_known&(1u<<i))total+=core_rom_counts[i];
    if((core_rom_known&((1u<<systems)-1u))==((1u<<systems)-1u))
        snprintf(buf,sizeof buf,TR("%u systems    /    %llu games","%u 台主机    /    %llu 款游戏"),systems,(unsigned long long)total);
    else strcpy(buf,TR("Scanning...","正在扫描游戏"));
    tv_right(t,1836,59,22,SOFT,buf);
    for(int k=-4;k<=4;k++){
        int i=(int)selected+k;
        if(systems<7 && (i<0 || i>=(int)systems))continue;
        home_tile(t,(i+(int)systems)%(int)systems,k*256+home_offset);
    }
    int x=960-((int)systems*18+16)/2;
    for(unsigned i=0;i<systems;i++){
        unsigned w=i==selected?26:8;
        tv_box(t,x,489,w,8,4,i==selected?MINT:0x424b61);
        x+=w+10;
    }
    const char *title=system_title(slot);
    tv_label(t,86,526,32,PAPER,title,1160);
    unsigned tw=tv_measure(32,title);
    int state=menu_async_state(slot);
    int ready=state==1 && menu_async_count(slot,&count)==0;
    if(ready)snprintf(buf,sizeof buf,TR("%llu games","%llu 款游戏"),(unsigned long long)count);
    else strcpy(buf,state<0?TR("Scan failed","游戏扫描失败"):TR("Scanning...","扫描中"));
    tv_label(t,86+(tw<1160?tw:1160)+26,534,22,MINT,buf,290);
    unsigned first=shelf_first(slot);
    if(ready && count){
        snprintf(buf,sizeof buf,"%u - %u   /   %u",first+1,
            first+SHELF_ITEMS<count?first+SHELF_ITEMS:(unsigned)count,(unsigned)count);
        tv_right(t,1836,534,22,SOFT,buf);
        for(unsigned k=0;k<SHELF_ITEMS && k+first<count;k++){
            const char *file=shelf_index_name(slot,first+k);
            if(!file)continue;
            int left=86+252*k,top=585;
            tv_box(t,left,top,232,266,12,0x191f2e);
            if(shelf_has_art(slot,k)){
                shelf_draw(t.fb,t.pitch,slot,k,left+6,top+6);
            }else{
                const struct core_package *pkg=package_get(slot);
                centered_text(t,left+116,top+106,32,0x75839b,pkg?pkg->id:tv_names[core-1],215);
            }
            shelf_title(buf,sizeof buf,slot,file);
#ifdef AX7020_SEGA_SHARED
            if(slot==5){
                int mode=sega_media_mode(file);
                const char *prefix=mode==SEGA_GG?"GG  /  ":mode==SEGA_SG1000?"SG  /  ":"SMS  /  ";
                size_t len=strlen(prefix),n=strlen(buf);
                if(n+len<sizeof buf){
                    memmove(buf+len,buf,n+1);
                    memcpy(buf,prefix,len);
                }
            }
#endif
#ifdef TV14_TITLES
            if(chinese && tv_measure(22,buf)>239 && title_for(slot,file,1)){
                char *split=strchr(buf,' ');
                if(split && split!=buf && tv_measure(22,split+1)<=239){
                    *split=0;
                    centered_text(t,left+116,857,22,PAPER,buf,239);
                    centered_text(t,left+116,886,22,PAPER,split+1,239);
                    continue;
                }
            }
#endif
            centered_text(t,left+116,866,22,PAPER,buf,239);
        }
    }else{
        tv_box(t,86,598,1748,264,18,0x111725);
        const char *empty=!(core_ready_mask&(1u<<(core-1)))?TR("Unavailable","不可用"):
            ready?TR("No games yet","暂无游戏"):state<0?TR("Game scan failed","游戏扫描失败"):TR("Scanning games","正在扫描游戏");
        centered_text(t,960,676,43,PAPER,empty,1500);
        if(ready)centered_text(t,960,751,22,SOFT,TR("Press B for network transfer","B   /   进入网口传输"),1500);
    }
    tv_box(t,84,934,1752,2,0,0x272c37);
    tv_button(t,84,978,"< >",TR("Systems","选择主机"),0xc1cee6);
    tv_button(t,346,978,TR("Up / Down","上 / 下"),TR("More games","更多游戏"),count>SHELF_ITEMS?MINT:SOFT);
    tv_button(t,765,978,"X / Y",TR("中文","English"),0xc1cee6);
    tv_button(t,1025,978,"B",TR("Network","网口传输"),0x9be1ff);
#ifdef TV_FAVORITES
    snprintf(buf,sizeof buf,TR("Favorites  %u","我的收藏  %u"),favorites_size());
    tv_button(t,1295,978,"LB",buf,0xffcf61);
#endif
    tv_button(t,chinese?1628:1588,978,"A",TR("Open library","进入游戏库"),MINT);
    if(*tv_status())tv_right(t,1836,99,22,0xffb551,tv_status());
}
