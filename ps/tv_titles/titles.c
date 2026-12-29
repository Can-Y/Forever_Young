#define _POSIX_C_SOURCE 200809L
#include "titles.h"
#include "rom_catalog.h"
#include <fcntl.h>
#include <unistd.h>
#include <sys/stat.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <stdio.h>
#include <errno.h>

#include "titles_generated.h"
enum { LIMIT=4096, FONT_LIMIT=2048, AREA=1800 };
static struct title_row rows[LIMIT];
static unsigned count;
static unsigned char *table,*font;
static unsigned le16(const uint8_t *s){return s[0]+256u*s[1];}
static uint8_t *read_asset(int dir,const char *name,size_t limit,size_t *bytes){
    *bytes=0;
    int fd=openat(dir,name,O_RDONLY|O_CLOEXEC|O_NOFOLLOW|O_NONBLOCK);
    if(fd<0)return NULL;
    struct stat st;
    uint8_t *buffer=NULL;
    if(!fstat(fd,&st) && S_ISREG(st.st_mode) && st.st_size>0 && (uint64_t)st.st_size<=limit){
        size_t len=(size_t)st.st_size,n=0;
        buffer=malloc(len+1);
        if(buffer){
            while(n<len){
                ssize_t r=read(fd,buffer+n,len-n);
                if(r<0 && errno==EINTR)continue;
                if(r<=0){free(buffer);buffer=NULL;break;}
                n+=(size_t)r;
            }
            if(buffer){buffer[n]=0;*bytes=n;}
        }
    }
    close(fd);return buffer;
}
static int font_valid(const uint8_t *p,size_t len){
    if(!p || len<8 || memcmp(p,"FZT1",4) || p[6] || p[7])return 0;
    unsigned n=le16(p+4),last=0;
    if(n>FONT_LIMIT || len!=8+n*(2+AREA))return 0;
    for(unsigned i=0;i<n;i++){
        unsigned cp=le16(p+8+2*i);
        if(cp<=last || cp<2048 || (cp>=0xd800 && cp<=0xdfff))return 0;
        last=cp;
    }
    return 1;
}
static const uint8_t *find_glyph(const uint8_t *f,unsigned code){
    unsigned lo=0,hi=le16(f+4),n=hi;
    while(lo<hi){
        unsigned mid=(lo+hi)/2,c=le16(f+8+mid*2);
        if(c<code)lo=mid+1;
        else if(c>code)hi=mid;
        else return f+8+n*2+AREA*mid;
    }
    return NULL;
}
const uint8_t *title_glyph(unsigned code){
    const uint8_t *p=font?find_glyph(font,code):NULL;
    return p?p:find_glyph(baked_font,code);
}
static int valid_text(const char *s,size_t max,int zh){
    const unsigned char *p=(const unsigned char *)s;
    if(!*p || strlen(s)>max)return 0;
    while(*p){
        if(*p>=32 && *p<=126){p++;continue;}
        if(!zh || p[0]<0xe0 || p[0]>=0xf0 || (p[1]&0xc0)!=0x80 ||
           (p[2]&0xc0)!=0x80 || (p[0]==0xe0 && p[1]<0xa0) || (p[0]==0xed && p[1]>=0xa0))return 0;
        p+=3;
    }
    return 1;
}
static int cmp(const void *x,const void *y){
    const struct title_row *a=x,*b=y;
    int n=strcmp(a->id,b->id);
    return n?n:strcasecmp(a->file,b->file);
}
static int parse_table(char *cursor){
    const char *header="id\tfilename\tenglish\tchinese";
    if(!strncmp(cursor,"\xef\xbb\xbf",3))cursor+=3;
    unsigned line=0,n=0;
    while(*cursor){
        char *s=cursor;
        cursor+=strcspn(cursor,"\n");
        if(*cursor)*cursor++=0;
        size_t len=strlen(s);
        if(len && s[len-1]=='\r')s[--len]=0;
        if(!line++){if(strcmp(s,header))return -1;continue;}
        if(!len)continue;
        if(n==LIMIT)return -1;
        char *v[4]={s,NULL,NULL,NULL};
        for(int i=1;i<4;i++){
            char *sep=strchr(v[i-1],'\t');
            if(!sep)return -1;
            *sep=0;v[i]=sep+1;
        }
        if(!valid_text(v[0],24,0) || strspn(v[0],"ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-")!=strlen(v[0]) ||
           !valid_text(v[1],64,0) || strpbrk(v[1],"/\\:") ||
           !valid_text(v[2],120,0) || !valid_text(v[3],144,1))return -1;
        rows[n++]=(struct title_row){v[0],v[1],v[2],v[3]};
    }
    qsort(rows,n,sizeof rows[0],cmp);
    for(unsigned i=1;i<n;i++)if(!cmp(&rows[i-1],&rows[i]))return -1;
    return (int)n;
}
void title_table_open(const char *root){
    count=0;free(table);table=NULL;free(font);font=NULL;
    int dir=open(root,O_RDONLY|O_DIRECTORY|O_CLOEXEC|O_NOFOLLOW);
    if(dir>=0){
        size_t bytes;
        uint8_t *f=read_asset(dir,"titles.fnt",8+FONT_LIMIT*(2+AREA),&bytes);
        if(font_valid(f,bytes))font=f;else free(f);
        table=read_asset(dir,"titles.tsv",1u<<20,&bytes);
        close(dir);
        int n=table && !memchr(table,0,bytes)?parse_table((char *)table):-1;
        if(n>0)count=(unsigned)n;
        else{free(table);table=NULL;}
    }
    printf("TV_TITLES sd=%u fallback=%u glyphs=%u\n",count,
           (unsigned)(sizeof defaults/sizeof defaults[0]),le16((font?font:baked_font)+4));
}
const char *title_for(unsigned slot,const char *file,int chinese){
    if(!file || !slot || slot>package_count())return NULL;
    struct rom_target target;
    if(rom_target_at(slot,&target))return NULL;
    struct title_row key={target.id,file,NULL,NULL};
    const struct title_row *found=count?bsearch(&key,rows,count,sizeof rows[0],cmp):NULL;
    if(!found)found=bsearch(&key,defaults,sizeof defaults/sizeof defaults[0],sizeof defaults[0],cmp);
    if(!found)return NULL;
    return chinese?found->zh:found->en;
}
