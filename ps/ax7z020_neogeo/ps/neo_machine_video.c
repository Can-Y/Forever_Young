#include "neo_machine_video.h"
#define MACHINE 0x43c00000u
#define DMA 0x43c10000u
#define OBSERVER 0x41250000u
#define DMA_ERRORS 0xc9f0u
static int lease(void *ctx)
{
 struct neo_machine_video *s=ctx;
 return s->io->lease(s->io->context);
}
static int read_abs(void *ctx,uint32_t addr,uint32_t *v)
{
 struct neo_machine_video *s=ctx;
 return lease(ctx)!=1 || s->io->read(s->io->context,addr,v) || lease(ctx)!=1;
}
static int write_abs(void *ctx,uint32_t addr,uint32_t v)
{
 struct neo_machine_video *s=ctx;
 return lease(ctx)!=1 || s->io->write(s->io->context,addr,v) || lease(ctx)!=1;
}
static int dma_write(void *ctx,uint32_t off,uint32_t v)
{
 return write_abs(ctx,DMA+off,v);
}
static int core_read(void *ctx,uint32_t off,uint32_t *v)
{
 return read_abs(ctx,MACHINE+off,v);
}
static int core_write(void *ctx,uint32_t off,uint32_t v)
{
 return write_abs(ctx,MACHINE+off,v);
}
static int stopped(void *ctx)
{
 uint32_t id,v;
 return !core_read(ctx,0,&id) && id==0x4e454f02 &&
        !core_read(ctx,0x68,&v) && v==16;
}
static int settled(void *ctx)
{
 struct neo_machine_video *s=ctx;
 return s->io->settled(s->io->context);
}
static int capture_ok(void *ctx)
{
 uint32_t status,obs;
 return !read_abs(ctx,DMA+0x34,&status) && !(status&(DMA_ERRORS|1)) &&
        !read_abs(ctx,OBSERVER,&obs) && (obs&~5u)==0x4e560000;
}
static int start(void *ctx)
{
 struct neo_machine_video *s=ctx;
 struct neo_machine_io bus={ctx,core_read,core_write};
 uint32_t obs;
 if(!capture_ok(s) || read_abs(ctx,OBSERVER,&obs) || (obs&~1u)!=0x4e560000 ||
    s->io->rom_ready(s->io->context)!=1 || !stopped(s))return -1;
 return neo_machine_stage_sprites(&bus,s->rom,s->payload,s->sprites);
}
static int frame(void *ctx)
{
 struct neo_machine_video *s=ctx;
 uint32_t v;
 if(!capture_ok(s) || core_read(s,0x68,&v) || (v&15)!=6 || core_read(s,0x70,&v))return -1;
 if(v<3)return 0;
 if(read_abs(ctx,OBSERVER,&v) || (v&~5u)!=0x4e560000)return -1;
 if(!(v&4u))return 0;
 int r=s->io->first_frame(s->io->context);
 if(r==1 && (!capture_ok(s) || core_read(s,0x68,&v) || (v&15)!=6 ||
             read_abs(ctx,OBSERVER,&v) || (v&~1u)!=0x4e560004))return -1;
 return r;
}
int neo_machine_video_step(struct neo_machine_video *s)
{
 if(!s)return -1;
 const struct neo_video_platform_io *io=s->io;
 const struct neo_vdma_config *cfg=&s->video.config;
 if(!io || !io->lease || !io->read || !io->write || !io->settled ||
    !io->rom_ready || !io->first_frame || !s->payload || !s->rom ||
    !s->rom->capacity || s->rom->physical>=0x40000000u ||
    s->rom->capacity>0x40000000u-s->rom->physical ||
    ((uint64_t)cfg->window_base+cfg->window_size>s->rom->physical &&
     s->rom->physical+s->rom->capacity>cfg->window_base)){
  s->video.phase=4;
  return -1;
 }
 struct neo_video_frontend_ops ops={read_abs,dma_write,lease,stopped,settled,start,frame,s};
 return neo_video_frontend_step(&s->video,&ops);
}
