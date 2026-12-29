/* Included after the ZGX1 authentication and SD helpers. We accept no
 * path or archive from the wire. Only the four known files can be staged. */
enum { PK_NEW=12, PK_UPDATE=13, PK_ART=14, PK_BIN=4045564, PK_BMP=54+3*1024*1024 };
static int pk_write(int dir,const char *name,const unsigned char *buf,unsigned size){
    int fd=openat(dir,name,O_RDWR|O_CREAT|O_EXCL|O_CLOEXEC|O_NOFOLLOW,0644);
    if(fd<0)return -1;
    unsigned char sum[32];
    sd_digest(buf,size,sum);
    int ok=write(fd,buf,size)==(ssize_t)size && !verify_file(fd,size,sum,0,1);
    return close(fd) || !ok?-1:0;
}
static int pk_copy_cover(int from,int to){
    int f=openat(from,"cover.bmp",O_RDONLY|O_NOFOLLOW|O_CLOEXEC|O_NONBLOCK);
    if(f<0)return errno==ENOENT?0:-1;
    struct stat st;
    int rc=-1;
    if(!fstat(f,&st) && S_ISREG(st.st_mode) && st.st_size>0 && st.st_size<=PK_BMP){
        unsigned char *b=malloc(st.st_size);
        if(b && read(f,b,st.st_size)==st.st_size)rc=pk_write(to,"cover.bmp",b,(unsigned)st.st_size);
        free(b);
    }
    close(f);
    return rc;
}
static int pk_is_image(const unsigned char *b,unsigned n){
    if(n<54 || memcmp(b,"BM",2) || little(b+10)!=54 || little(b+14)!=40 ||
       little(b+26)!=0x180001 || little(b+30))return 0;
    unsigned w=little(b+18),h=little(b+22);
    if(h>>31)h=0u-h;
    return w && h && w<=1024 && h<=1024 && n==54+((w*3+3)&~3u)*h;
}
static unsigned pk_lookup(const char *id){
    for(unsigned i=1;i<=package_count();i++){
        struct rom_target t;
        if(!rom_target_at(i,&t) && !strcmp(t.id,id))return i;
    }
    return 0;
}
static int pk_game_dirs(const char *id){
    static const char *roots[]={"games","covers","fpgaer-linux/art6/covers"};
    char name[256];
    for(unsigned i=0;i<3;i++){
        snprintf(name,sizeof name,GAME_ROOT "/%s/%s/.",roots[i],id);
        if(prepare_parent(name))return -1;
    }
    return 0;
}
static const char *store_package(int sock,const unsigned char *header,const unsigned char *tag){
    char id[33]={0};
    memcpy(id,header+8,32);
    unsigned op=header[4],len=strlen(id);
    if(!len || len>24 || id[0]=='-' || id[0]=='_' ||
       strspn(id,"ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-")!=len)return "PACKAGE";
    for(unsigned i=len;i<32;i++)if(header[8+i])return "PACKAGE";
    unsigned slot=pk_lookup(id),art=op==PK_ART,update=op==PK_UPDATE;
    if(!art && !package_id_allowed(id))return "RESERVED";
    if(op==PK_NEW && slot)return "EXISTS";
    if(op==PK_NEW && package_count()>=MENU_SLOT_MAX)return "LIMIT";
    if(op!=PK_NEW && !slot)return "NOTFOUND";
    unsigned sizes[]={big(header+40),big(header+44),big(header+48)};
    if(art){
        if(sizes[0]<54 || sizes[0]>PK_BMP || sizes[1] || sizes[2])return "IMAGE";
    }else if(!sizes[0] || sizes[0]>2048 || (sizes[1] && sizes[1]!=PK_BIN+64) ||
             sizes[2]>PK_BMP)return "PACKAGE";
    unsigned total=sizes[0]+sizes[1]+sizes[2],got=0;
    struct statvfs fs;
    if(statvfs(GAME_ROOT,&fs))return "IO";
    if((uint64_t)fs.f_bavail*fs.f_frsize<total+PK_BMP+1048576u)return "SPACE";
    if(prepare_parent(GAME_ROOT "/cores/.") ||
       prepare_parent(GAME_ROOT "/fpgaer-linux/backup/."))return "IO";
    int parent=open(GAME_ROOT "/cores",O_DIRECTORY|O_RDONLY|O_CLOEXEC|O_NOFOLLOW);
    if(parent<0)return "IO";
    int live=-1,stage=-1;
    unsigned char *payload=NULL;
    char temp[256]=GAME_ROOT "/cores/.pkg-XXXXXX",prev[40],backup[256]="";
    snprintf(prev,sizeof prev,".prev-%s",id);
    int created=0,applied=0;
    struct stat st;
    const char *rc="IO";
    if(op==PK_NEW){
        if(!fstatat(parent,id,&st,AT_SYMLINK_NOFOLLOW)){rc="EXISTS";goto done;}
        if(errno!=ENOENT)goto done;
    }else{
        live=openat(parent,id,O_DIRECTORY|O_RDONLY|O_CLOEXEC|O_NOFOLLOW);
        if(live<0 && (!art || slot>MENU_HOME_COUNT || errno!=ENOENT)){rc="CONFLICT";goto done;}
    }
    if(!art && (!fstatat(parent,prev,&st,AT_SYMLINK_NOFOLLOW) || errno!=ENOENT)){
        rc="CONFLICT";goto done;
    }
    payload=malloc(total);
    if(!payload || reply(sock,tag,"READY"))goto done;
    for(unsigned i=0;i<3;i++){
        unsigned start=got,left=sizes[i];
        while(left){
            unsigned n=left<65536?left:65536;
            if(receive_bytes(sock,payload+got,n)){rc="TIMEOUT";goto done;}
            got+=n;left-=n;
            atomic_store(&session.progress,1+got*80/total);
        }
        unsigned char actual[32];
        sd_digest(payload+start,sizes[i],actual);
        if(memcmp(actual,header+52+i*32,32)){rc="CHECK";goto done;}
    }
    unsigned image=art?sizes[0]:sizes[2];
    if(image && !pk_is_image(payload+total-image,image)){rc="IMAGE";goto done;}
    if(!mkdtemp(temp))goto done;
    created=1;
    stage=open(temp,O_DIRECTORY|O_RDONLY|O_CLOEXEC|O_NOFOLLOW);
    if(stage<0)goto done;
    if(image && pk_write(stage,"cover.bmp",payload+total-image,image))goto done;
    struct core_package next={0};
    if(!art){
        if(pk_write(stage,"core.json",payload,sizes[0]))goto done;
        if(sizes[1] && (pk_write(stage,"core.bin",payload+sizes[0],PK_BIN) ||
                        pk_write(stage,"core.sig",payload+sizes[0]+PK_BIN,64)))goto done;
        int check=package_validate_dir(stage,id,&next);
        if(check || next.external!=!!sizes[1]){rc=check==-2?"SIGNATURE":"PACKAGE";goto done;}
        if(update){
            const struct core_package *old=package_get(slot);
            if(!old || old->backend!=next.backend || old->external!=next.external ||
               old->cps!=next.cps || old->mega_drive!=next.mega_drive || old->linear!=next.linear ||
               strcmp(old->extension,next.extension)){rc="CONFLICT";goto done;}
            if(!image && pk_copy_cover(live,stage))goto done;
        }
        if(pk_game_dirs(id))goto done;
    }
    atomic_store(&session.progress,90);
    if(fsync(stage) || syncfs(parent))goto done;
    if(atomic_load(&session.stop)){rc="TIMEOUT";goto done;}
    if(art && live<0){
        if(mkdirat(parent,id,0755))goto done;
        live=openat(parent,id,O_DIRECTORY|O_RDONLY|O_CLOEXEC|O_NOFOLLOW);
        if(live<0)goto done;
    }
    if(update || art){
        snprintf(backup,sizeof backup,GAME_ROOT "/fpgaer-linux/backup/%s-XXXXXX",id);
        if(!mkdtemp(backup))goto done;
    }
    if(art){
        int save=open(backup,O_DIRECTORY|O_RDONLY|O_CLOEXEC|O_NOFOLLOW);
        if(save<0)goto done;
        int fail=pk_copy_cover(live,save) || fsync(save);
        close(save);
        if(fail || syncfs(parent) || atomic_load(&session.stop))goto done;
        if(renameat(stage,"cover.bmp",live,"cover.bmp"))goto done;
        applied=1;
        rmdir(backup); /* only when there was no old image */
    }else{
        if(update){
            if(renameat2(parent,id,parent,prev,RENAME_NOREPLACE))goto done;
            if(syncfs(parent)){
                renameat2(parent,prev,parent,id,RENAME_NOREPLACE);
                goto done;
            }
        }
        if(renameat2(AT_FDCWD,temp,parent,id,RENAME_NOREPLACE)){
            if(update)renameat2(parent,prev,parent,id,RENAME_NOREPLACE);
            goto done;
        }
        created=0;applied=1;
        package_import_note(&next);
        if(update){
            char old[272];
            snprintf(old,sizeof old,"%s/previous",backup);
            if(syncfs(parent) || renameat2(parent,prev,AT_FDCWD,old,RENAME_NOREPLACE))goto done;
        }
    }
    rc="OK";
done:
    if(applied){
        atomic_fetch_or(&session.changed,GAME_IMPORT_CATALOG);
        atomic_fetch_add(&session.count,1);
        printf("CORE_IMPORT op=%u id=%s bytes=%u\n",op,id,total);
    }
    if(created && stage>=0){
        unlinkat(stage,"core.json",0);unlinkat(stage,"core.bin",0);
        unlinkat(stage,"core.sig",0);unlinkat(stage,"cover.bmp",0);
    }
    if(stage>=0)close(stage);
    if(created)rmdir(temp);
    if(live>=0)close(live);
    if(syncfs(parent))rc="IO";
    close(parent);
    free(payload);
    return rc;
}
