/* One instance per leased resident child. Candidate 14 only. */
#include "sms_linux_stop.h"
#include "rom_catalog.h"
#include "sms_linux_recover.h"
#include "sms_stage_posix.h"
#include "sms_mailbox_client.h"
#include "../../../ax7z020_md/ps/md_session.h"
enum { SM=0x43c20000, SC=0x43c30000, SDMA=0x43010000, DISP=0x43000000 };
static struct {
 volatile uint32_t *stamp;
 unsigned char *frames;
 sms_mailbox_client mb;
 sms_capture_backend backend;
 sms_linux_video video;
 sms_linux_stop stop;
 uint32_t epoch,pad;
 int enabled,held,live,burst,mode;
 uint64_t deadline;
} sms;
#ifdef AX7020_CPS_TV11
#define SMS_MAP_BYTES 0x200000
#define SMS_WINDOW_BYTES ((package_cps()||package_ngp()||k02_psx())?0x200000:0x80000)
#else
#define SMS_MAP_BYTES 0x80000
#define SMS_WINDOW_BYTES 0x80000
#endif
static void sms_setup(struct app *a,struct threecore_switch_linux *s)
{
 (void)a;(void)s;
#ifdef AX7020_SMS_IMAGE
 static const uint8_t digest[32]=AX7020_SMS_IMAGE;
 s->target[5].source_dir="/cores";s->target[5].source_name="sms.bin";
 s->target[5].firmware_name="fc-sms.bin";
 memcpy(s->target[5].sha256,digest,32);
 if(reserved_ddr_check(RESERVED_ROOT)||access("/cores/sms.bin",R_OK))return;
 sms.frames=map_region(a->memfd,FRAME0,SMS_MAP_BYTES);
 sms.stamp=map_region(a->memfd,FPGA_VERSION_PHYS,4096);
 sms.enabled=sms.frames!=MAP_FAILED&&sms.stamp!=MAP_FAILED;
#endif
}
static int sms_ready(void *ctx){
 struct app *a=ctx;
 return sms.enabled&&!a->failed&&!a->sw.adapter.quarantined;
}
#ifndef IO36_SMS_STAMP
#define IO36_SMS_STAMP 0x6e351b20
#endif
static int sms_valid(void *ctx){
 return sms_ready(ctx)&&(sms.burst||switch_lease(ctx))&&*sms.stamp==package_stamp(5,IO36_SMS_STAMP);
}
static int sms_owner(void *ctx,uint32_t *e){*e=sms.epoch;return sms_valid(ctx);}
static volatile uint32_t *sms_reg(struct app *a,uint32_t addr){
 volatile uint8_t *p;
 switch(addr&~255u){
 case SM:p=a->identity;break;
 case SC:p=a->cap_map;break;
 case SDMA:p=a->cap_dma;break;
 case DISP:p=a->dma;break;
 default:return NULL;
 }
 return (volatile uint32_t *)(p+(addr&255));
}
static uint32_t sms_rd(void *ctx,uint32_t addr){
 volatile uint32_t *p=sms_reg(ctx,addr);
 if(!p||!sms_valid(ctx))return ~0u;
 __sync_synchronize();uint32_t x=*p;__sync_synchronize();return x;
}
static void sms_wr(void *ctx,uint32_t addr,uint32_t x){
 volatile uint32_t *p=sms_reg(ctx,addr);
 if(!p||!sms_valid(ctx))return;
 __sync_synchronize();*p=x;__sync_synchronize();
}
static int sms_mr(void *ctx,uint32_t addr,uint32_t *v){
 *v=sms_rd(ctx,addr);return sms_valid(ctx)?0:-1;
}
static int sms_mw(void *ctx,uint32_t addr,uint32_t v){
 sms_wr(ctx,addr,v);return sms_valid(ctx)?0:-1;
}
static int sms_cmd(unsigned op,unsigned addr,unsigned data,unsigned *result){
 unsigned x;
 int rc=sms_mailbox_command(&sms.mb,op,addr,data,(package_ngp()||op==3)?15:op==7?1:0,&x);
 if(rc)printf("SMS_CMD_FAIL op=%u rc=%d\n",op,rc);
 if(result)*result=x;
 return rc;
}
static void sms_report(struct app *a,const char *tag){
 unsigned phase=sms_rd(a,SC+20),f=sms_rd(a,SC+16);
 printf("SMS_%s phase=%x cap=%x taps=%x diag=%x fence=%x mb=%x/%x",tag,phase,
 sms_rd(a,SC+4),sms_rd(a,SC+8),sms_rd(a,SC+12),f,sms_rd(a,SM+48),sms_rd(a,SM+56));
 if(!(phase&0x427)&&!f)printf(" wr=%x/%x rd=%x/%x",sms_rd(a,SDMA+48),sms_rd(a,SDMA+52),sms_rd(a,DISP),sms_rd(a,DISP+4));
 puts("");fflush(stdout);
}
static int sms_normal(void *a){
 return sms_valid(a)&&!(sms_rd(a,SC+20)&0x427)&&(sms_rd(a,SM+56)&11)==8&&!(sms_rd(a,SC+8)&10);
}
static int sms_held(void *a){return sms.held&&sms_normal(a)&&(sms_rd(a,SC+8)&4);}
static int sms_idle(void *a){
 return sms_held(a)&&!sms_rd(a,SC+16)&&!sms_rd(a,SC+4)&&
   !(sms_rd(a,SDMA+48)&5)&&(sms_rd(a,SDMA+52)&0xff1)==1;
}
static int sms_retired(void *a){
 return sms_idle(a)&&sms_rd(a,SC+8)==5&&!(sms_rd(a,DISP)&5)&&
   (sms_rd(a,DISP+4)&0xff1)==1&&!(sms_rd(a,SM+48)&15);
}
static int sms_list_valid(struct app *a){return !sms.live&&sms_idle(a);}
static int sms_leave(struct app *a){
 if(!sms_list_valid(a))return -2;
 sms_wr(a,DISP,sms_rd(a,DISP)&~1u);
 unsigned n=0;
 for(unsigned i=0;i<10000;i++){
  if(!sms_normal(a))return -2;
  n=sms_retired(a)?n+1:0;
  if(n==16){sms_report(a,"LIST_DRAINED");return 0;}
  usleep(50);
 }
 return -2;
}
static int sms_discard_empty(void *a,uint32_t frame){
 return !frame&&sms_normal(a)&&sms_rd(a,SC+16)==7&&sms_rd(a,SC+12)==21&&
    (sms_rd(a,SC+4)&4)?1:-1;
}
#ifdef AX7020_CPS_TV11
#include "resident_cps.inc"
#include "resident_ngp.inc"
#endif
static int sms_startup(struct app *a){
 sms_mailbox_io io={a,sms_mr,sms_mw};
 sms.backend=(sms_capture_backend){.io={a,sms_rd,sms_wr,SDMA},.capture_regs=SC,
 .mailbox_regs=SM,.window_begin=FRAME0,.window_end=FRAME0+SMS_WINDOW_BYTES,
#ifdef AX7020_CPS_TV11
 .cps=package_ngp()?package_ngp():package_cps(),.psx=k02_psx(),
#endif
 .publish_ctx=a,.discard=sms_discard_empty};
 if(sms_mailbox_init(&sms.mb,&io,SM,200000))return -2;
 sms.held=0;
 if(sms_rd(a,SC+4)&4){
  sms_capture_stop_ops ops;sms_capture_stop st;
  if(sms_capture_backend_stop_ops(&sms.backend,&ops)||sms_capture_stop_init(&st,&ops,10000))return -2;
  int rc;
  while((rc=sms_capture_stop_step(&st))==0)usleep(50);
  if(rc<0)return -2;
 }
 unsigned status=0;
 for(int i=0;i<1000;i++){
  if(sms_cmd(1,0,0,&status)||(status&0x70))return -2;
  if((status&7)==(SMS_WINDOW_BYTES==0x200000?1u:5u)){sms.held=1;break;}
  usleep(100);
 }
 printf("SMS_STATUS %x\n",status);
 return sms_idle(a)?0:-2;
}
static int sms_admit(struct app *a){
 if(!sms_valid(a))return -2;
 usleep(20000);
 sms_report(a,"ID");
 if(k02_psx() && (*sms.stamp!=K02_STAMP || sms.stamp[4]!=(0x41553900u|K02_AUDIO_ID) ||
    sms_rd(a,SM)!=0x50535831 || sms_rd(a,SM+4)!=0x50530002))return -2;
#ifdef AX7020_CPS_TV11
 if(package_ngp() && k05_admit(a,package_ngp()))return -2;
 if(package_cps()){
  unsigned id=sms_rd(a,SM),abi=sms_rd(a,SM+4);
  printf("CPS_ADMIT id=%08x abi=%08x stamp=%08x\n",id,abi,*sms.stamp);
  if(package_cps()==22){
   printf("K08_ADMIT id=%08x abi=%08x stamp=%08x au9=%08x\n",id,abi,*sms.stamp,sms.stamp[4]);
   if(id!=0x474e4731u || abi!=0x474e0001u || *sms.stamp!=0x474e0801u ||
      sms.stamp[4]!=0x41553916u)return -2;
  }else if(id!=cps_id(package_cps()) || abi!=0x43500001u)return -2;
 }
#endif
 if(!sms_normal(a)||sms_startup(a)){sms_report(a,"INIT_FAIL");return -2;}
 sms_report(a,"READY");
 return 0;
}
#include "k02/runtime.inc"
static int sms_flush(void *a,void *dst,size_t n){
 __sync_synchronize();return dst==((struct app *)a)->rom&&n<=0x1000000&&sms_idle(a)?0:-1;
}
static int sms_set(void *ctx,uint32_t base,uint32_t mask,int mode){
 if(!sms_idle(ctx)||mode<SEGA_SMS||mode>SEGA_SG1000||base!=0x8000000||mask>0xffffff)return -1;
 sms.mode=mode;
 return sms_cmd(ROM_V1_SET,base,mask|((uint32_t)mode<<24),NULL);
}
static int sms_inv(void *ctx){return sms_idle(ctx)?sms_cmd(ROM_V1_INVALIDATE,0,0,NULL):-1;}
#include "../../../ax7z020_lynx/k07/loader.h"
#ifdef AX7020_CORE_PACKAGES
#include "../../../ax7z020_wonderswan/k04/resident_ws.inc"
#endif
static int sms_stage_legacy(struct app *a,const char *name){
#ifdef AX7020_CORE_PACKAGES
 const struct core_package *ws_pkg=package_get(package_active());
 if(ws_pkg && ws_pkg->external && !strcasecmp(ws_pkg->id,"WS"))
   return ws_load_resident(a,ws_pkg,name);
#endif
 const char *folder=package_rom_dir(5,"/mnt/sd/games/SMS");
#ifdef AX7020_SEGA_SHARED
 if(package_active()==5){
  int source=menu_sega_folder(menu_selected());
  if(source==SEGA_GG)folder="/mnt/sd/games/GG";
  if(source==SEGA_SG1000)folder="/mnt/sd/games/SG-1000";
 }
#endif
 int dir=open(folder,O_NOFOLLOW|O_DIRECTORY|O_RDONLY|O_CLOEXEC);
 if(dir<0)return -1;
 sms_rom_stage_ops ops={a,sms_idle,NULL,sms_flush,sms_set,sms_inv};
 uint32_t bytes,mask;
 int rc;
 if(package_lynx(package_get(package_active()))){
  sms.mode=0;
  rc=k07_stage(dir,name,"/mnt/sd/v22/bios/LYNX",&ops,sms_cmd,a->rom,0x1000000,&bytes,&mask);
  printf("LYNX_STAGE rc=%d bytes=%u mask=%x\n",rc,bytes,mask);
  if(rc==-2){close(dir);return -2;}
  if(!rc)a->input.core_mask|=1u<<9;
 }else rc=sms_stage_file(dir,name,&ops,a->rom,0x1000000,0x8000000,&bytes,&mask);
 close(dir);
 if(rc)return sms.mb.quarantined?-2:-1;
 if(package_md_v8()){
  if(!sms_idle(a))return -2;
  rc=md_restore_cart("/mnt/sd/fpgaer-linux/saves/MD",a->rom,bytes,sms_cmd);
  if(rc){puts("MD_SRAM_RESTORE_FAILED");return sms.mb.quarantined?-2:rc;}
 }
 int mode=sega_media_mode(name);
#ifdef AX7020_CORE_PACKAGES
 if(package_linear(package_active()))mode=sms.mode;
#endif
 printf("SMS_ROM name=%s bytes=%u mask=%x mode=%d\n",name,bytes,mask,mode);
 sms.backend.mega_drive=package_is_md();
 sms.video=(sms_linux_video){.game_gear=!package_is_md() && mode==SEGA_GG};
#ifdef AX7020_CORE_PACKAGES
 if(package_linear(package_active()))sms.video.game_gear=0;
#endif
 return 0;
}
static int sms_load(void *ctx,const char *name){
 struct app *a=ctx;
 if(a->current_core!=5||!sms_list_valid(a)||!name)return -2;
 if(sms.backend.psx)return k02_load(a,name);
 int result;
#ifdef AX7020_CPS_TV11
 if(package_ngp()){
  sms.video=(sms_linux_video){0};
  result=k05_stage(a,name,package_ngp());
 }else if(sms.backend.cps){
  sms.video=(sms_linux_video){0};
  result=resident_cps_load(a,name,sms.backend.cps);
 }else
#endif
 result=sms_stage_legacy(a,name);
 if(result)return result;
 sms.stop=(sms_linux_stop){0};
 if(!++sms.epoch)return -2;
 if(sms_video_init(&sms.video,&sms.backend,sms_owner,a,sms.frames,SMS_WINDOW_BYTES,
    a->screen.base,a->screen.stride*1080,a->screen.stride,20000))return -2;
 resident_launch_handoff();
 for(unsigned y=0;y<1080;y++)memset(a->screen.base+y*a->screen.stride,0,5760);
 sms.live=1;sms.pad=~0u;sms.deadline=now_ms()+3000;
 a->frames=0;a->changes=0;
 do{
  if(sms_video_tick(&sms.video)<0)break;
  if(sms_rd(a,SC+4)&1){
   if(sms_video_tick(&sms.video)<0||sms_cmd(5,0,0,NULL))break;
   if(package_md_v8())md_pcm_open();
   sms.held=0;sms_report(a,"RUN");return 0;
  }
  usleep(50);
 }while(now_ms()<sms.deadline);
 sms_report(a,"ARM_FAIL");return -2;
}
static int sms_tick(void *ctx,uint64_t now){
 struct app *a=ctx;
 if(!sms.live||!sms_normal(a))return -2;
 if(sms.backend.psx)return k02_tick(a,now);
 uint32_t pad=*(volatile uint32_t *)a->input.buttons32;
 if(pad!=sms.pad){
  printf("SMS_PAD frame=%u bits=%08x control=%02x\n",sms.video.published,pad,
         *(volatile uint32_t *)a->input.control32);
#ifdef AX7020_CPS_TV11
  if(package_ngp()){if(k05_input(pad))return -2;}
  else if(sms.backend.cps){
    if(cps_input(&cps,0,pad&0xffffu))return -2;
    if(sms.backend.cps!=22 && cps_input(&cps,1,pad>>16))return -2;
  }
  if(sms.backend.cps==22)printf("K08_PAD coin=%u start=%u fire=%u jump=%u\n",
      (pad>>2)&1u,(pad>>3)&1u,pad&1u,(pad>>1)&1u);
#endif
  sms.pad=pad;fflush(stdout);
 }
 if(package_md_v8()){
  /* The process retains its flock for the entire bounded PCM burst.
   * Revalidate the lease on both boundaries, not for each MMIO word. */
  if(!switch_lease(a))return -2;
  sms.burst=1;
  int result=md_pcm_tick(now,sms_cmd);
  sms.burst=0;
  if(result || !switch_lease(a))return -2;
 }
 int rc=sms_video_tick(&sms.video);
 if(rc<0||now>sms.deadline){sms_report(a,"TICK_FAIL");return -2;}
 if(rc){
#ifdef AX7020_CPS_TV11
  if(package_ngp() && !(a->frames%60)){
   unsigned status;
   if(sms_cmd(1,0,0,&status)||(status&255)!=14)return -2;
   printf("K05_FRAME au=%u n=%u status=%x\n",package_ngp(),sms.video.published,status);
  }else if(sms.backend.cps && !(a->frames%60)){
   unsigned st=0;
   if(cps_status(&cps,&st) || st!=14)return -2;
   printf("CPS_FRAME kind=%u n=%u status=%x\n",sms.backend.cps,sms.video.published,st);
  }
#endif
  unsigned sig=2166136261u;
  for(unsigned y=60;y<1020;y+=10){
   const unsigned char *p=a->screen.base+y*a->screen.stride+960;
   for(unsigned x=0;x<3840;x+=30)sig=(sig^(p[x]|p[x+1]<<8|p[x+2]<<16))*16777619u;
  }
  if(a->frames&&a->signature!=sig)a->changes++;
  a->signature=sig;
  if(!(a->frames++%60))printf("SMS_FRAME n=%u hash=%x changes=%u\n",sms.video.published,sig,a->changes);
  sms.deadline=now_ms()+3000;
 }
 return rc;
}
static int sms_save(void *ctx){
 return sms.live&&sms_valid(ctx)&&(sms_normal(ctx)||(sms_rd(ctx,SC+20)&7)==1)?0:-2;
}
static int sms_service(void *ctx){
 (void)ctx;return sms_linux_stop_step(&sms.stop);
}
static int sms_finish(struct app *a){
 sms_read_stop r={.ctx=a,.mm2s_base=DISP,.capture_regs=SC,.read32=sms_rd,.write32=sms_wr,
 .valid=sms_normal,.core_held=sms_held,.hardware_proof_ready=sms_retired};
 unsigned status;
 if(sms_linux_stop_begin(&sms.stop,&sms.video,&r,100000)||
    sms_mailbox_command_serviced(&sms.mb,2,0,0,package_ngp()?15:0,&status,sms_service,a))return -2;
 if(sms_cmd(1,0,0,&status)||(status&(sms.backend.psx?0xf1:0x71))!=1)return -2;
 printf("SMS_HOLD status=%x\n",status);
 sms.held=1;
 if(sms_linux_hold_ack(&sms.stop))return -2;
 int rc;uint64_t end=now_ms()+3000;
 while((rc=sms_service(a))==0&&now_ms()<end)usleep(50);
 if(rc!=1||!sms_retired(a))return -2;
 printf("SMS_RETIRE frames=%u changes=%u discard=%u mm=%u rom=%u\n",
  sms.video.published,a->changes,sms.video.discarded,sms.stop.reads.mm_samples,sms.stop.reads.rom_samples);
 return 0;
}
/* A clock fault starts a new cold epoch. Do not resume the old game or
 * reuse its buffers. Only a fresh mailbox, startup abort and held status
 * permit a return to the list. */
static int sms_recover_list(struct app *a){
 sms_linux_recovery r={0};
 if(!sms_valid(a)||(sms_rd(a,SC+20)&7)!=1||
    sms_linux_recover_begin(&r,&sms.video,30000))return -2;
 unsigned last=~0u;
 uint64_t end=now_ms()+4000;
 int rc;
 do{
  unsigned status=sms_rd(a,SC+20);
  if(status!=last){
   printf("SMS_RECOVERY phase=%x fence=%x diag=%x step=%u\n",status,
          sms_rd(a,SC+16),sms_rd(a,SC+12),r.step);
   last=status;
  }
  rc=sms_linux_recover_step(&r);
  if(rc)break;
  usleep(50);
 }while(now_ms()<end);
 if(rc!=1||!r.done||!sms.video.discarded||sms.video.slot||!sms_normal(a))return -2;
 if(sms_startup(a)||!sms_retired(a))return -2;
 sms_report(a,"RECOVERED");
 return 0;
}
#ifdef SMS_IDLE_CLOCK_TEST
/* Lab-only one-shot, first diagnostic return after full normal retirement.
 * FCLK1 feeds HP0/VDMA. No PL bus access while the clock is gated. */
static int sms_idle_clock_test(struct app *a){
 static int tested;
 if(tested)return 0;
 if(sms.epoch!=1||!sms_retired(a)||!sms.stop.reads.hold_completed||
    sms.stop.reads.mm_samples!=16||sms.stop.reads.rom_samples!=16)return -2;
 volatile uint32_t *slcr=map_region(a->memfd,0xf8000000u,4096);
 if(slcr==MAP_FAILED)return -2;
 unsigned locked=slcr[3]&1,gate=slcr[0x188/4];
 if(gate||slcr[0x180/4]!=0x100700||!sms_retired(a)){
  munmap((void*)slcr,4096);return -2;
 }
 tested=1;
 if(locked)slcr[2]=0xdf0d;
 __sync_synchronize();
 slcr[0x188/4]=gate|1;
 __sync_synchronize();
 unsigned gated=slcr[0x188/4];
 usleep(2000);
 slcr[0x188/4]=gate;
 __sync_synchronize();
 if(locked)slcr[1]=0x767b;
 __sync_synchronize();
 int restored=slcr[0x188/4]==gate&&(slcr[3]&1)==locked;
 munmap((void*)slcr,4096);
 printf("SMS_FCLK1 gated=%u restored=%d\n",gated,restored);
 if(!restored||gated!=1)return -2;
 usleep(2000);
 return sms_recover_list(a);
}
#endif
static int sms_stop(void *ctx){
 struct app *a=ctx;
 if(!sms.live||!sms_valid(a))return -2;
 if(sms.backend.psx && k02_quiesce(a))return -2;
 if(package_ngp() && k05_freeze_save(a))return -2;
 if(package_md_v8())md_pcm_close();
 if((sms_rd(a,SC+20)&7)==1){
#ifdef AX7020_CORE_PACKAGES
  if(ws_session.loaded)return -2; /* fault recovery cannot prove SRAM retirement */
#endif
  if(sms_recover_list(a))return -2;
 }else{
  sms_report(a,"STOP");
  if(sms_finish(a)){sms_report(a,"STOP_FAIL");return -2;}
#ifdef AX7020_CORE_PACKAGES
  if(ws_finish_resident(a))return -2;
#endif
  if(package_md_v8() && md_save_cart(sms_cmd))return -2;
  sms_report(a,"DRAINED");
#ifdef SMS_IDLE_CLOCK_TEST
  if(sms_idle_clock_test(a))return -2;
#endif
 }
 if(sms.backend.psx && k02_retired(a))return -2;
 if(package_ngp())k05_release();
 sms.live=0;
 if(system("/tmp/linux_display_init")||!sms_list_valid(a))return -2;
 sms_report(a,"RESTORED");return 0;
}
