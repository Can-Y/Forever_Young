#include "rom_catalog.h"
/* TV shelf. One bounded read per poll, with a small LRU shared by adjacent
 * pages. Pixels stay at their native size until a slot is drawn. */
#include <sys/stat.h>
enum { CACHE_COUNT=16, MAX_SOURCE=1024, MAX_SLOT=532 };
struct jacket {
    uint32_t index;
    uint64_t used;
    unsigned char *pixels;
    unsigned width,height,stride,left,top;
    uint32_t *scaled;
    unsigned scaled_w,scaled_h;
};
static struct jacket cache[CACHE_COUNT];
static uint64_t clock_tick;

static void discard(struct jacket *j){
    free(j->pixels);
    free(j->scaled);
    *j=(struct jacket){0};
}
void menu_covers_reset(void){
    for(unsigned i=0;i<CACHE_COUNT;i++)discard(&cache[i]);
    clock_tick=0;
}
static struct jacket *cached(uint32_t index){
    for(unsigned i=0;i<CACHE_COUNT;i++){
        if(cache[i].used && cache[i].index==index){
            cache[i].used=++clock_tick;
            return &cache[i];
        }
    }
    return NULL;
}
static int load_bmp(struct jacket *j,const char *path,int legacy){
    int fd=open(path,O_RDONLY|O_CLOEXEC|O_NOFOLLOW|O_NONBLOCK);
    if(fd<0)return -1;
    unsigned char h[54];
    struct stat st;
    int ok=0;
    if(fstat(fd,&st) || !S_ISREG(st.st_mode) || read_exact(fd,h,sizeof h) ||
       h[0]!='B' || h[1]!='M' || le32(h+10)!=54 || le32(h+14)!=40 ||
       le32(h+26)!=0x00180001 || le32(h+30))goto done;
    unsigned w=le32(h+18),height=le32(h+22);
    if(!w || !height || w>MAX_SOURCE || height>MAX_SOURCE ||
       (legacy && (w!=200 || height!=160)))goto done;
    unsigned stride=(w*3+3)&~3u;
    size_t bytes=stride*height;
    if(st.st_size!=(off_t)(54+bytes))goto done;
    unsigned char *data=malloc(bytes);
    if(!data)goto done;
    if(read_exact(fd,data,bytes)){
        free(data);
        goto done;
    }
    j->pixels=data;
    j->stride=stride;
    j->width=w;
    j->height=height;
    /* Only the old thumbnails have artificial black borders. */
    if(legacy){
        unsigned l=0,t=0;
        for(;l<72;l++){
            unsigned lit=0;
            for(unsigned y=0;y<height;y+=2){
                const unsigned char *p=data+y*stride+3*l;
                if((p[0]|p[1]|p[2])>12)lit++;
            }
            if(lit>=2)break;
        }
        for(;t<55;t++){
            unsigned lit=0;
            for(unsigned x=0;x<w;x+=2){
                const unsigned char *p=data+t*stride+3*x;
                if((p[0]|p[1]|p[2])>12)lit++;
            }
            if(lit>=2)break;
        }
        j->left=l<72?l:0;
        j->top=t<55?t:0;
        j->width-=2*j->left;
        j->height-=2*j->top;
    }
    ok=1;
done:
    close(fd);
    return ok?0:-1;
}
static int fetch(uint32_t index){

    unsigned core=menu_core();
    const char *name=menu_index_name(index),*root=getenv("AX7020_GAME_ROOT");
    if(!root || !*root)root="/mnt/sd";
    struct jacket *j=cache;
    for(unsigned i=1;i<CACHE_COUNT;i++)if(cache[i].used<j->used)j=&cache[i];
    discard(j);
    j->index=index;
    j->used=++clock_tick;
    if(!name || core<1 || core>AX7020_CORE_COUNT || strpbrk(name,"/\\"))return 0;
    const char *dot=strrchr(name,'.');
    if(!dot)return 0;
    size_t n=strlen(name),suffix=strlen(dot);
    if(n<=suffix || n>64)return 0;
    unsigned slot=core;
#ifdef AX7020_CORE_PACKAGES
    if(package_backend(package_active())==core)slot=package_active();
#endif
    struct rom_target target;
    if(rom_target_at(slot,&target))return 0;
#ifdef AX7020_SEGA_SHARED
    if(slot==5)sega_paths(&target,menu_sega_folder(index));
#endif
    for(int legacy=0;legacy<=1;legacy++){
        char path[PATH_MAX];
        int len=snprintf(path,sizeof path,"%s/%s%s/%.*s.bmp",root,
                         legacy?"":"fpgaer-linux/art6/",target.art,(int)(n-suffix),name);
        if(len>=0 && len<(int)sizeof path && !load_bmp(j,path,legacy && !target.package))return 1;
    }
    return 0;
}
int menu_cover_pump(void){
    static const int order[]={0,1,-1,2,3,4,5,6,-2,7,-3,8};
    if(!menu_count())return 0;
    for(unsigned k=0;k<sizeof order/sizeof order[0];k++){
        int64_t index=tv_slot_index(order[k]);
        if(index>=0 && !cached((uint32_t)index)){
            int loaded=fetch((uint32_t)index);
            struct tv_slot b=tv_cover_slot(order[k]);
            return loaded && b.x<1920 && b.x+b.w>0;
        }
    }
    return 0;
}
struct sample_axis { unsigned lo,hi,frac; };
/* Sample at pixel centres with 8-bit fractions and replicated edges. */
static struct sample_axis sample_at(unsigned x,unsigned src,unsigned dst){
    unsigned t=(2*x+1)*src*128/dst;
    unsigned s=t>128?t-128:0;
    if(s>(src-1)*256)s=(src-1)*256;
    unsigned a=s>>8;
    return (struct sample_axis){a,a+1<src?a+1:a,s&255};
}
static uint32_t interpolate(const unsigned char *a,const unsigned char *b,
                            const unsigned char *c,const unsigned char *d,
                            unsigned fx,unsigned fy){
    uint32_t rgb=0;
    for(unsigned k=0;k<3;k++){
        unsigned u=a[k]*(256-fx)+b[k]*fx;
        unsigned v=c[k]*(256-fx)+d[k]*fx;
        rgb|=((u*(256-fy)+v*fy+32768)>>16)<<(8*k);
    }
    return rgb;
}
static int scale_jacket(struct jacket *j,unsigned dw,unsigned dh){
    if(!dw || !dh || dw>MAX_SLOT || dh>MAX_SLOT)return -1;
    if(j->scaled_w==dw && j->scaled_h==dh)return 0;
    uint32_t *out=realloc(j->scaled,dw*dh*sizeof(*out));
    if(!out)return -1;
    j->scaled=out;
    j->scaled_w=dw;j->scaled_h=dh;
    struct sample_axis xs[MAX_SLOT];
    for(unsigned x=0;x<dw;x++){
        xs[x]=sample_at(x,j->width,dw);
        xs[x].lo*=3;xs[x].hi*=3;
    }
    const unsigned char *base=j->pixels+j->left*3+(j->top+j->height-1)*j->stride;
    for(unsigned y=0;y<dh;y++){
        struct sample_axis sy=sample_at(y,j->height,dh);
        const unsigned char *r=base-sy.lo*j->stride,*s=base-sy.hi*j->stride;
        for(unsigned x=0;x<dw;x++){
            struct sample_axis u=xs[x];
            *out++=interpolate(r+u.lo,r+u.hi,s+u.lo,s+u.hi,u.frac,sy.frac);
        }
    }
    return 0;
}
void menu_draw_covers(uint32_t *fb,uint32_t w,uint32_t h,uint32_t stride){
    if(!fb || w!=1920 || h!=1080 || stride<w || !menu_count())return;
    for(int k=-3;k<=8;k++){
        int64_t index=tv_slot_index(k);
        struct tv_slot b=tv_cover_slot(k);
        if(index<0 || b.x>=1920 || b.x+b.w<=0 || b.y<0 || b.y+b.h>1080)continue;
        struct jacket *j=cached((uint32_t)index);
        if(!j || !j->pixels)continue;
        int dw=b.w,dh=dw*(int)j->height/(int)j->width;
        if(dh>b.h){dh=b.h;dw=dh*(int)j->width/(int)j->height;}
        if(scale_jacket(j,dw,dh))continue;
        int ox=b.x+(b.w-dw)/2,oy=(b.h-dh)/2;
        int left=b.x<0?0:b.x,right=b.x+b.w>1920?1920:b.x+b.w;
        int begin=ox<0?0:ox,end=ox+dw>1920?1920:ox+dw;
        for(int y=0;y<b.h;y++){
            uint32_t *row=fb+(b.y+y)*stride;
            if(y<oy || y>=oy+dh || end<=begin){
                for(int x=left;x<right;x++)row[x]=0x10121a;
                continue;
            }
            for(int x=left;x<begin;x++)row[x]=0x10121a;
            memcpy(row+begin,j->scaled+(y-oy)*dw+(begin-ox),(end-begin)*sizeof(*row));
            for(int x=end;x<right;x++)row[x]=0x10121a;
        }
    }
}
