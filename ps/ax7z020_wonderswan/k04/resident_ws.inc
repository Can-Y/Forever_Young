/* Included by the TV11 backend after sms_idle and sms_cmd. */
#include "../../../ax7z020_wonderswan/ps/ws_save.h"
#ifndef WS_BOOT_DIR
#define WS_BOOT_DIR "/tmp/k04/bios/WS"
#endif
#ifndef WS_SAVE_DIR
#define WS_SAVE_DIR "/tmp/k04-ws-saves"
#endif
static ws_save_state ws_session;
static uint32_t ws_epoch;

static int ws_owned(void *ctx){
 struct app *a=ctx;
 return sms_idle(a) && sms.stamp[4]==0x41553911u;
}
static int ws_uncached_sync(void *ctx,void *dest,size_t size){
 struct app *a=ctx;
 uint8_t *base=(uint8_t *)a->rom;
 if(!ws_owned(a) || !size ||
    !((dest==base && size<=ROM_V1_MAX) ||
      (dest==base+WS_SAVE_OFFSET && size<=524288)))return -1;
 __sync_synchronize();
 return ws_owned(a)?0:-1;
}
static ws_lease ws_current_lease(struct app *a){
 return (ws_lease){a,ws_owned,ws_uncached_sync,&sms.mb,a->rom,0x02000000,WS_ROM_BASE};
}
static int ws_load_resident(struct app *a,const struct core_package *p,const char *name){
 if(!package_is_ws(p) || !p->stamp || a->rom==MAP_FAILED || !ws_owned(a) ||
    ws_session.loaded || !package_extension_matches(p,strrchr(name,'.')))return -1;
 int dir=open(p->rom,O_NOFOLLOW|O_DIRECTORY|O_RDONLY|O_CLOEXEC);
 if(dir<0)return -1;
 const int diagnostic=!strcmp(name,"Diagnostic Mono.ws") || !strcmp(name,"Diagnostic Color.wsc");
 int bios=open(diagnostic?"/mnt/sd/v22/check/WS":WS_BOOT_DIR,O_NOFOLLOW|O_DIRECTORY|O_RDONLY|O_CLOEXEC);
 if(bios<0){close(dir);return -1;}
 ws_lease l=ws_current_lease(a);
 ws_cart_info info;
 int rc=ws_stage_info_at(&l,dir,name,bios,WS_AUTO,WS_60,&info);
 close(bios);close(dir);
 if(rc)return sms.mb.quarantined || !ws_owned(a)?-2:-1;
 if(ws_restore(&ws_session,&l,&info,WS_SAVE_DIR)){
   /* Cancel the armed image. Capture has not yet been started. */
   if(!ws_owned(a) || sms_cmd(2,0,0,NULL))return -2;
   return -1;
 }
 ws_epoch=sms.epoch+1u;
 if(!ws_epoch)ws_epoch=1;
 sms.mode=0;sms.backend.mega_drive=0;sms.video=(sms_linux_video){0};
 printf("K04_STAGE color=%u rom=%u sram=%u stamp=%08x\n",info.color,info.bytes,info.sram,p->stamp);
 return 0;
}
static int ws_finish_resident(struct app *a){
 if(!ws_session.loaded)return 0;
 ws_lease l=ws_current_lease(a);
 if(sms.epoch!=ws_epoch || !sms_retired(a) || !package_is_ws(package_get(package_active())) ||
    ws_commit(&ws_session,&l,WS_SAVE_DIR))return -2;
 printf("K04_RETIRED epoch=%u sram=%u\n",ws_epoch,ws_session.length);
 return 0;
}
