#include "neo_aes_session.h"
#include "neogeo_input_map.h"
#include "fpga_version.h"
#define INPUT 0x41230000u
#define MACHINE 0x43c00000u
#define MONITOR 0x41250000u
static int fail(struct neo_aes_session *s)
{
 if(s)s->failed=1;
 return -1;
}
static int get(struct neo_aes_session *s,uint32_t a,uint32_t *v)
{
 const struct neo_video_platform_io *io=s->machine.io;
 return io->lease(io->context)!=1 || io->read(io->context,a,v) || io->lease(io->context)!=1;
}
static int put(struct neo_aes_session *s,uint32_t a,uint32_t v)
{
 const struct neo_video_platform_io *io=s->machine.io;
 return io->lease(io->context)!=1 || io->write(io->context,a,v) || io->lease(io->context)!=1;
}
static int core_read(void *ctx,uint32_t off,uint32_t *v)
{
 return get(ctx,MACHINE+off,v);
}
static int same_build(struct neo_aes_session *s)
{
 uint32_t v;
 return !get(s,FPGA_VERSION_PHYS,&v) && v==s->expected_stamp;
}
int neo_aes_prepare(struct neo_aes_session *s,const struct neo_video_dt_io *dt)
{
 uint32_t v;
 char date[20];
 if(!s || s->failed || s->initialized || !s->machine.io ||
    !s->machine.io->read || !s->machine.io->write || !s->machine.io->lease ||
    !s->machine.sprites.data || (s->machine.sprites.size!=0x400000 && s->machine.sprites.size!=NEO_242_C_BYTES) ||
    fpga_timestamp_format(s->expected_stamp,date,sizeof date) || !same_build(s) ||
    get(s,MACHINE,&v) || v!=0x4e454f02 || get(s,MACHINE+0x68,&v) || v!=16 ||
    get(s,MONITOR,&v) || (v&~1u)!=0x4e560000 ||
    neo_machine_video_load_reservations(&s->machine,dt) || !same_build(s))return fail(s);
 s->initialized=1;
 return 0;
}
int neo_aes_poll(struct neo_aes_session *s,uint64_t ms,uint32_t buttons,
                 uint32_t *pcm,size_t capacity,size_t *count)
{
 if(count)*count=0;
 if(!s || s->failed || !s->initialized || !pcm || !capacity || !count ||
    ms<s->previous_ms || !same_build(s))return fail(s);
 s->previous_ms=ms;
 if(s->initialized==1 || ms-s->heartbeat_ms>=100){
  s->heartbeat^=1u;s->heartbeat_ms=ms;s->initialized=2;
 }
 if(put(s,INPUT,neogeo_input_map(buttons)|(neogeo_input_map(buttons>>16)<<16)) || put(s,INPUT+8,0x24u|s->heartbeat))return fail(s);
 int r=neo_machine_video_step(&s->machine);
 if(r<0)return fail(s);
 if(s->machine.video.phase>=2){
  uint32_t st;
  struct neo_machine_io bus={s,core_read,NULL};
  if(get(s,MACHINE+0x68,&st) || (st&15)!=6 ||
     get(s,MONITOR,&st) || (st&~5u)!=0x4e560000 ||
     get(s,MACHINE+0x70,&s->frames) ||
     neo_machine_pcm(&bus,pcm,capacity,count,&s->drops))return fail(s);
 }
 return r;
}
