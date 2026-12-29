/* Included in game_import.c. The network never supplies commands or paths. */
#include "release_key.h"
#include "optional/monocypher-ed25519.h"
#include <sys/mount.h>
#include <sys/reboot.h>

#define FZ_ARGS "console=ttyPS0,115200 rdinit=/tmp/fpgaer_sd_init rw earlycon net.ifnames=0 mem=768M"

static atomic_uint pending_version;
static char current_slot;
static unsigned installed_version;
static unsigned char pending_hash[32];
static unsigned pending_size;
static char pending_file[256];

static int durable_file(const char *name,const void *data,size_t size){
    int fd=open(name,O_WRONLY|O_NOFOLLOW|O_CREAT|O_EXCL|O_CLOEXEC,0600);
    if(fd<0)return -1;
    int ok=write(fd,data,size)==(ssize_t)size && !fsync(fd);
    if(close(fd) || !ok){unlink(name);return -1;}
    return 0;
}

void firmware_booted(void){
    char args[2048];
    FILE *f=fopen("/proc/cmdline","r");
    if(!f)return;
    char *line=fgets(args,sizeof args,f);
    fclose(f);
    if(!line)return;
    char *field=strstr(args," fz.slot=");
    char bank;
    unsigned version,marker;
    if(!field || sscanf(field," fz.slot=%c fz.version=%u",&bank,&version)!=2 ||
       (bank!='a' && bank!='b') || !version)return;
    installed_version=version;current_slot=bank;
    printf("FZ_RUNNING bank=%c version=%u\n",bank,version);
    field=strstr(args," fz.trial=");
    if(field && sscanf(field," fz.trial=%8x",&marker)==1){
        char good[96],attempt[96];
        snprintf(good,sizeof good,GAME_ROOT "/%08x.ok",marker);
        snprintf(attempt,sizeof attempt,GAME_ROOT "/%08x.try",marker);
        if(!access(attempt,F_OK) && !durable_file(good,"PASS",4)){
            sync();
            printf("FZ_CONFIRMED bank=%c version=%u\n",bank,version);
        }else if(access(good,F_OK))puts("FZ_CONFIRM_FAILED");
    }
}
static const char *stage_firmware(int s,const unsigned char *header,const unsigned char *tag){
    unsigned bytes=big(header+44);
    if(!installed_version || big(header+40)!=128 || big(header+48) ||
       bytes<(8u<<20) || bytes>(128u<<20))return "FWFORMAT";
    struct statvfs fs;
    if(statvfs(GAME_ROOT,&fs) || (uint64_t)fs.f_bavail*fs.f_frsize<bytes+2097152u)return "SPACE";
    if(reply(s,tag,"READY"))return "IO";
    unsigned char manifest[128];
    if(receive_bytes(s,manifest,128))return "TIMEOUT";
    unsigned char sum[32];
    fw_sha256 digest;
    fw_sha256_init(&digest);
    fw_sha256_update(&digest,manifest,128);
    fw_sha256_finish(&digest,sum);
    if(memcmp(sum,header+52,32))return "CHECK";
    unsigned version=big(manifest+24);
    if(memcmp(manifest,"FZFW0001",8) || memcmp(manifest+8,"AX7020-6CORE\0\0\0",16) ||
       big(manifest+28)!=bytes || memcmp(manifest+32,header+84,32) ||
       crypto_ed25519_check(manifest+64,release_key,manifest,64))return "SIGNATURE";
    if(version<=installed_version || version>0x7fffffffu)return "VERSION";
    if(reply(s,tag,"SIGNED"))return "IO";
    strcpy(pending_file,GAME_ROOT "/fpgaer-linux/.fit-XXXXXX");
    int fd=mkstemp(pending_file);
    if(fd<0)return "IO";
    const char *status="IO";
    unsigned char buf[65536];
    for(unsigned pos=0;pos<bytes;){
        unsigned n=bytes-pos;
        if(n>sizeof buf)n=sizeof buf;
        if(receive_bytes(s,buf,n)){status="TIMEOUT";goto failed;}
        if(!pos && (big(buf)!=0xd00dfeed || big(buf+4)>bytes)){status="FWFORMAT";goto failed;}
        if(write(fd,buf,n)!=(ssize_t)n)goto failed;
        pos+=n;
        atomic_store(&session.progress,1+pos*97ull/bytes);
    }
    atomic_store(&session.progress,99);
    memcpy(pending_hash,manifest+32,32);
    pending_size=bytes;
    if(verify_file(fd,bytes,pending_hash,0,1)){status="CHECK";goto failed;}
    if(close(fd)){unlink(pending_file);return "IO";}
    atomic_store(&pending_version,version);
    return "OK";
failed:
    close(fd);unlink(pending_file);
    return status;
}

static uint32_t boot_crc(const unsigned char *p,size_t n){
    uint32_t crc=~0u;
    while(n--){
        crc^=*p++;
        for(int j=0;j<8;j++)crc=(crc>>1)^((crc&1)?0xedb88320u:0);
    }
    return ~crc;
}
static void put32(unsigned char *p,uint32_t v){
    v=htonl(v);memcpy(p,&v,4);
}
/* This board loads boot.scr at 0x03000000. The first trial creates a
 * four-byte attempt marker. A reboot without confirmation selects the old slot. */
static int arm_trial(unsigned version){
    unsigned marker;
    if(getrandom(&marker,4,0)!=4)return -1;
    char good[96],attempt[96],image[96],active[96];
    snprintf(good,sizeof good,GAME_ROOT "/%08x.ok",marker);
    snprintf(attempt,sizeof attempt,GAME_ROOT "/%08x.try",marker);
    if(!access(good,F_OK) || !access(attempt,F_OK))return -1;
    char next=current_slot=='a'?'b':'a';
    snprintf(image,sizeof image,GAME_ROOT "/fz%c.ub",next);
    snprintf(active,sizeof active,GAME_ROOT "/fz%c.ub",current_slot);
    if(access(active,R_OK))return -1;
    int fd=open(pending_file,O_RDWR|O_NOFOLLOW|O_CLOEXEC);
    if(fd<0)return -1;
    int valid=!verify_file(fd,pending_size,pending_hash,0,0);
    close(fd);
    if(!valid)return -1;
    unsigned char packet[2048]={0};
    const char *fmt=
      "echo FPGAER_NETWORK_%u\n"
      "setenv fz_go 0\n"
      "if fatload mmc 0:1 0x01000000 %08x.ok; then\n"
      " setenv fz_go 1\n"
      "else\n"
      " if fatload mmc 0:1 0x01000000 %08x.try; then\n"
      "  echo FPGAER_UNCONFIRMED\n"
      " else\n"
      "  if fatwrite mmc 0:1 0x03000000 %08x.try 4; then\n"
      "   setenv fz_go 1\n"
      "  fi\n"
      " fi\n"
      "fi\n"
      "if test \"${fz_go}\" = \"1\"; then\n"
      " setenv bootargs '" FZ_ARGS " fz.slot=%c fz.version=%u fz.trial=%08x'\n"
      " if fatload mmc 0:1 0x10000000 fz%c.ub; then\n"
      "  bootm 0x10000000\n"
      " fi\n"
      "fi\n"
      "echo FPGAER_ROLLBACK\n"
      "setenv bootargs '" FZ_ARGS " fz.slot=%c fz.version=%u'\n"
      "if fatload mmc 0:1 0x10000000 fz%c.ub; then\n"
      " bootm 0x10000000\n"
      "fi\n";
    int n=snprintf((char *)packet+72,sizeof packet-72,fmt,version,marker,marker,marker,
                   next,version,marker,next,current_slot,installed_version,current_slot);
    if(n<=0 || n>=(int)sizeof packet-72)return -1;
    /* Legacy U-Boot script header and single-component length table. */
    put32(packet,0x27051956);
    put32(packet+8,(uint32_t)time(NULL));
    put32(packet+12,8+n);
    packet[28]=5;packet[29]=2;packet[30]=6;
    memcpy(packet+32,"FPGAer Network",14);
    put32(packet+64,n);
    put32(packet+24,boot_crc(packet+64,8+n));
    put32(packet+4,boot_crc(packet,64));
    char tmp[128];
    snprintf(tmp,sizeof tmp,GAME_ROOT "/fpgaer-linux/boot-%08x.tmp",marker);
    if(durable_file(tmp,packet,72+n))return -1;
    if(rename(pending_file,image)){unlink(tmp);return -1;}
    sync();
    if(rename(tmp,GAME_ROOT "/boot.scr")){unlink(tmp);return -1;}
    sync();
    return 0;
}
