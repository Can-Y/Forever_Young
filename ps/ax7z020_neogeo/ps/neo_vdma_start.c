#include "neo_vdma_start.h"
#define FRAME_BYTES (1920u * 480u)
#define DDR_LIMIT 0x40000000u

static int valid_config(const struct neo_vdma_config *c) {
 uint64_t end;
 unsigned i,j;
 if(!c || !c->window_size) return 0;
 end=(uint64_t)c->window_base+c->window_size;
 if(end>DDR_LIMIT) return 0;
 for(i=0;i<3;i++) {
  uint64_t a=c->frame[i], b=a+FRAME_BYTES;
  if((a&7u) || a<c->window_base || b>end) return 0;
  for(j=0;j<i;j++) {
   uint64_t x=c->frame[j], y=x+FRAME_BYTES;
   if(a<y && x<b) return 0;
  }
 }
 return 1;
}
static int same_config(const struct neo_vdma_config *a,const struct neo_vdma_config *b) {
 return a->window_base==b->window_base && a->window_size==b->window_size &&
        a->frame[0]==b->frame[0] && a->frame[1]==b->frame[1] && a->frame[2]==b->frame[2];
}
static int write_sequence(struct neo_vdma_state *s,const struct neo_vdma_io *io,
                          const struct neo_vdma_config *c,uint32_t ctrl,uint32_t base,
                          uint32_t stride,uint32_t hsize,uint32_t vsize) {
 unsigned i;
 if(io->write(io->context,ctrl,0x8bu)) goto failed;
 for(i=0;i<3;i++) if(io->write(io->context,base+4u*i,c->frame[i])) goto failed;
 if(io->write(io->context,stride,1920u) || io->write(io->context,hsize,1920u) ||
    io->write(io->context,vsize,480u)) goto failed;
 return 0;
failed:
 s->phase=3u;
 return -1;
}
int neo_vdma_start_capture(struct neo_vdma_state *s,const struct neo_vdma_io *io,
                           const struct neo_vdma_config *c,int exclusive_window,int all_stopped) {
 if(!s || !io || !io->write || s->phase || exclusive_window!=1 || all_stopped!=1 || !valid_config(c)) return -1;
 s->saved=*c;
 if(write_sequence(s,io,c,0x30u,0xacu,0xa8u,0xa4u,0xa0u)) return -1;
 s->phase=1u;
 return 0;
}
int neo_vdma_start_display(struct neo_vdma_state *s,const struct neo_vdma_io *io,
                           const struct neo_vdma_config *c,int first_frame_proven) {
 if(!s || !io || !io->write || s->phase!=1u || first_frame_proven!=1 || !valid_config(c) || !same_config(&s->saved,c)) return -1;
 if(write_sequence(s,io,c,0u,0x5cu,0x58u,0x54u,0x50u)) return -1;
 s->phase=2u;
 return 0;
}
