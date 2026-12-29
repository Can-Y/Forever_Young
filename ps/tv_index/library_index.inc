/* Persistent compatibility hints for menu display only. The loader always
 * opens the live file and runs its own checks. Never import paths from disk. */
#include "fw_sha256.h"
#include "menu_async.h"
enum { IDX_LIMIT=8192, IDX_REV=18 };
struct idx_entry {
    char name[INDEX_NAME_MAX+1];
    uint8_t reserved[3];
    uint32_t nanos;
    int64_t size,seconds;
};
struct idx_header {
    uint32_t revision,backend,limit,kind;
    char id[25],extension[5];
    uint8_t md,profile,digest[32];
};
struct idx {
    int dir;
    char file[40];
    struct idx_header key;
    struct idx_entry *old,*next;
    size_t count,used,cap,hits,miss;
    int disabled,loaded;
};
static int idx_cmp(const void *a,const void *b){
    return strcmp(((const struct idx_entry*)a)->name,((const struct idx_entry*)b)->name);
}
static void idx_hash(const struct idx_header *key,const struct idx_entry *entries,size_t n,uint8_t out[32]){
    fw_sha256 hash;
    fw_sha256_init(&hash);
    fw_sha256_update(&hash,(const uint8_t *)key,sizeof *key);
    if(n)fw_sha256_update(&hash,(const uint8_t *)entries,n*sizeof *entries);
    fw_sha256_finish(&hash,out);
}
static int idx_io(int fd,void *data,size_t n,int put){
    uint8_t *p=data;
    while(n){
        ssize_t r=put?write(fd,p,n):read(fd,p,n);
        if(r<0 && errno==EINTR)continue;
        if(r<=0)return -1;
        n-=(size_t)r;p+=r;
    }
    return 0;
}
static void idx_load(struct idx *c,int fd){
    struct stat st;
    struct idx_header hdr;
    uint8_t tag[32],digest[32];
    size_t overhead=sizeof hdr+sizeof tag;
    if(fstat(fd,&st)||!S_ISREG(st.st_mode)||st.st_size<(off_t)overhead||
       (uint64_t)st.st_size>overhead+IDX_LIMIT*sizeof *c->old)return;
    size_t bytes=(size_t)st.st_size-overhead;
    if(bytes%sizeof *c->old || idx_io(fd,&hdr,sizeof hdr,0) ||
       memcmp(&hdr,&c->key,sizeof hdr))return;
    size_t n=bytes/sizeof *c->old;
    if(n && !(c->old=malloc(bytes)))return;
    if(idx_io(fd,c->old,bytes,0)||idx_io(fd,tag,sizeof tag,0))return;
    idx_hash(&hdr,c->old,n,digest);
    if(memcmp(tag,digest,sizeof tag))return;
    for(size_t i=0;i<n;i++){
        if(!c->old[i].name[0] || !memchr(c->old[i].name,0,sizeof c->old[i].name) ||
           (i && idx_cmp(c->old+i-1,c->old+i)>=0))return;
    }
    c->count=n;c->loaded=1;
}
static int idx_dir(int parent,const char *name){
    return openat(parent,name,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
}
static void idx_begin(struct idx *c,const char *root,const struct rom_target *t,const struct core_package *pkg){
    memset(c,0,sizeof *c);c->dir=-1;
    size_t n=strlen(t->id);
    if(!n || n>=sizeof c->key.id || strspn(t->id,"ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-")!=n)return;
    strcpy(c->key.id,t->id);
    c->key.revision=IDX_REV;c->key.backend=t->backend;c->key.limit=t->limit;c->key.kind=t->cps;
    /* Invalidate old mapper decisions without rescanning unrelated systems. */
    if(t->backend==2 || t->backend==7 || t->backend==3)c->key.revision++;
#ifdef AX7020_GB_CART_RAM
    if(t->backend==2 || t->backend==7)c->key.revision++;
#endif
    if(t->backend==1 || t->backend==2 || t->backend==3 || t->backend==4 || t->backend==7)c->key.revision=21u;
    if(pkg){
        c->key.revision=22u;
        memcpy(c->key.digest,pkg->digest,sizeof c->key.digest);
        memcpy(c->key.extension,pkg->extension,sizeof c->key.extension);
        c->key.md=pkg->md_v8;c->key.profile=pkg->linear;
    }
    snprintf(c->file,sizeof c->file,"%s.idx",t->id);
    int r=idx_dir(AT_FDCWD,root);
    if(r<0)return;
    int base=idx_dir(r,"fpgaer-linux");
    close(r);
    if(base<0)return;
    c->dir=idx_dir(base,"index");
    if(c->dir<0 && errno==ENOENT && !mkdirat(base,"index",0755)){
        fsync(base);c->dir=idx_dir(base,"index");
    }
    close(base);
    if(c->dir<0)return;
    int fd=openat(c->dir,c->file,O_RDONLY|O_CLOEXEC|O_NOFOLLOW|O_NONBLOCK);
    if(fd>=0){idx_load(c,fd);close(fd);}
}
static int idx_lookup(struct idx *c,const struct idx_entry *e){
    if(!c->count)return 0;
    const struct idx_entry *p=bsearch(e,c->old,c->count,sizeof *p,idx_cmp);
    return p && e->size==p->size && e->seconds==p->seconds && e->nanos==p->nanos;
}
static void idx_add(struct idx *c,const struct idx_entry *e){
    if(c->dir<0 || c->disabled)return;
    if(c->used>=IDX_LIMIT){c->disabled=1;return;}
    if(c->used==c->cap){
        size_t cap=c->cap?c->cap*2:32;
        void *p=realloc(c->next,cap*sizeof *e);
        if(!p){c->disabled=1;return;}
        c->next=p;c->cap=cap;
    }
    c->next[c->used++]=*e;
}
static int idx_publish(struct idx *c){
    if(c->dir<0 || c->disabled)return -1;
    if(c->used>1)qsort(c->next,c->used,sizeof *c->next,idx_cmp);
    size_t bytes=c->used*sizeof *c->next;
    if(c->loaded && c->used==c->count && (!bytes || !memcmp(c->old,c->next,bytes)))return 0;
    struct stat st;
    if(!fstatat(c->dir,c->file,&st,AT_SYMLINK_NOFOLLOW) && !S_ISREG(st.st_mode))return -1;
    char tmp[56];
    snprintf(tmp,sizeof tmp,".%s.part",c->file);
    /* A single worker owns this directory. Recover interrupted writes. */
    int fd=openat(c->dir,tmp,O_WRONLY|O_CREAT|O_EXCL|O_NOFOLLOW|O_CLOEXEC,0644);
    if(fd<0 && errno==EEXIST && !fstatat(c->dir,tmp,&st,AT_SYMLINK_NOFOLLOW) &&
       S_ISREG(st.st_mode) && !unlinkat(c->dir,tmp,0))
        fd=openat(c->dir,tmp,O_WRONLY|O_CREAT|O_EXCL|O_NOFOLLOW|O_CLOEXEC,0644);
    if(fd<0)return -1;
    uint8_t tag[32];
    idx_hash(&c->key,c->next,c->used,tag);
    int fail=idx_io(fd,&c->key,sizeof c->key,1) || idx_io(fd,c->next,bytes,1) ||
             idx_io(fd,tag,sizeof tag,1) || fsync(fd);
    if(close(fd))fail=1;
    if(fail || renameat(c->dir,tmp,c->dir,c->file)){
        unlinkat(c->dir,tmp,0);return -1;
    }
    return fsync(c->dir)?-1:1;
}
static void idx_finish(struct idx *c,int ok){
    int saved=ok?idx_publish(c):-1;
    printf("INDEX18 id=%s loaded=%d hit=%zu check=%zu saved=%d\n",
           c->key.id,c->loaded,c->hits,c->miss,saved);
    if(c->dir>=0)close(c->dir);
    free(c->old);free(c->next);
}
