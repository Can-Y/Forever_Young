/* K05 RAM candidate. Call only from the leased TV11 SMS process.
 * BIOS and save root are private RAM. No access to an installed save tree. */
#include "ngp_store.h"
#include "fw_sha256.h"
#ifndef K05_ROOT
#define K05_ROOT "/mnt/sd/v22/bios/NGP"
#endif
static struct {
 ngp_store store;
 unsigned char *rom,*work;
 char path[192];
 unsigned model;
} k05;
static void k05_release(void){
 free(k05.rom);free(k05.work);memset(&k05,0,sizeof k05);
}
static void k05_hash(const unsigned char *data,size_t size,uint8_t digest[32]){
 fw_sha256 hash;fw_sha256_init(&hash);fw_sha256_update(&hash,data,size);fw_sha256_finish(&hash,digest);
}
static void k05_hex(char dest[65],const uint8_t src[32]){
 for(unsigned i=0;i<32;i++)snprintf(dest+2*i,3,"%02x",src[i]);
}
static unsigned char *k05_file(const char *folder,const char *name,int bios,uint32_t *length){
 if(!name||!*name||strpbrk(name,"/\\:"))return NULL;
 int dir=open(folder,O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
 if(dir<0)return NULL;
 int fd=openat(dir,name,O_RDONLY|O_NONBLOCK|O_NOFOLLOW|O_CLOEXEC);
 close(dir);
 if(fd<0)return NULL;
 struct stat64 st;
 if(fstat64(fd,&st)||!S_ISREG(st.st_mode)|| (bios?st.st_size!=65536:
   (st.st_size!=524288&&st.st_size!=1048576&&st.st_size!=2097152&&st.st_size!=4194304))){
   close(fd);return NULL;
 }
 size_t n=(size_t)st.st_size,used=0;
 unsigned char *data=malloc(n);
 while(data && used<n){
   ssize_t got=read(fd,data+used,n-used);
   if(got<0&&errno==EINTR)continue;
   if(got<=0)break;
   used+=(size_t)got;
 }
 close(fd);
 if(used!=n){free(data);return NULL;}
 *length=(uint32_t)n;return data;
}
static int k05_admit(struct app *a,unsigned model){
 uint32_t id=sms_rd(a,SM),abi=sms_rd(a,SM+4);
 uint32_t expected=model==18?0x4e475020u:0x4e475043u;
 uint32_t tag=model==18?0x4b051201u:0x4b051301u;
 if(!sms_valid(a)||id!=expected||abi!=0x4e470001u||*sms.stamp!=tag||
    sms.stamp[4]!=(0x41553900u|model))return -2;
 printf("K05_ADMIT au=%u stamp=%08x id=%08x abi=%08x\n",model,tag,id,abi);
 return 0;
}
static int k05_stage(struct app *a,const char *name,unsigned model){
 const char *extension=strrchr(name,'.');
 if(!extension || (model==18 ? strcasecmp(extension,".ngp") :
    (strcasecmp(extension,".ngc") && strcasecmp(extension,".ngpc"))))return -1;
 if(!sms_idle(a)||k05_admit(a,model))return -2;
 k05_release();
 uint32_t n=0,status=0;
 unsigned char *bios=k05_file(K05_ROOT,model==18?"ngp.bin":"ngpc.bin",1,&n);
 if(!bios)return -1;
 uint8_t hash[32];char hex[65];k05_hash(bios,n,hash);k05_hex(hex,hash);
 const char *expected=model==18?"0293555b21c4fac516d25199df7809b26beeae150e1d4504a050db32264a6ad7":
      "8fb845a2f71514cec20728e2f0fecfade69444f8d50898b92c2259f1ba63e10d";
 int rc=-1;
 if(strcmp(hex,expected))goto done;
 k05.rom=k05_file(package_rom_dir(5,""),name,0,&n);
 if(!k05.rom)goto done;
 uint32_t pc=k05.rom[28]|(k05.rom[29]<<8)|(k05.rom[30]<<16);
 if(!((pc>=0x200000 && pc<0x400000)||(n==4194304 && pc>=0x800000 && pc<0xa00000)))goto done;
 if(model==18 && k05.rom[35]==0x10)goto done;
 k05.model=model;k05.store.bytes=n;k05.store.original=k05.rom;
 k05_hash(k05.rom,n,k05.store.sha256);k05_hex(hex,k05.store.sha256);
 int len=snprintf(k05.path,sizeof k05.path,"%s/%u-%s.ngpsav","/mnt/sd/v22/saves/NGP",model,hex);
 if(len<0 || (size_t)len>=sizeof k05.path)goto done;
 k05.store.path=k05.path;
 k05.work=malloc(n);
 if(!k05.work || ngp_restore(&k05.store,k05.work))goto done;
 rc=-2;
 if(!sms_idle(a)||sms_cmd(1,0,0,&status)||status!=1)goto done;
 uint8_t *dst=(uint8_t *)a->rom;
 memcpy(dst,bios,65536);memcpy(dst+65536,k05.work,n);
 __sync_synchronize();
 if(!sms_idle(a)||memcmp(dst,bios,65536)||memcmp(dst+65536,k05.work,n)||
    sms_cmd(3,0x08000000u,n+65536,NULL)||sms_cmd(4,0,0,NULL)||
    sms_cmd(1,0,0,&status)||status!=11)goto done;
 printf("K05_STAGE au=%u bytes=%u pc=%06x sha=%s DDR=OK\n",model,n,pc,hex);
 rc=0;
done:
 free(bios);
 if(rc)k05_release();
 return rc;
}
static int k05_input(uint32_t pad){
 unsigned value=(pad&15)|((pad&16)<<3)|((pad&32)<<1)|((pad&64)>>1)|((pad&128)>>3);
 return sms_cmd(16,0,value,NULL);
}
/* Hold the CPU until serviced STOP. A failed commit must never be ACKed. */
static int k05_freeze_save(struct app *a){
 unsigned st,lo,hi;
 if(!k05.rom||!sms_normal(a)||k05.model!=package_ngp()||sms_cmd(1,0,0,&st)||
    (st&127)!=14||(!(st&128)&&sms_cmd(6,0,0,NULL))||
    sms_cmd(1,0,0,&st)||(st&255)!=142||sms_cmd(32,0,0,&lo)||sms_cmd(33,0,0,&hi))return -2;
 uint64_t dirty=((uint64_t)hi<<32)|lo;
 if(dirty){
   if(!sms_normal(a)||!(sms_rd(a,SC+8)&4))return -2;
   __sync_synchronize();
   memcpy(k05.work,(uint8_t *)a->rom+65536,k05.store.bytes);
   __sync_synchronize();
   if(!sms_normal(a))return -2;
   uint8_t before[32],after[32];k05_hash(k05.work,k05.store.bytes,before);
   if(ngp_commit(&k05.store,k05.work,k05.store.bytes,dirty)||ngp_restore(&k05.store,k05.work))return -2;
   k05_hash(k05.work,k05.store.bytes,after);
   if(memcmp(before,after,32)||!sms_normal(a)||sms_cmd(8,0,0,NULL))return -2;
 }
 if(sms_cmd(1,0,0,&st)||st!=142)return -2;
 printf("K05_SAVED au=%u dirty=%08x%08x held=1\n",k05.model,hi,lo);
 return 0;
}
