#include "neo_aes_mapped.h"
#include <string.h>

static int exclusive(void *ctx)
{
 struct neo_aes_maps *m=&((struct neo_aes_mapped *)ctx)->maps;
 return m->exclusive(m->ctx)==1 && m->video_owned(m->ctx)==1;
}
static int settled(void *ctx)
{
 struct neo_aes_maps *m=&((struct neo_aes_mapped *)ctx)->maps;
 return m->settled(m->ctx);
}
static int verified(void *ctx)
{
 struct neo_aes_maps *m=&((struct neo_aes_mapped *)ctx)->maps;
 return m->assets_verified(m->ctx);
}
static volatile uint32_t *reg_at(struct neo_aes_maps *m,uint32_t a,int write)
{
 if(a&3)return NULL;
 switch(a&0xfffff000u){
 case 0x41230000:return write && (a==0x41230000 || a==0x41230008) ? m->input+(a&4095)/4 : NULL;
 case 0x41240000:return !write && a==0x41240000 ? m->timestamp : NULL;
 case 0x41250000:return !write && a==0x41250000 ? m->observer : NULL;
 case 0x43c00000:return (a&4095)<=0x80 ? m->machine+(a&4095)/4 : NULL;
 case 0x43c10000:return (a&4095)<=0xb4 ? m->dma+(a&4095)/4 : NULL;
 default:return NULL;
 }
}
static int read_abs(void *ctx,uint32_t a,uint32_t *v)
{
 volatile uint32_t *p=reg_at(&((struct neo_aes_mapped *)ctx)->maps,a,0);
 if(!p || !v || !exclusive(ctx))return -1;
 __sync_synchronize();*v=*p;__sync_synchronize();
 return exclusive(ctx)?0:-1;
}
static int write_abs(void *ctx,uint32_t a,uint32_t v)
{
 volatile uint32_t *p=reg_at(&((struct neo_aes_mapped *)ctx)->maps,a,1);
 if(!p || !exclusive(ctx))return -1;
 __sync_synchronize();*p=v;__sync_synchronize();
 return exclusive(ctx)?0:-1;
}
static int copy_checked(void *ctx,volatile uint32_t *dst,const uint8_t *src,size_t n,int gap)
{
 if(!dst || !src || !exclusive(ctx))return -1;
 /* Avoid unaligned accesses to device memory. Do not copy the padding
  * gap between VB and C from potentially uninitialized host storage. */
 for(size_t i=0;i<n;i+=4){
  if(gap && i>=0x3e0000 && i<0x400000)continue;
  if(!(i&4095) && !exclusive(ctx))return -1;
  uint32_t w;
  memcpy(&w,src+i,sizeof w);
  dst[i/4]=w;
 }
 __sync_synchronize();
 /* Ordered readback catches a wrong or truncated mapping before CPU start. */
 for(size_t i=0;i<n;i+=4){
  if(gap && i>=0x3e0000 && i<0x400000)continue;
  if(!(i&4095) && !exclusive(ctx))return -1;
  uint32_t w;
  memcpy(&w,src+i,sizeof w);
  if(dst[i/4]!=w)return -1;
 }
 __sync_synchronize();
 return exclusive(ctx)?0:-1;
}
static int publish(void *ctx,uint32_t base,size_t n)
{
 struct neo_aes_mapped *b=ctx;
 if(base!=0x08000000 || n!=b->staging.capacity || n>b->maps.rom_bytes)return -1;
 if(n==NEO_242_MAIN_BYTES || n==NEO_CMC_MAIN_BYTES){
  struct neo_blob rows=b->session.machine.sprites;
  if(rows.size!=NEO_242_C_BYTES || copy_checked(ctx,b->large_c,rows.data,rows.size,0))return -1;
 }else if(n!=0x800000)return -1;
 return copy_checked(ctx,b->maps.rom,b->staging.mapping,n,n==0x800000);
}
static int first_frame(void *ctx)
{
 struct neo_aes_mapped *b=ctx;
 const struct neo_vdma_config *cfg=&b->session.machine.video.config;
 uint32_t v;
 if(!exclusive(ctx) || read_abs(ctx,0x41250000,&v) || (v&~1u)!=0x4e560004)return -1;
 /* The cold witness covers exactly three full aligned RGB888 transfers.
  * Reject geometry changes, an inactive genlock, or a changed buffer. */
 if(read_abs(ctx,0x43c10030,&v) || (v&0x8bu)!=0x8bu)return -1;
 if(read_abs(ctx,0x43c100a0,&v) || v!=480)return -1;
 if(read_abs(ctx,0x43c100a4,&v) || v!=1920)return -1;
 if(read_abs(ctx,0x43c100a8,&v) || v!=1920)return -1;
 for(unsigned i=0;i<3;i++)
  if(read_abs(ctx,0x43c100ac+4*i,&v) || v!=cfg->frame[i])return -1;
 if(read_abs(ctx,0x43c10034,&v) || (v&0xc9f1u))return -1;
 return exclusive(ctx)?1:-1;
}
int neo_aes_bind(struct neo_aes_mapped *b,const struct neo_aes_maps *m,
                 const struct neo_video_dt_io *dt,uint32_t stamp,uint8_t *scratch,size_t size,
                 const struct neo_payload *src,struct neo_blob sprites)
{
 const int large=sprites.size==NEO_242_C_BYTES;
 const int cmc=large && src && src->p.size==0x900000u;
 const size_t needed=cmc ? NEO_CMC_MAIN_BYTES : large ? NEO_242_MAIN_BYTES : 0x800000u;
 if(!b || b->session.initialized || b->session.failed || !m || !m->input || !m->timestamp ||
    !m->observer || !m->machine || !m->dma || !m->rom || m->rom_bytes<needed || (large && (!b->large_c || ((uintptr_t)b->large_c&3))) ||
    (((uintptr_t)m->input|(uintptr_t)m->timestamp|(uintptr_t)m->observer|
      (uintptr_t)m->machine|(uintptr_t)m->dma|(uintptr_t)m->rom)&3) ||
    !m->exclusive || !m->settled || !m->assets_verified || !m->video_owned ||
    !scratch || size<needed || !src || src->bios.size!=0x20000 || src->p.size!=(cmc ? 0x900000u : large ? 0x500000u : 0x80000u) ||
    src->m.size!=(cmc ? 0x80000u : 0x40000u) || src->va.size!=(large ? 0x1000000u : 0x200000u) || src->vb.size!=(large ? 0u : 0x80000u) ||
    !src->bios.data || !src->p.data || !src->m.data || !src->va.data || (!large && !src->vb.data) ||
    !src->lo.data || !src->fix.data || src->lo.size!=65536 || src->fix.size!=(cmc ? 524288u : 131072u))return -1;
 b->maps=*m;
 b->io=(struct neo_video_platform_io){read_abs,write_abs,exclusive,verified,settled,first_frame,b};
 b->staging=(struct neo_window){scratch,0x08000000,needed,publish,b};
 b->session.machine.io=&b->io;
 b->session.machine.rom=&b->staging;
 b->session.machine.payload=src;
 b->session.machine.sprites=sprites;
 b->session.expected_stamp=stamp;
 if(!exclusive(b) || verified(b)!=1 || settled(b)!=1)return -1;
 return neo_aes_prepare(&b->session,dt);
}
