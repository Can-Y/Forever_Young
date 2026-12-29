#include "neo_machine_boot.h"
#include <string.h>
static uint32_t vector32(const uint8_t *p,unsigned swap)
{
 return ((uint32_t)p[0^swap]<<24)|((uint32_t)p[1^swap]<<16)|
        ((uint32_t)p[2^swap]<<8)|p[3^swap];
}
static int vectors_fit(const uint8_t *data,unsigned swap)
{
 uint32_t sp=vector32(data,swap),pc=vector32(data+4,swap);
 return !((sp|pc)&1u) && sp>0x100000 && sp<=0x110000 &&
        pc>=0xc00000 && pc<0xc20000;
}
int neo_machine_system(struct neo_blob src,uint8_t *dst,size_t capacity)
{
 if(!src.data || !dst || src.size!=131072 || capacity<src.size)return -1;
 int big=vectors_fit(src.data,0),little=vectors_fit(src.data,1);
 if(big==little)return -2;
 for(size_t i=0;i<src.size;i+=2){
  uint8_t first=src.data[i],second=src.data[i+1];
  dst[i]=big ? second : first;
  dst[i+1]=big ? first : second;
 }
 return 0;
}
static int emit(void *ctx,uint32_t index,uint16_t value)
{
 const struct neo_machine_io *io=ctx;
 (void)index;
 return io->write(io->ctx,0x64,value);
}
int neo_machine_boot(const struct neo_machine_io *io,const struct neo_machine_image *im)
{
 uint32_t v;
 if(!io || !io->read || !io->write || !im || !im->lo || !im->fix ||
    im->lo_size!=65536 || im->fix_size!=131072)return -1;
 uint32_t cfg[]={im->bios,im->p,im->m,im->va,im->vb,im->m_mask,im->va_mask,im->vb_mask};
 uint32_t masks[]={131071,1048575,im->m_mask,im->va_mask,im->vb_mask};
 if(im->m_mask<32767 || im->m_mask>524287 || im->va_mask>33554431 || im->vb_mask>16777215)return -1;
 for(unsigned i=0;i<5;i++){
  if((cfg[i]&7) || (masks[i]&(masks[i]+1)) || cfg[i]>UINT32_MAX-masks[i])return -1;
 }
 if(io->read(io->ctx,0,&v) || v!=0x4e454f02 ||
    io->read(io->ctx,0x68,&v) || v!=16)return -2;
 for(unsigned i=0;i<8;i++)if(io->write(io->ctx,0x40+4*i,cfg[i]))return -3;
 struct neo_machine_io sink=*io;
 if(io->write(io->ctx,0x60,1) ||
    neo_machine_assets(im->lo,im->lo_size,im->fix,im->fix_size,emit,&sink) ||
    io->read(io->ctx,0x6c,&v) || v!=98304)return -4;
 if(io->write(io->ctx,0x60,2) || io->read(io->ctx,0x68,&v) || v!=18)return -5;
 if(io->write(io->ctx,0x60,4) || io->read(io->ctx,0x68,&v) || (v&15)!=6)return -6;
 return 0;
}

int neo_machine_stage_sprites(const struct neo_machine_io *io,const struct neo_window *win,
                              const struct neo_payload *src,struct neo_blob sprites)
{
 const int cmc=src && src->p.size==0x900000u && sprites.size==NEO_242_C_BYTES;
 if(!io || !io->read || !io->write || !win || !win->mapping || !win->sync ||
    (win->physical&7) || !src || !src->lo.data || !src->fix.data ||
    src->lo.size!=65536 || src->fix.size!=(cmc ? 524288u : 131072u))return -1;
 const struct neo_blob part[]={src->bios,src->p,src->m,src->va,src->vb};
 const int large=sprites.size==NEO_242_C_BYTES;
 if(large && (!sprites.data || src->p.size!=(cmc ? 0x900000u : 0x500000u) || src->m.size!=(cmc ? 0x80000u : 0x40000u) ||
    src->va.size!=0x1000000 || src->vb.size || win->physical!=0x08000000 ||
    win->capacity!=(cmc ? NEO_CMC_MAIN_BYTES : NEO_242_MAIN_BYTES)))return -1;
 const size_t limit[]={131072,cmc ? 0x900000u : large ? 0x500000u : 1048576u,524288,33554432,16777216};
 uint32_t addr[5],status;
 size_t total=0;
 for(unsigned i=0;i<5;i++){
  size_t n=part[i].size;
  if(i>=3 && !n){addr[i]=0;continue;}
  if(!part[i].data || n<8 || n>limit[i] || ((i!=1 || !large) && (n&(n-1))) ||
     (i==0 && n!=limit[i]) || (i==2 && n<32768))return -1;
  addr[i]=win->physical+total;
  total+=i==1 ? limit[i] : n;
  if(total>win->capacity || win->physical>UINT32_MAX-(total-1))return -1;
 }
 uint32_t c_base=0;
 if(large){
  c_base=NEO_242_C_BASE;
  if(cmc){
   /* NGM IDs in the authenticated little-endian 68000 header. */
   static const uint8_t ids[]={0x51,0x57,0x62,0x65,0x71};
   unsigned index=0;
   while(index<sizeof ids && src->p.data[0x108]!=ids[index])index++;
   if(index==sizeof ids || src->p.data[0x109]!=2 || total!=0x19a0000)return -1;
   c_base|=index+1;
   memset(win->mapping+total,0,0x60000);
   memcpy(win->mapping+0x1a00000,src->fix.data,src->fix.size);
   total=NEO_CMC_MAIN_BYTES;
  }
  addr[4]=addr[3]; // Shared V bus for ADPCM-A and Delta-T.
 }else if(sprites.size || sprites.data){
  if(!sprites.data || sprites.size!=0x400000)return -1;
  uint64_t next=((uint64_t)win->physical+total+0x3fffff)&~(uint64_t)0x3fffff;
  if(next>0xffc00000 || next-win->physical+sprites.size>win->capacity)return -1;
  c_base=(uint32_t)next;
  total=c_base-win->physical+sprites.size;
 }
 if(io->read(io->ctx,0,&status) || status!=0x4e454f02 ||
    io->read(io->ctx,0x68,&status) || status!=16)return -2;
 for(unsigned i=0;i<5;i++){
  if(!part[i].size)continue;
  uint8_t *dst=win->mapping+(addr[i]-win->physical);
  memcpy(dst,part[i].data,part[i].size);
  if(i==1)memset(dst+part[i].size,0xff,limit[i]-part[i].size);
 }
 if(c_base && !large)memcpy(win->mapping+(c_base-win->physical),sprites.data,sprites.size);
 if(win->sync(win->ctx,win->physical,total))return -7;
 if(c_base && io->write(io->ctx,0x80,c_base))return -3;
 struct neo_machine_image im={addr[0],addr[1],addr[2],addr[3],addr[4],
  src->m.size-1,src->va.size ? src->va.size-1 : 0,large ? 0xffffffu : src->vb.size ? src->vb.size-1 : 0,
  src->lo.data,src->fix.data,src->lo.size,131072};
 return neo_machine_boot(io,&im);
}

int neo_machine_stage(const struct neo_machine_io *io,const struct neo_window *win,const struct neo_payload *src)
{
 return neo_machine_stage_sprites(io,win,src,(struct neo_blob){0});
}

int neo_machine_pcm(const struct neo_machine_io *io,uint32_t *buf,size_t capacity,size_t *count,uint32_t *drops)
{
 uint32_t available;
 if(!io || !io->read || !buf || !count || !drops)return -1;
 *count=0;
 if(io->read(io->ctx,0x74,&available) || available>1024 ||
    io->read(io->ctx,0x7c,drops))return -2;
 while(*count<available && *count<capacity){
  if(io->read(io->ctx,0x78,buf+*count))return -3;
  ++*count;
 }
 return 0;
}
