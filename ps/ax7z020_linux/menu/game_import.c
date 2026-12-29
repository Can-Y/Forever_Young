#define _GNU_SOURCE
#include "game_import.h"
#include "../../../common/core_count.h"
#include "core_compat.h"
#include "core_packages.h"
#include "../../../common/rom_window.h"
#include "fw_sha256.h"
#include <arpa/inet.h>
#include <ctype.h>
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <net/if.h>
#include <poll.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../../../common/sega_media.h"
#include <sys/ioctl.h>
#include <sys/random.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/statvfs.h>
#include <time.h>
#include <unistd.h>

#ifndef GAME_ROOT
#define GAME_ROOT "/mnt/sd"
#endif
#define PORT 4242
static struct {
    int listener;
    char code[11],ip[INET_ADDRSTRLEN];
    pthread_t thread;
    atomic_int stop,active;
    atomic_uint count,changed,progress;
} session;

static void mac(const unsigned char *data,size_t size,unsigned char out[32]){
    unsigned char inner[64],outer[64],tmp[32];
    fw_sha256 sha;
    for(unsigned i=0;i<64;i++){
        unsigned char b=i<10?(unsigned char)session.code[i]:0;
        inner[i]=b^0x36;outer[i]=b^0x5c;
    }
    fw_sha256_init(&sha);
    fw_sha256_update(&sha,inner,64);
    fw_sha256_update(&sha,data,size);
    fw_sha256_finish(&sha,tmp);
    fw_sha256_init(&sha);
    fw_sha256_update(&sha,outer,64);
    fw_sha256_update(&sha,tmp,32);
    fw_sha256_finish(&sha,out);
}
static int receive_bytes(int fd,unsigned char *buf,size_t n){
    while(n){
        if(atomic_load(&session.stop))return -1;
        ssize_t m=recv(fd,buf,n,0);
        if(m<0 && errno==EINTR)continue;
        if(m<=0)return -1;
        buf+=m;n-=m;
    }
    return 0;
}
static int reply(int fd,const unsigned char *tag,const char *msg){
    unsigned char tmp[80]={0};
    memcpy(tmp,tag,32);
    memcpy(tmp+32,msg,strlen(msg));
    mac(tmp,48,tmp+48);
    return send(fd,tmp+32,48,MSG_NOSIGNAL)==48?0:-1;
}
static uint32_t big(const unsigned char *b){
    return (uint32_t)b[0]<<24 | (uint32_t)b[1]<<16 | (uint32_t)b[2]<<8 | b[3];
}
static uint32_t little(const unsigned char *b){
    return (uint32_t)b[3]<<24 | (uint32_t)b[2]<<16 | (uint32_t)b[1]<<8 | b[0];
}
static int artwork(const unsigned char *b,unsigned n,int small){
    if(n<54 || memcmp(b,"BM",2) || little(b+10)!=54 || little(b+14)!=40 ||
       little(b+26)!=0x180001 || little(b+30))return 0;
    uint32_t w=little(b+18),h=little(b+22);
    return w && h && w<=1024 && h<=1024 && (!small || (w==200 && h==160)) &&
           n==54+((3*w+3)&~3u)*h;
}
#include "rom_catalog.h"
#ifdef AX7020_CPS_TV11
#include "cps_profiles.h"
#endif
#ifdef AX7020_CORE_PACKAGES
#include "../../../ax7z020_md/ps/md_rom_posix.h"
#endif
static int target(const struct rom_target *t,const char *name,char paths[3][256]){
    const char *dot=strrchr(name,'.');
    if(!dot || dot==name || dot-name>28 || !rom_target_accepts(t,dot))return -1;
    if(strchr(" .",name[0]) || strchr(" .",dot[-1]) || !strcasecmp(name,"diag.nes") ||
       !strcasecmp(name,"diagnostic.nes") || !strcasecmp(name,"savetest.nes") ||
       !strcasecmp(name,"gba_sram_smoke.gba") || !strcasecmp(name,"gba_diag_02cf8855.gba") ||
       !strcasecmp(name,"gba_test_bios_95e6.gba"))return -1;
    for(const char *p=name;p<dot;p++)
        if(!isalnum((unsigned char)*p) && !strchr(" ._()+-",*p))return -1;
    snprintf(paths[0],256,GAME_ROOT "/%s%s",t->games,name);
    for(int i=1;i<=2;i++)
        snprintf(paths[i],256,GAME_ROOT "/%s%s/%.*s.bmp",
                 i==2?"fpgaer-linux/art6/":"",t->art,(int)(dot-name),name);
    return 0;
}
static int verify_file(int fd,unsigned size,const unsigned char *hash,unsigned kind,int cancellable){
    unsigned char buf[65536],digest[32];
    fw_sha256 sha;
    fw_sha256_init(&sha);
    if(fsync(fd) || lseek(fd,0,SEEK_SET)<0)return -1;
    unsigned offset=0;
    while(offset<size){
        if(cancellable && atomic_load(&session.stop))return -1;
        unsigned chunk=size-offset;
        if(chunk>sizeof buf)chunk=sizeof buf;
        ssize_t n=read(fd,buf,chunk);
        if(n<=0)return -1;
        if(!offset && kind && (n<54 || !artwork(buf,size,kind==1)))return -2;
        fw_sha256_update(&sha,buf,n);offset+=(unsigned)n;
    }
    fw_sha256_finish(&sha,digest);
    return memcmp(hash,digest,32)?-1:0;
}
#include "firmware_update.inc"
/* LIST is read-only. Resolve each component from an already open parent,
 * never follow links or accept paths for uploads. */
static DIR *sd_directory(char *path){
    int fd=open(GAME_ROOT,O_RDONLY|O_CLOEXEC|O_DIRECTORY|O_NOFOLLOW);
    if(fd<0)return NULL;
    if(*path){
        char *part;
        while((part=strsep(&path,"/"))){
            if(!*part || *part=='.' || strchr(part,'\\')){
                close(fd);
                return NULL;
            }
            int child=openat(fd,part,O_RDONLY|O_CLOEXEC|O_DIRECTORY|O_NOFOLLOW);
            close(fd);
            if(child<0)return NULL;
            fd=child;
        }
    }
    DIR *dir=fdopendir(fd);
    if(!dir)close(fd);
    return dir;
}

static int send_bytes(int sock,const unsigned char *data,size_t left){
    while(left && !atomic_load(&session.stop)){
        ssize_t n=send(sock,data,left,MSG_NOSIGNAL);
        if(n<0 && errno==EINTR)continue;
        if(n<=0)return -1;
        data+=n;
        left-=n;
    }
    return left?-1:0;
}

static void sd_digest(const void *data,size_t n,unsigned char hash[32]){
    fw_sha256 sha;
    fw_sha256_init(&sha);
    fw_sha256_update(&sha,data,n);
    fw_sha256_finish(&sha,hash);
}

static const char *list_sd(int sock,const unsigned char *header,const unsigned char *tag){
    unsigned len=big(header+40);
    char path[1024];
    unsigned char proof[64],signature[32];
    if(len>=sizeof path || big(header+44) || big(header+48))return "BAD";
    if(reply(sock,tag,"READY") || receive_bytes(sock,(unsigned char *)path,len))return "TIMEOUT";
    sd_digest(path,len,proof);
    if(memcmp(proof,header+52,32))return "CHECK";
    if(memchr(path,0,len))return "PATH";
    path[len]=0;
    DIR *dir=sd_directory(path);
    if(!dir)return "PATH";
    /* Length, then {directory flag, big-endian size, name length, name}.
     * Authenticate the complete snapshot before the client displays it. */
    const unsigned cap=4u<<20;
    unsigned used=4,count=0;
    unsigned char *buf=malloc(cap+4);
    const char *status="IO";
    if(!buf)goto done;
    for(;;){
        if(atomic_load(&session.stop)){status="TIMEOUT";goto done;}
        errno=0;
        struct dirent64 *entry=readdir64(dir);
        if(!entry){
            if(errno)goto done;
            break;
        }
        const char *name=entry->d_name;
        if(*name=='.' || strchr(name,'\\'))continue;
        struct stat64 st;
        if(fstatat64(dirfd(dir),name,&st,AT_SYMLINK_NOFOLLOW)){
            if(errno==ENOENT)continue;
            goto done;
        }
        if(!S_ISREG(st.st_mode) && !S_ISDIR(st.st_mode))continue;
        unsigned n=strlen(name);
        if(n>255 || ++count>32768 || used+10+n>cap+4){status="LIMIT";goto done;}
        buf[used++]=S_ISDIR(st.st_mode)?1:0;
        uint64_t size=S_ISDIR(st.st_mode)?0:(uint64_t)st.st_size;
        put32(buf+used,(uint32_t)(size>>32));
        put32(buf+used+4,(uint32_t)size);
        used+=8;
        buf[used++]=(unsigned char)n;
        memcpy(buf+used,name,n);
        used+=n;
    }
    put32(buf,used-4);
    memcpy(proof,tag,32);
    sd_digest(buf,used,proof+32);
    mac(proof,sizeof proof,signature);
    if(!reply(sock,tag,"LIST") && !send_bytes(sock,buf,used) &&
       !send_bytes(sock,signature,sizeof signature))status="OK";
done:
    free(buf);
    closedir(dir);
    return status;
}

#ifdef AX7020_CORE_PACKAGES
static int catalog_row(unsigned slot,char row[192],int multi){
    struct rom_target t;
    if(rom_target_at(slot,&t))return -1;
    /* Existing catalog clients understand one extension per package. */
    if(t.mega_drive && !multi){t.extensions=".md";t.abi="linear-v1";}
    int n=snprintf(row,192,"%s\t%u\t%s\t%s\t%u\t%s",t.id,t.backend,t.title,t.extensions,t.limit,t.abi);
    return n>0 && n<192?n:-1;
}
static const char *list_cores(int sock,const unsigned char *tag,int multi){
    unsigned char buf[8192],proof[64],signature[32];
    unsigned used=9;
    memcpy(buf+4,"ZGC1\n",5);
    for(unsigned slot=1;slot<=package_count();slot++){
        char row[192];
        int n=catalog_row(slot,row,multi);
        if(n<0 || used+n+1>sizeof buf)return "LIMIT";
        memcpy(buf+used,row,n);
        used+=n;
        buf[used++]='\n';
    }
    put32(buf,used-4);
    memcpy(proof,tag,32);
    sd_digest(buf,used,proof+32);
    mac(proof,sizeof proof,signature);
    if(reply(sock,tag,"CORES") || send_bytes(sock,buf,used) ||
       send_bytes(sock,signature,sizeof signature))return "IO";
    return "OK";
}
static unsigned find_package(const unsigned char token[32]){
    for(unsigned i=AX7020_CORE_COUNT+1;i<=package_count();i++){
        unsigned char hash[32];
        char row[192];
        for(int multi=package_get(i)->mega_drive;multi>=0;multi--){
            int n=catalog_row(i,row,multi);
            if(n<0)return 0;
            sd_digest(row,n,hash);
            if(!memcmp(token,hash,32))return i;
        }
    }
    return 0;
}
#endif

/* Only board-generated per-target subdirectories are created. Reject
 * symlinks and non-directory components, including art6 and its parents. */
static int prepare_parent(const char *file){
    char path[256];
    if(strlen(file)>=sizeof path)return -1;
    strcpy(path,file);
    for(char *s=path+strlen(GAME_ROOT)+1;*s;s++){
        if(*s!='/')continue;
        *s=0;
        struct stat st;
        if((mkdir(path,0755) && errno!=EEXIST) || lstat(path,&st) || !S_ISDIR(st.st_mode))return -1;
        *s='/';
    }
    return 0;
}
#ifdef AX7020_CORE_PACKAGES
#include "package_import.inc"
#endif
static const char *store_game(int sock,const unsigned char *header,const unsigned char *tag){
    unsigned slot=header[4];
    if(memcmp(header,"ZGX1",4))return "BAD";
    if(slot==8)return list_sd(sock,header,tag);
    if(slot==7)return stage_firmware(sock,header,tag);
    if(!slot)return "OK";
    const unsigned char *rom_hash=header+52;
#ifdef AX7020_CORE_PACKAGES
    unsigned char route[64],digest[32];
    if(slot==10)return list_cores(sock,tag,!memcmp(header+8,"ZGC1-MULTI",10));
    if(slot>=12 && slot<=14)return store_package(sock,header,tag);
    if(slot==11){
        /* Header authenticates both the exact catalog row and the ROM hash. */
        if(reply(sock,tag,"TARGET") || receive_bytes(sock,route,sizeof route))return "TIMEOUT";
        sd_digest(route,sizeof route,digest);
        if(memcmp(digest,header+52,32))return "CHECK";
        slot=find_package(route);
        if(!slot)return "STALE";
        rom_hash=route+32;
    }else
#endif
    {
        if(slot>9)return "BAD";
        if(slot==9)slot=7;
        if(slot>AX7020_CORE_COUNT)return "BAD";
    }
    char name[33]={0},paths[3][256],temp[3][256]={{0}};
    memcpy(name,header+8,32);
#ifdef AX7020_SEGA_SLOTS
    /* Older senders use the SMS wire ID for all three cartridge types. */
    if(slot==5){
        int mode=sega_media_mode(name);
        if(mode==SEGA_GG)slot=MENU_GG_SLOT;
        if(mode==SEGA_SG1000)slot=MENU_SG_SLOT;
    }
#endif
    struct rom_target t;
    if(rom_target_at(slot,&t))return "BAD";
#ifdef AX7020_SEGA_SHARED
    if(slot==5)sega_paths(&t,sega_media_mode(name));
#endif
    unsigned core=t.backend;
    if(target(&t,name,paths))return "BAD";
    unsigned sizes[]={big(header+40),big(header+44),big(header+48)};
    if(!sizes[0] || sizes[0]>t.limit || sizes[1]!=96054 ||
       sizes[2]<58 || sizes[2]>3*1024*1024+54)return "BAD";
    if(t.package || core==7 || core==5){
        for(unsigned i=0;i<3;i++)if(prepare_parent(paths[i]))return "IO";
    }
#ifdef AX7020_CPS_TV11
    if(t.cps && !cps_profile_find(t.cps,sizes[0],rom_hash))return "UNSUPPORTED";
#endif
    if(core==6 && !import_neo_allowed(name,sizes[0],header+52))return "NEO";
    for(int i=0;i<3;i++){
        struct stat st;
        if(!lstat(paths[i],&st))return "EXISTS";
        if(errno!=ENOENT)return "IO";
    }
    struct statvfs fs;
    uint64_t total=sizes[0]+sizes[1]+sizes[2],received=0;
    if(statvfs(GAME_ROOT,&fs))return "IO";
    if((uint64_t)fs.f_bavail*fs.f_frsize<total+1048576)return "SPACE";
    if(reply(sock,tag,"READY"))return "IO";
    const char *result="IO";
    int fd=-1,installed=0;
    for(int i=0;i<3;i++){
        char tmp[256]=GAME_ROOT "/fpgaer-linux/.incoming-XXXXXX";
        /* Keep the validated cartridge suffix for the pre-commit media check. */
        if(core==5 && i==0){
            const char *ext=strrchr(name,'.');
            if(!ext || strlen(tmp)+strlen(ext)>=sizeof tmp)goto finish;
            strcat(tmp,ext);
            fd=mkstemps(tmp,(int)strlen(ext));
        }else fd=mkstemp(tmp);
        if(fd<0)goto finish;
        strcpy(temp[i],tmp);
        unsigned char buf[65536];
        unsigned left=sizes[i];
        while(left){
            unsigned n=left>sizeof buf?sizeof buf:left;
            if(receive_bytes(sock,buf,n)){result="TIMEOUT";goto finish;}
            if(write(fd,buf,n)!=(ssize_t)n)goto finish;
            left-=n;received+=n;
            atomic_store(&session.progress,1+received*98/total);
        }
        int rc=verify_file(fd,sizes[i],i?header+52+i*32:rom_hash,i,1);
        if(rc){result=rc==-2?"IMAGE":"CHECK";goto finish;}
        int err=close(fd);fd=-1;
        if(err)goto finish;
    }
#ifdef AX7020_CORE_PACKAGES
    if(t.mega_drive && !md_supported_profile(AT_FDCWD,temp[0],t.md_v8)){result="UNSUPPORTED";goto finish;}
#endif
    if(!t.linear && !core_compat_supported(core,temp[0])){result="UNSUPPORTED";goto finish;}
    if(atomic_load(&session.stop)){result="TIMEOUT";goto finish;}
    /* Commit the ROM last so an incomplete transfer cannot enter the game list. */
    for(int i=2;i>=0;i--){
        if(renameat2(AT_FDCWD,temp[i],AT_FDCWD,paths[i],RENAME_NOREPLACE)){
            if(errno==EEXIST)result="EXISTS";
            goto finish;
        }
        temp[i][0]=0;installed|=1<<i;
    }
    atomic_fetch_or(&session.changed,1u<<(slot-1));
    atomic_fetch_add(&session.count,1);
    printf("GAME_IMPORT core=%u name=%s bytes=%u\n",core,name,sizes[0]);
    result="OK";
finish:
    if(fd>=0)close(fd);
    for(int i=0;i<3;i++){
        if(temp[i][0])unlink(temp[i]);
        if(installed!=7 && (installed&(1<<i)))unlink(paths[i]);
    }
    int mount=open(GAME_ROOT,O_RDONLY|O_DIRECTORY|O_CLOEXEC);
    if(mount>=0){if(syncfs(mount))result="IO";close(mount);}
    else result="IO";
    return result;
}

static void *serve(void *arg){
    (void)arg;
    unsigned failures=0;
    time_t last=time(NULL);
    while(!atomic_load(&session.stop) && !atomic_load(&pending_version) && time(NULL)-last<600 && failures<5){
        struct pollfd p={session.listener,POLLIN,0};
        if(poll(&p,1,150)<=0)continue;
        int s=accept4(session.listener,NULL,NULL,SOCK_CLOEXEC);
        if(s<0)continue;
        struct timeval timeout={5,0};
        setsockopt(s,SOL_SOCKET,SO_RCVTIMEO,&timeout,sizeof timeout);
        setsockopt(s,SOL_SOCKET,SO_SNDTIMEO,&timeout,sizeof timeout);
        unsigned char data[180]={'Z','G','X','1'},tag[32],expected[32];
        if(getrandom(data+4,28,0)==28 && send(s,data,32,MSG_NOSIGNAL)==32 &&
           !receive_bytes(s,data+32,148) && !receive_bytes(s,tag,32)){
            mac(data,sizeof data,expected);
            unsigned diff=0;
            for(int i=0;i<32;i++)diff|=tag[i]^expected[i];
            if(diff){
                failures++;
                const char err[16]="AUTH";
                (void)send(s,err,sizeof err,MSG_NOSIGNAL);
            }else{
                failures=0;
                const char *msg=store_game(s,data+32,tag);
                reply(s,tag,msg);
                atomic_store(&session.progress,0);
                last=time(NULL);
            }
        }
        close(s);
    }
    close(session.listener);
    atomic_store(&session.active,0);
    return NULL;
}

static int start_server(void){
    uint64_t secret;
    if(getrandom(&secret,sizeof secret,0)!=sizeof secret)return -1;
    snprintf(session.code,sizeof session.code,"%010llu",(unsigned long long)(secret%10000000000ull));
    int fd=socket(AF_INET,SOCK_STREAM|SOCK_CLOEXEC,0);
    if(fd<0)return -1;
    int yes=1;
    setsockopt(fd,SOL_SOCKET,SO_REUSEADDR,&yes,sizeof yes);
    struct ifreq nic={0};
    strcpy(nic.ifr_name,"eth0");
    if(ioctl(fd,SIOCGIFADDR,&nic))goto fail;
    struct sockaddr_in addr;
    memcpy(&addr,&nic.ifr_addr,sizeof addr);
    addr.sin_port=htons(PORT);
    if(!inet_ntop(AF_INET,&addr.sin_addr,session.ip,sizeof session.ip) ||
       bind(fd,(struct sockaddr *)&addr,sizeof addr) || listen(fd,2))goto fail;
    session.listener=fd;
    atomic_store(&session.stop,0);
    atomic_store(&session.changed,0);
    atomic_store(&session.count,0);
    atomic_store(&session.progress,0);
    atomic_store(&session.active,1);
    if(!pthread_create(&session.thread,NULL,serve,NULL))return 0;
    atomic_store(&session.active,0);
fail:
    close(fd);
    return -1;
}

unsigned game_import_changes(void){return atomic_load(&session.changed);}
int game_import_poll(unsigned home,unsigned buttons,uint32_t *pixels){
    static int open_mode,held,pending,confirm_held;
    static unsigned confirmation;
    static time_t staged;
    int confirm=(buttons&1) && !confirm_held;
    confirm_held=!!(buttons&1);
    static unsigned shown,done;
    int edge=(buttons&2) && !held;
    held=!!(buttons&2);
    if(confirmation){
        if(!edge && !confirm && time(NULL)-staged<300)return 1;
        unsigned v=confirmation;
        confirmation=0;
        if(confirm && !edge){
            if(!arm_trial(v)){
                puts("FZ_UPDATE_ARMED");
                fflush(stdout);
                sync();
                reboot(RB_AUTOBOOT);
            }
            unlink(pending_file);
            return -2;
        }
        unlink(pending_file);
        return game_import_changes()?3:2;
    }
    if(!open_mode){
        if(!home || (!edge && !pending))return 0;
        if(pending && edge){pending=0;return 2;}
        if(home==2){
            if(pending)return 1;
            pending=1;
            tv_import_screen(pixels,"","",0,0,installed_version);
            return GAME_IMPORT_REDRAW;
        }
        pending=0;
        if(start_server())return -1;
        open_mode=1;shown=done=~0u;
    }else if(edge || !atomic_load(&session.active)){
        atomic_store(&session.stop,1);
        pthread_join(session.thread,NULL);
        open_mode=0;
        unsigned version=atomic_exchange(&pending_version,0);
        if(version){
            if(edge)unlink(pending_file);
            else{
                staged=time(NULL);
                confirmation=version;
                tv_update_screen(pixels,installed_version,version);
                return GAME_IMPORT_REDRAW;
            }
        }
        return game_import_changes()?3:2;
    }
    unsigned progress=atomic_load(&session.progress),count=atomic_load(&session.count);
    if(progress==shown && count==done)return 1;
    shown=progress;done=count;
    tv_import_screen(pixels,session.ip,session.code,progress,count,installed_version);
    return GAME_IMPORT_REDRAW;
}
