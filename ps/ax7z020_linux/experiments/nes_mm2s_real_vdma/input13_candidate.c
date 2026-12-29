#define _POSIX_C_SOURCE 200809L
#include "input13_candidate.h"
#include "retro_input_word.h"
#include "neogeo_input_map.h"
#include <errno.h>
#include <fcntl.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#include "core_packages.h"
#define INPUT32_BASE 0x41230000u
#define INPUT32_CONTROL_OFFSET 0x08u

static unsigned mask_bits(uint32_t mask)
{
 unsigned n=0;
 if(!mask)return 0;
 while(mask>>n)n++;
 return n;
}

int input13_split32_present(void)
{
 static const char *const nodes[]={
  "/proc/device-tree/usb_input32@41230000",
  "/proc/device-tree/axi/usb_input32@41230000",
  "/proc/device-tree/amba_pl@0/usb_input32@41230000",
  "/proc/device-tree/pl-bus/usb_input32@41230000",
  "/proc/device-tree/pl-bus/gpio@41230000",
  "/proc/device-tree/axi_gpio@41230000"
 };
 unsigned i;
#ifndef AX7020_INPUT_ABI_ALL32
 const char *force=getenv("AX7020_INPUT_SPLIT32");
 if(force&&*force&&*force!='0')return 1;
#endif
 for(i=0;i<sizeof(nodes)/sizeof(nodes[0]);i++)
  if(access(nodes[i],F_OK)==0)return 1;
 return 0;
}

int input13_open(struct input13 *i){
 if(!i){errno=EINVAL;return -1;}i->physical.fd=-1;i->output.fd=-1;i->memfd=-1;
 i->physical_open=0;i->active_bits=0;i->heartbeat=0;i->full=0;i->next_ms=0;
 i->profile=0;i->core_mask=0;i->split32=0;i->snes_layout=0;i->neogeo_layout=0;i->buttons32=0;i->control32=0;
 usb_pad_evdev_init(&i->usb);
 if(!gpio9_open(&i->physical))i->physical_open=1;
 else if(errno!=ENODEV&&errno!=ENOENT)return -1;
 return 0;
}
int input13_bind_profile(struct input13 *i,const struct input_abi_profile *p,
                         uint32_t mask){
 if(!i||i->profile||!input_abi_mask_valid(p,mask)||!mask){errno=EINVAL;return -1;}
 if(p->packed_control){
  if(gpio13out_open(&i->output))return -1;
 }else{
  if(!input13_split32_present()){errno=ENODEV;return -1;}
  i->memfd=open("/dev/mem",O_RDWR|O_SYNC|O_CLOEXEC);
  if(i->memfd<0)return -1;
  i->buttons32=mmap(0,0x1000,PROT_READ|PROT_WRITE,MAP_SHARED,i->memfd,INPUT32_BASE);
  i->control32=i->buttons32==MAP_FAILED?MAP_FAILED:
               i->buttons32+INPUT32_CONTROL_OFFSET;
  if(i->buttons32==MAP_FAILED){close(i->memfd);i->memfd=-1;return -1;}
  i->split32=1;
 }
 i->profile=p;i->core_mask=mask;i->active_bits=mask_bits(mask);
 i->heartbeat=0;i->next_ms=0;return 0;
}
int input13_bind_core(struct input13 *i,unsigned core){
 const struct input_abi_profile *p;
 uint32_t mask;
 if(!i||input_abi_default_core_profile(core,&p,&mask)){errno=EINVAL;return -1;}
 if(!p->packed_control&&!input13_split32_present()){
  if(core==6u){errno=ENODEV;return -1;}
#ifdef AX7020_INPUT_ABI_ALL32
  errno=ENODEV;return -1;
#else
  p=&input_abi_legacy13;
#endif
 }
 if(!input_abi_mask_valid(p,mask)){errno=EOPNOTSUPP;return -1;}
 if(input13_bind_profile(i,p,mask))return -1;
 i->snes_layout=(core==4u);
 i->neogeo_layout=(core==6u);
 return 0;
}
int input13_full(struct input13 *i,unsigned full){
 if(!i||!i->profile||full>1){errno=EINVAL;return -1;}i->full=full;return 0;
}
int input13_read(void *ctx,uint32_t *levels){
 struct input13 *i=ctx;struct timespec ts;uint32_t p=0,u=0,word;uint64_t now;
 if(!i||!levels){errno=EINVAL;return -1;}
 if(i->physical_open&&gpio9_read(&i->physical,&p))return -1;
 if(clock_gettime(CLOCK_MONOTONIC,&ts))return -1;
 now=(uint64_t)ts.tv_sec*1000u+(uint64_t)ts.tv_nsec/1000000u;
 if(usb_pad_evdev_poll_extended(&i->usb,now,&u))return -1;
 if(i->profile){
  if(now>=i->next_ms){i->heartbeat^=1u;i->next_ms=now+100u;}
  if(i->split32){
   if(input_abi_pack_control(i->profile,i->heartbeat,i->full,&word)){errno=EINVAL;return -1;}
   /* Poll produced legacy menu levels. SNES requires the independently
    * published state, but never expose the connection settling snapshot. */
   uint32_t independent = i->usb.combined;
   uint32_t game = i->neogeo_layout ? neogeo_input_map(independent) :
                   (i->snes_layout ? independent : u);
   const unsigned slot=package_active();
   uint32_t p2=i->usb.second;
   uint32_t frame=game&i->core_mask;
   if(slot==1 || package_is_md()){
       p2=(p2&255u)|((p2&0x1800u)>>9);
       frame|=p2<<16;
   }else if(i->snes_layout){
       frame|=(p2&0x1effu)<<16;
   }else if(i->neogeo_layout){
       frame|=neogeo_input_map(p2)<<16;
   }else if(package_cps() && package_cps()!=22){
       frame=(independent&0x1effu)|((p2&0x1effu)<<16);
   }
   *(volatile uint32_t *)i->buttons32=frame;
   __sync_synchronize();
   *(volatile uint32_t *)i->control32=word;
  }else{
   if(retro_input_word_profile(i->profile,i->core_mask,u,i->heartbeat,i->full,&word)){errno=EINVAL;return -1;}
   if(gpio13out_write(&i->output,word))return -1;
  }
 }
 /* Keep the full logical state for menu/routing.  The transport write above
  * applies the active core's mask, so a NES core never receives GBA L/R. */
 *levels=p|u;return 0;
}
int input13_unbind(struct input13 *i){int err=0;
 if(!i){errno=EINVAL;return -1;}
 if(i->split32){*(volatile uint32_t *)i->buttons32=0;*(volatile uint32_t *)i->control32=0;}
 if(i->profile&&i->profile->packed_control){if(gpio13out_write(&i->output,0))err=errno?errno:EIO;gpio13out_close(&i->output);}
 if(i->split32){munmap((void *)i->buttons32,0x1000);close(i->memfd);}
 i->profile=0;i->core_mask=0;i->split32=0;i->snes_layout=0;i->neogeo_layout=0;i->buttons32=0;i->control32=0;i->memfd=-1;
 i->active_bits=0;i->heartbeat=0;i->full=0;i->next_ms=0;
 if(i->physical_open){gpio9_close(&i->physical);i->physical_open=0;}
 if(err){errno=err;return -1;}return 0;
}
int input13_rebind_physical(struct input13 *i){
 if(!i){errno=EINVAL;return -1;}
 if(i->physical_open)return 0;
 if(gpio9_open(&i->physical))return -1;
 i->physical_open=1;return 0;
}
void input13_close(struct input13 *i){if(!i)return;(void)input13_unbind(i);usb_pad_evdev_close(&i->usb);}
