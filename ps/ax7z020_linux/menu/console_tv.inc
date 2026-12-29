/* 1080p XRGB8888. Only the display layer handles UTF-8. */
#include "console_art.inc"
#include "tv_assets.inc"
#ifdef TV_FAVORITES
#include "favorites.h"
#include "fav_glyphs.h"
#endif
#include "tv_menu.h"
#ifdef TV14_TITLES
#include "titles.h"
#endif
#include "menu_sd.h"
#include <string.h>
#include <strings.h>
#include <stdio.h>
typedef struct { uint32_t *fb; unsigned pitch; } tv_surface;
#define INK 0x080a10u
#define PAPER 0xf8f9ffu
#define SOFT 0xa5adbeu
#define MINT 0x66ffcfu
static int chinese=1,scroll_offset;
int tv_chinese(void){return chinese;}
void tv_toggle_language(void){chinese=!chinese;}
void tv_scroll(int offset){scroll_offset=offset;}
#define TR(en,zh) (chinese?(zh):(en))
static const char *const tv_names[]={"NES","GB","GBA","SNES","SMS","NEO GEO","GBC"};
#ifdef AX7020_SEGA_SLOTS
#include "sega_icons.inc"
#endif
#ifdef AX7020_SMS_GG_SG
#include "../../../common/sega_media.h"
#define SMS_TITLE_EN SEGA_SYSTEM_TITLE
#define SMS_TITLE_CN SMS_TITLE_EN
#else
#define SMS_TITLE_EN "Master System"
#define SMS_TITLE_CN "世嘉大师系统"
#endif
#ifdef AX7020_CORE_PACKAGES
static const char *tv_package_name(const struct core_package *p);
#endif
static const char *tv_package_title(const char *fallback){
#ifdef AX7020_CORE_PACKAGES
    const struct core_package *p=package_get(package_active());
    if(p)return tv_package_name(p);
#endif
    return fallback;
}
static const char *tv_system_name(unsigned core,unsigned index,const char *fallback){
    const char *title=tv_package_title(NULL);
    if(title)return title;
#ifdef AX7020_SMS_GG_SG
    if(core==5){
        switch(sega_media_mode(menu_index_name(index))){
        case SEGA_GG:return "Game Gear";
        case SEGA_SG1000:return "SG-1000";
        case SEGA_SMS:return SEGA_SYSTEM_TITLE;
        }
    }
#else
    (void)core;(void)index;
#endif
    return fallback;
}
static const char *const tv_full[]={"Nintendo Entertainment System","Game Boy","Game Boy Advance",
    "Super Nintendo",SMS_TITLE_EN,"Neo Geo AES","Game Boy Color"};
static const char *const tv_cn[]={"任天堂红白机","任天堂掌机 GB","任天堂掌机 GBA","超级任天堂",SMS_TITLE_CN,"街机主机 Neo Geo","任天堂掌机 GBC"};
static const unsigned tv_color[]={0xff6971,0x46e6ba,0xc4a4ff,0x85b6ff,0x4edafa,0xffb551,0xff91ce};
static unsigned tv_blend(unsigned bg,unsigned fg,unsigned a){
    unsigned rb=((fg&0xff00ff)*a+(bg&0xff00ff)*(256-a))>>8;
    unsigned g=((fg&0xff00)*a+(bg&0xff00)*(256-a))>>8;
    return (rb&0xff00ff)|(g&0xff00);
}
static void tv_box(tv_surface t,int x,int y,int w,int h,int r,unsigned color){
    if(w<=0 || h<=0)return;
    if(2*r>w)r=w/2;
    if(2*r>h)r=h/2;
    for(int j=0;j<h;j++){
        int dy=j<r?r-j-1:(j+r>=h?j+r-h:0),k=0;
        while(k<r && (r-k)*(r-k)+dy*dy>r*r)k++;
        int l=x+k, end=x+w-k;
        if(l<0)l=0;
        if(end>1920)end=1920;
        if(end>l && y+j>=0 && y+j<1080)
            rectangle(t.fb,1920,1080,t.pitch,l,y+j,end-l,1,color);
    }
}
static const uint8_t *tv_widths(unsigned size){
    return size==58?tv_w58:size==43?tv_w43:size==32?tv_w32:tv_w22;
}
static unsigned tv_next(const char **text){
    const unsigned char *p=(const unsigned char *)*text;
    unsigned c=*p++;
    if(c>=224 && c<240 && (p[0]&192)==128 && (p[1]&192)==128){
        c=((c&15)<<12)|((p[0]&63)<<6)|(p[1]&63);p+=2;
    }else if(c<32 || c>126)c='?';
    *text=(const char *)p;
    return c<32?'?':c;
}
static unsigned tv_glyph(unsigned c){
    unsigned lo=0,hi=sizeof tv_chars/sizeof tv_chars[0];
    while(lo<hi){
        unsigned mid=(lo+hi)/2;
        if(tv_chars[mid]<c)lo=mid+1;else hi=mid;
    }
    return lo;
}
#ifdef AX7020_CORE_PACKAGES
static const char *tv_package_name(const struct core_package *p){
    if(!chinese || !*p->name_cn)return p->name;
    const char *s=p->name_cn;
    while(*s){
        unsigned c=tv_next(&s);
        if(c=='?')return p->name;
        if(c<=126)continue;
        unsigned i=tv_glyph(c);
        if(i>=sizeof tv_chars/sizeof tv_chars[0] || tv_chars[i]!=c){
#ifdef TV14_TITLES
            if(title_glyph(c))continue;
#endif
            return p->name;
        }
    }
    return p->name_cn;
}
#endif
static unsigned tv_measure(unsigned size,const char *s){
    unsigned n=0;
    while(*s){
        unsigned c=tv_next(&s);
        n+=c>126?size+2:tv_widths(size)[c-32];
    }
    return n;
}
static void tv_label(tv_surface t,unsigned x,unsigned y,unsigned size,unsigned color,const char *s,unsigned limit){
    const uint8_t *base=size==58?tv_f58:size==43?tv_f43:size==32?tv_f32:tv_f22;
    const uint8_t *widths=tv_widths(size);
    unsigned right=x+limit;
    if(right>1920)right=1920;
    while(*s){
        unsigned c=tv_next(&s);
        if(c>126){
            unsigned lo=tv_glyph(c);
            const uint8_t *bits=lo<sizeof tv_chars/sizeof tv_chars[0] && tv_chars[lo]==c?tv_zh+lo*1800:NULL;
#ifdef TV14_TITLES
            if(!bits)bits=title_glyph(c);
#ifdef TV_FAVORITES
            if(!bits)bits=favorites_glyph(c);
#endif
#endif
            if(bits){
                unsigned w=size+2;
                if(x+w>right)break;
                for(unsigned j=0;j<w && j+y+3<1080;j++){
                    uint32_t *dst=t.fb+(j+y+3)*t.pitch+x;
                    for(unsigned i=0;i<w;i++){
                        unsigned q=((2*j+1)*30/w)*60+(2*i+1)*30/w;
                        unsigned b=bits[q/2];
                        unsigned a=(q&1?b&15:b>>4)*17;
                        if(a)dst[i]=tv_blend(dst[i],color,a+1);
                    }
                }
                x+=w;continue;
            }
            c='?';
        }
        c-=32;
        unsigned w=widths[c],off=0;
        if(x+w>right)break;
        for(unsigned i=0;i<c;i++)off+=widths[i];
        const uint8_t *glyph=base+off*(size+8);
        for(unsigned j=0;j<size+8 && j+y<1080;j++){
            uint32_t *dst=t.fb+(j+y)*t.pitch+x;
            for(unsigned i=0;i<w;i++){
                unsigned a=*glyph++;
                if(a)dst[i]=tv_blend(dst[i],color,a+1);
            }
        }
        x+=w;
    }
}
static const char *tv_game_title(unsigned index,int zh){
    const char *file=menu_index_name(index);
    const char *fallback=menu_display_name(index);
#ifdef TV14_TITLES
    unsigned slot=package_active();
    if(!slot || package_backend(slot)!=menu_core())slot=menu_core();
    const char *display=title_for(slot,file,zh);
    if(display)return display;
    if(package_get(slot))return fallback?fallback:"";
#endif
    if(file)for(unsigned i=0;i<sizeof titles/sizeof titles[0];i++){
        if(titles[i].core==menu_core() && !strcasecmp(file,titles[i].file)){
            return zh?titles[i].zh:titles[i].en;
        }
    }
    return fallback?fallback:"";
}
static const char *tv_game(unsigned index,int zh){
    const char *title=tv_game_title(index,zh);
#ifdef AX7020_SEGA_SHARED
    if(package_active()==5){
        static char caption[256];
        int mode=sega_media_mode(menu_index_name(index));
        snprintf(caption,sizeof caption,"%s  /  %s",
                 mode==SEGA_GG?"GG":mode==SEGA_SG1000?"SG-1000":"SMS",title);
        return caption;
    }
#endif
    return title;
}
static const char *tv_status(void){
    const char *s=menu_status();
    if(!s || !strcmp(s,"AES - GUIDE RETURNS TO MENU"))return "";
#ifdef TV_FAVORITES
    if(!strcmp(s,"FAVORITE ADDED"))return TR("Added to favorites","已收藏");
    if(!strcmp(s,"FAVORITE REMOVED"))return TR("Removed from favorites","已取消收藏");
    if(!strcmp(s,"FAVORITE SAVE FAILED"))return TR("Unable to save favorites","收藏保存失败");
    if(!strcmp(s,"FAVORITE UNAVAILABLE"))return TR("Game unavailable","游戏不可用");
    if(!strcmp(s,"FAVORITES FULL"))return TR("Favorites full","收藏已满");
#endif
    if(!chinese)return s;
    if(!strcmp(s,"SCANNING GAMES"))return "正在扫描游戏";
    if(!strcmp(s,"GAME SCAN FAILED"))return "游戏扫描失败";
    if(!strcmp(s,"NETWORK UNAVAILABLE"))return "网络不可用";
    if(!strcmp(s,"UPDATE FAILED"))return "固件更新失败";
    if(!strcmp(s,"ACTION FAILED"))return "操作失败";
    if(!strcmp(s,"GBA SAVE DIRECTORY ERROR"))return "存档目录错误";
    if(!strcmp(s,"GBA ROM/SAVE REJECTED"))return "游戏或存档无法读取";
    if(!strcmp(s,"GBA HARDWARE QUARANTINED"))return "硬件已隔离";
    return s;
}
static void tv_right(tv_surface t,unsigned right,unsigned y,unsigned size,unsigned color,const char *s){
    unsigned w=tv_measure(size,s);
    if(w<=right)tv_label(t,right-w,y,size,color,s,w);
}
static void tv_button(tv_surface t,unsigned x,unsigned y,const char *key,const char *title,unsigned color){
    unsigned w=tv_measure(22,key),bw=w<22?42:w+26;
    tv_box(t,x,y,bw,42,21,color);
    tv_label(t,x+(bw-w)/2,y+7,22,INK,key,w);
    tv_label(t,x+bw+14,y+7,22,PAPER,title,260);
}
static void tv_mark(tv_surface t,unsigned x,unsigned y){
    for(unsigned i=0;i<3;i++)for(unsigned j=0;j<34;j++)
        rectangle(t.fb,1920,1080,t.pitch,x+17*i+16-j/2,y+j,12,1,
                  i==0?0x747aff:i==1?0x40d9ff:MINT);
}
static void tv_footer(tv_surface t,int library){
    tv_box(t,84,934,1752,2,0,0x272c37);
    unsigned y=978;
    tv_button(t,84,y,library?"< >":"+",TR("Move","选择"),0xc1cee6);
    if(library){
        tv_button(t,298,y,"X / Y",TR("Jump 18","跳转18款"),0xc1cee6);
        tv_button(t,590,y,"B + < / >",TR("Screen","画面比例"),0xc1cee6);
        tv_button(t,940,y,"Guide",TR("Menu","返回菜单"),0xc1cee6);
#ifdef TV_FAVORITES
        int star=favorites_marked(package_active()?package_active():menu_core(),menu_index_name(menu_selected()));
        tv_button(t,1198,y,"LB",star?TR("Remove","取消收藏"):TR("Favorite","收藏"),0xffcf61);
#endif
        tv_button(t,1490,y,"B",TR("Back","返回"),0xff8995);
        tv_button(t,1702,y,"A",TR("Play","开始"),MINT);
    }else{
        tv_button(t,288,y,"X / Y",TR("中文","English"),0xc1cee6);
#ifdef AX7020_GAME_IMPORT
        tv_button(t,591,y,"B",TR("Network","网口传输"),0x9be1ff);
#endif
        tv_right(t,1510,y+7,22,SOFT,tv_status());
        tv_button(t,chinese?1628:1588,y,"A",TR("Open library","进入游戏库"),MINT);
    }
}
#ifdef AX7020_CORE_PACKAGES
#include "md_icon.inc"
#endif
static void tv_logo(tv_surface t,unsigned i,unsigned cx,unsigned cy,int ok,int md){
#ifndef AX7020_CORE_PACKAGES
    (void)md;
#endif
    static const uint16_t *const marks[]={core_logo_nes,core_logo_gb,core_logo_gba,core_logo_snes,core_logo_sms,core_logo_neogeo};
    static const unsigned widths[]={CORE_LOGO_NES_W,CORE_LOGO_GB_W,CORE_LOGO_GBA_W,CORE_LOGO_SNES_W,CORE_LOGO_SMS_W,CORE_LOGO_NEOGEO_W};
    static const unsigned heights[]={CORE_LOGO_NES_H,CORE_LOGO_GB_H,CORE_LOGO_GBA_H,CORE_LOGO_SNES_H,CORE_LOGO_SMS_H,CORE_LOGO_NEOGEO_H};
    const unsigned char *alpha=NULL;
    unsigned w,h,dw=352,max_h=174;
#ifdef AX7020_SEGA_SLOTS
    dw=314;max_h=128;
    if(i==MENU_GG_SLOT-1){alpha=gg_alpha;w=gg_w;h=gg_h;}
    else if(i==MENU_SG_SLOT-1){alpha=sg_alpha;w=sg_w;h=sg_h;}
    else
#endif
#ifdef AX7020_CORE_PACKAGES
    if(md){alpha=md_alpha;w=md_w;h=md_h;}
    else
#endif
    {if(i>=sizeof marks/sizeof *marks)return;w=widths[i];h=heights[i];}
    unsigned dh=h*dw/w;
    if(dh>max_h){dh=max_h;dw=w*dh/h;}
    unsigned source_x[352];
    for(unsigned x=0;x<dw;x++)source_x[x]=x*w/dw;
    for(int pass=0;pass<2;pass++)for(unsigned y=0;y<dh;y++)for(unsigned x=0;x<dw;x++){
        unsigned pos=(y*h/dh)*w+source_x[x];
        unsigned v=alpha?0:marks[i][pos];
        unsigned r=v>>11,g=(v>>6)&31,b=v&31;
        unsigned value=r<g?r:g;
        if(b<value)value=b;
        unsigned a=alpha?alpha[pos]:(value<10?256:(31-value)*256/21);
        uint32_t *dst=t.fb+(cy-dh/2+y+(pass?0:4))*t.pitch+cx-dw/2+x;
        unsigned ink=PAPER;
        if(!alpha && ((i==5 && y<dh*72/100) || (i==3 && y<dh*64/100))){
            unsigned orig=(r*255/31<<16)|(g*255/31<<8)|(b*255/31);
            ink=tv_blend(orig,PAPER,28);
        }
        *dst=tv_blend(*dst,pass?ink:0x080c1a,pass?(ok?a:a/2):a/2);
    }
}
static void tv_system_card(tv_surface t,unsigned i,unsigned x,unsigned y,
                           unsigned width,unsigned height,int focus){
        char buf[120];
#ifdef AX7020_CORE_PACKAGES
        unsigned backend=package_backend(i+1);
#else
        unsigned backend=i+1;
#endif
        int ok=(core_ready_mask>>(backend-1))&1;
        const char *label=TR(i==0?"Nintendo NES":tv_full[backend-1],tv_cn[backend-1]);
        unsigned scene=i==6?1:i%6;
        const uint16_t *art=NULL;
        const char *initials=NULL;
        int md=0;
#ifdef AX7020_CORE_PACKAGES
        const struct core_package *library=package_get(i+1);
        art=package_art(i+1);
        if(library){
            label=tv_package_name(library);
            md=library->mega_drive;
            if(md)scene=2;
            else if(i>=MENU_HOME_COUNT)initials=library->id;
        }
#endif
#ifdef AX7020_SEGA_SLOTS
        if(i==MENU_GG_SLOT-1)scene=2;
        if(i==MENU_SG_SLOT-1)scene=0;
#endif
        if(focus){
            tv_box(t,x-14,y-14,width+28,height+28,22,0x409c88);
            tv_box(t,x-11,y-11,width+22,height+22,19,MINT);
            tv_box(t,x-5,y-5,width+10,height+10,13,INK);
        }
        for(unsigned j=0;j<height;j++){
            unsigned dy=j<10?9-j:j>=height-10?j-(height-10):0,k=0;
            while((10-k)*(10-k)+dy*dy>100)k++;
            const uint16_t *src=tv_land+(104*scene+j*104/height)*184;
            uint32_t *dst=t.fb+(y+j)*t.pitch+x;
            for(unsigned p=k;p<width-k;p++){
                unsigned v=art?art[j*width+p]:src[p*184/width],c=((v&0xf800)<<8)|((v&0x7e0)<<5)|((v&31)<<3);
                c|=(c>>5)&0x070007;c|=(c>>6)&0x300;
#ifdef AX7020_SEGA_SLOTS
                // Keep distinct colour schemes even on tiles using the same scene.
                if(i==MENU_GG_SLOT-1)c=tv_blend(c,0x0057a6,144);
                if(i==MENU_SG_SLOT-1)c=tv_blend(c,0x964012,158);
                if(i==6)c=tv_blend(c,0x4e4598,112);
                if(j>height-76)c=tv_blend(c,INK,(j+76-height)*2);
#endif
                if(art && j>height-88)c=tv_blend(c,INK,(j+88-height)*2);
                if(!art && md)c=tv_blend(c,0x005998,104);
                dst[p]=ok?c:tv_blend(c,INK,154);
            }
        }
        unsigned mid=(height-46)/2;
        if(!art && initials){
            unsigned size=tv_measure(43,initials)<=width-52?43:32;
            unsigned tw=tv_measure(size,initials);
            tv_label(t,x+(tw<width-52?(width-tw)/2:26),y+mid-size/2,size,
                     ok?PAPER:SOFT,initials,width-52);
        }else if(!art)tv_logo(t,i==6?1:i,x+width/2,y+(i==6?mid-26:mid-4),ok,md);
        if(!art && i==6){
            const unsigned colors[]={0xff7696,0xc4a4ff,0x62eeb4,0xffce55,0x66cfff};
            for(unsigned k=0;k<5;k++){
                char letter[]={"COLOR"[k],0};
                tv_label(t,x+width/2-77+k*32,y+mid+36,32,colors[k],letter,32);
            }
        }
        if(!ok)strcpy(buf,TR("Unavailable","不可用"));
        else if(!(core_rom_known&(1u<<i)))strcpy(buf,TR("Scanning...","扫描中"));
        else snprintf(buf,sizeof buf,TR("%llu games","%llu 款游戏"),(unsigned long long)core_rom_counts[i]);
        tv_label(t,x+20,y+height-48,22,PAPER,label,width-153);
        tv_right(t,x+width-20,y+height-48,22,focus?MINT:PAPER,buf);
}
#ifdef TV11_SHELF
#include "shelf_draw.inc"
#else
static void tv_picker(tv_surface t,unsigned selected){
    char buf[120];
    uint64_t total=0;
    tv_box(t,0,0,1920,1080,0,INK);
    tv_mark(t,85,68);
    tv_label(t,167,63,32,PAPER,"FPGAer Zone",300);
    tv_box(t,442,64,2,42,0,0x3a4050);
    tv_label(t,479,63,32,SOFT,TR("Systems","选择主机"),350);
    unsigned systems=CORE_PICKER_COUNT,start=0,end=systems;
#ifdef AX7020_CORE_PACKAGES
    systems=package_count();
    start=package_page_start(selected);
    end=package_page_end(start);
    if(systems>PACKAGE_PAGE_SIZE){
        unsigned page=1+start/PACKAGE_PAGE_SIZE;
        unsigned pages=(systems+PACKAGE_PAGE_SIZE-1)/PACKAGE_PAGE_SIZE;
        snprintf(buf,sizeof buf,"%u / %u    %s",page,pages,TR("Up / Down","上 / 下"));
        tv_label(t,825,71,22,MINT,buf,440);
    }
#endif
    for(unsigned i=0;i<systems;i++)if(core_rom_known&(1u<<i))total+=core_rom_counts[i];
    unsigned all=(1u<<systems)-1u;
    if((core_rom_known&all)==all)snprintf(buf,sizeof buf,TR("%u systems    /    %llu games","%u 台主机    /    %llu 款游戏"),systems,(unsigned long long)total);
    else strcpy(buf,TR("Scanning...","正在扫描游戏"));
    tv_right(t,1836,71,22,SOFT,buf);
#ifdef AX7020_SEGA_SLOTS
    const unsigned height=220,top=156,row_pitch=262;
#else
    const unsigned height=312,top=183,row_pitch=362;
#endif
    for(unsigned i=start;i<end;i++){
        const unsigned pitch=1788/AX7020_CORE_COLUMNS, width=pitch-44;
        unsigned k=i-start;
        unsigned x=88+k%AX7020_CORE_COLUMNS*pitch,y=top+k/AX7020_CORE_COLUMNS*row_pitch;
        tv_system_card(t,i,x,y,width,height,i==selected);
    }
    tv_footer(t,0);
}
#endif
/* Called by the resident launch screen. Only the first pass reads menu state. */
void tv_launch_frame(uint32_t *pixels,unsigned core,unsigned tick,unsigned step,
                     unsigned percent,unsigned seconds,int stalled,int initial){
    tv_surface t={pixels,1920};
    unsigned accent=tv_color[core-1];
    char buf[160];
    if(initial){
        for(unsigned i=0;i<1920*1080;i++)pixels[i]=tv_blend(pixels[i],INK,206);
        tv_box(t,462,355,996,382,40,0x080d1b);
        tv_box(t,464,348,992,380,38,0x364461);
        tv_box(t,466,350,988,376,36,0x162138);
        tv_mark(t,530,402);
        tv_label(t,619,399,32,accent,tv_system_name(core,menu_selected(),TR(tv_full[core-1],tv_cn[core-1])),740);
        snprintf(buf,sizeof buf,"%s",tv_game(menu_selected(),chinese));
        if(tv_measure(43,buf)>858){
            size_t n=strlen(buf);
            while(n && tv_measure(43,buf)>802){
                do{n--;}while(n && ((unsigned char)buf[n]&192)==128);
                buf[n]=0;
            }
            snprintf(buf+n,sizeof buf-n,"...");
        }
        tv_label(t,530,465,43,PAPER,buf,860);
    }
    tv_box(t,528,548,864,140,0,0x162138);
    unsigned color=stalled?0xffb551:MINT;
    const char *stage=step==1?TR("Reading game","正在读取游戏"):step==2?TR("Verifying data","正在校验数据"):step==3?TR("Preparing graphics","正在准备画面"):TR("Loading game","正在加载游戏");
    tv_label(t,530,561,22,color,stalled?TR("No progress yet  /  Still waiting","暂无进展，仍在等待"):stage,560);
    if(step==1||step==2)snprintf(buf,sizeof buf,"%u%%    /    %us",percent,seconds);
    else snprintf(buf,sizeof buf,"%us",seconds);
    tv_right(t,1388,561,22,SOFT,buf);
    tv_box(t,530,614,858,10,5,0x303e5c);
    if(step==1||step==2){
        if(percent)tv_box(t,530,614,858*percent/100,10,5,accent);
    }else{
        unsigned p=tick%48;
        tv_box(t,530+(p>24?48-p:p)*29,614,162,10,5,accent);
    }
    for(unsigned j=0;j<5;j++)
        tv_box(t,912+22*j,654,10,10,5,j==tick/2%5?color:0x425673);
}

/* Signed positions let the end covers slide beyond the bezel. */
struct tv_slot tv_cover_slot(int distance){
    int pos=distance*256+scroll_offset;
    int side=pos<0?-1:1;
    int amount=pos*side;
    int focus=amount>256?0:256-amount;
    if(menu_core()==4){
        int w=268+focus*244/256;
        int center=584+pos*290/256+side*(256-focus)*122/256;
        return (struct tv_slot){center-w/2,282,w,w*7/10};
    }
    if(menu_core()==2 || menu_core()==3){
        int w=244+focus*206/256;
        int center=524+pos*266/256+side*(256-focus)*103/256;
        return (struct tv_slot){center-w/2,250,w,w};
    }
    int w=218+focus*182/256;
    int h=290+focus*242/256;
    int center=467+pos*240/256+side*(256-focus)*91/256;
    return (struct tv_slot){center-w/2,220,w,h};
}
int64_t tv_slot_index(int distance){
    int64_t n=menu_count(),i=(int64_t)menu_selected()+distance;
    if(n>=12)return (i+n)%n;
    return i<0 || i>=n?-1:i;
}
static void tv_library(tv_surface t){
    unsigned core=menu_core(),count=menu_count(),sel=menu_selected();
    if(!core || core>CORE_PICKER_COUNT)core=1;
    unsigned c=core-1;
    char buf[180];
    tv_box(t,0,0,1920,1080,0,INK);
    tv_mark(t,85,68);
    tv_label(t,167,63,32,PAPER,tv_package_title(TR(tv_full[c],tv_cn[c])),850);
    snprintf(buf,sizeof buf,TR("%s    /    %u games","%s    /    %u 款游戏"),
             menu_scale_enabled()?TR("Full screen","全屏"):TR("Original","原始比例"),count);
    tv_right(t,1836,71,22,SOFT,buf);
    if(!count){
        tv_label(t,86,440,58,PAPER,TR("No games found","未找到游戏"),1740);
    }else{
        for(int j=-3;j<=8;j++){
            int64_t index=tv_slot_index(j);
            if(index<0)continue;
            struct tv_slot b=tv_cover_slot(j);
            if(!j){
                tv_box(t,b.x-10,b.y-10,b.w+20,b.h+20,10,MINT);
                tv_box(t,b.x-5,b.y-5,b.w+10,b.h+10,5,INK);
            }
            tv_box(t,b.x,b.y,b.w,b.h,0,0x192132);
            if(b.x>=0 && b.x+b.w<=1920){
                tv_label(t,b.x+18,b.y+22,22,tv_color[c],tv_system_name(core,index,tv_names[c]),b.w-36);
                snprintf(buf,sizeof buf,"%s",tv_game(index,chinese));
                tv_label(t,b.x+18,b.y+b.h-74,22,PAPER,buf,b.w-36);
            }
        }
        unsigned x=core==4?906:core==2 || core==3?810:724;
        unsigned base=core==4?510:core==2 || core==3?546:572;
        if(scroll_offset>0)x+=scroll_offset/2;
        snprintf(buf,sizeof buf,"%03u   /   %03u",sel+1,count);
        tv_label(t,x,base,22,tv_color[c],buf,300);
#ifdef TV_FAVORITES
        if(favorites_marked(package_active()?package_active():core,menu_index_name(sel))){
            fav_star(t,x+212,base+15,14,0xffcf61);
            tv_label(t,x+240,base,22,0xffcf61,TR("Saved","已收藏"),300);
        }
#endif
        snprintf(buf,sizeof buf,"%s",tv_game(sel,chinese));
        unsigned size=tv_measure(58,buf)<=1836-x?58:tv_measure(43,buf)<=1836-x?43:32;
        if(tv_measure(size,buf)>1836-x){
            char *split=NULL,*end=buf;
            unsigned width=0;
            while(*end && width+tv_widths(size)[*end>=32 && *end<=126?*end-32:31]<=1836-x){
                if(*end==' ')split=end;
                width+=tv_widths(size)[*end>=32 && *end<=126?*end-32:31];
                end++;
            }
            if(split && !chinese){
                *split=0;
                tv_label(t,x,base+45,size,PAPER,buf,1836-x);
                tv_label(t,x,base+90,size,PAPER,split+1,1836-x);
            }else tv_label(t,x,base+45,size,PAPER,buf,1836-x);
        }else tv_label(t,x,base+45,size,PAPER,buf,1836-x);
        if(chinese){
            const char *english=tv_game(sel,0);
            if(strcmp(buf,english))tv_label(t,x,base+130,22,SOFT,english,1836-x);
        }
        tv_box(t,86,855,1748,4,2,0x282e3c);
        unsigned width=1748/count;
        if(width<40)width=40;
        unsigned off=count>1?(unsigned)((uint64_t)(1748-width)*sel/(count-1)):0;
        tv_box(t,86+off,853,width,8,4,MINT);
    }
    tv_right(t,1836,788,22,SOFT,tv_status());
    if(menu_progress()>=0)tv_box(t,86,878,1748*menu_progress()/100,5,2,MINT);
    tv_footer(t,1);
}

#ifdef AX7020_GAME_IMPORT
void tv_import_screen(uint32_t *pixels,const char *ip,const char *code,unsigned progress,unsigned count,unsigned version){
    tv_surface t={pixels,1920};
    char text[100];
    tv_box(t,0,0,1920,1080,0,INK);
    tv_mark(t,85,68);
    tv_label(t,167,63,32,PAPER,"FPGAer Zone",300);
    tv_label(t,100,225,58,PAPER,TR("Network transfer","网口传输"),1450);
    snprintf(text,sizeof text,TR("AX7020    /    Firmware v%u","AX7020    /    固件版本 v%u"),version);
    tv_right(t,1800,245,32,SOFT,text);
    tv_label(t,100,322,32,SOFT,TR("Connect the PC to the same network and enter this code.","电脑连接同一局域网，在上位机输入以下地址和配对码"),1700);
    tv_box(t,100,425,810,230,20,0x172234);
    tv_box(t,948,425,854,230,20,0x172234);
    tv_label(t,146,461,32,SOFT,TR("Console IP","主机地址"),650);
    tv_label(t,998,461,32,SOFT,TR("Pairing code","配对码"),650);
    tv_label(t,146,530,58,PAPER,*ip?ip:"...",730);
    tv_label(t,998,530,58,MINT,*code?code:"...",740);
    snprintf(text,sizeof text,TR("Imported   %u","已导入   %u 款"),count);
    tv_right(t,1800,742,32,PAPER,text);
    if(!*ip)strcpy(text,TR("Waiting for the game scan","正在扫描游戏，请稍候"));
    else if(progress)snprintf(text,sizeof text,TR("Receiving   %u%%","正在接收   %u%%"),progress);
    else strcpy(text,TR("Ready for games or firmware   /   10 min timeout","可接收游戏或固件，空闲 10 分钟后自动关闭"));
    tv_label(t,100,742,32,MINT,text,1250);
    tv_box(t,100,825,1702,8,4,0x273248);
    if(progress)tv_box(t,100,825,1702*progress/100,8,4,MINT);
    tv_button(t,100,964,"B",TR("Exit / refresh","退出并刷新"),0xff8995);
}
void tv_update_screen(uint32_t *pixels,unsigned old,unsigned version){
    tv_surface t={pixels,1920};
    char text[128];
    tv_box(t,0,0,1920,1080,0,INK);
    tv_mark(t,85,68);
    tv_label(t,167,63,32,PAPER,"FPGAer Zone",300);
    tv_label(t,108,266,58,PAPER,TR("Firmware update","确认更新固件"),1600);
    snprintf(text,sizeof text,"AX7020       v%u    >    v%u",old,version);
    tv_label(t,108,420,43,MINT,text,1600);
    tv_label(t,108,560,32,PAPER,TR("Signature verified. Keep power connected until restart.","签名和镜像校验通过。更新期间请勿断电或拔卡。"),1700);
    tv_label(t,108,640,32,SOFT,TR("Games and saves are preserved. Auto-cancel after 5 minutes.","保留游戏、存档和菜单设置，5 分钟内未确认将取消"),1560);
    tv_button(t,108,878,"B",TR("Cancel","取消"),0xff8995);
    tv_button(t,1150,878,"A",TR("Install / reboot","安装并重启"),MINT);
}
#endif
