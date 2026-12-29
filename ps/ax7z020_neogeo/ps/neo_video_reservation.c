#include "neo_video_reservation.h"
static uint32_t be32(const uint8_t *p) {
 return ((uint32_t)p[0]<<24)|((uint32_t)p[1]<<16)|((uint32_t)p[2]<<8)|(uint32_t)p[3];
}
static int enabled(const uint8_t *s,size_t n,int present) {
 if(present==0)return n==0u;
 if(present!=1 || !s)return 0;
 return (n==3u && s[0]=='o' && s[1]=='k' && s[2]==0) ||
        (n==5u && s[0]=='o' && s[1]=='k' && s[2]=='a' && s[3]=='y' && s[4]==0);
}
int neo_video_reservation_layout(const struct neo_video_reservation_properties *p,struct neo_vdma_config *c) {
 struct neo_vdma_config layout;
 if(!p || !c || !p->address_cells || !p->size_cells || !p->reg ||
    p->address_cells_len!=4u || p->size_cells_len!=4u || p->reg_len!=8u ||
    p->ranges_present!=1 || p->ranges_len!=0u || p->no_map_present!=1 || p->no_map_len!=0u ||
    !enabled(p->parent_status,p->parent_status_len,p->parent_status_present) ||
    !enabled(p->node_status,p->node_status_len,p->node_status_present) ||
    be32(p->address_cells)!=1u || be32(p->size_cells)!=1u ||
    be32(p->reg)!=0x0e800000u || be32(p->reg+4)!=0x00420000u) return -1;
 layout.window_base=0x0e800000u;layout.window_size=0x00420000u;
 layout.frame[0]=0x0e800000u;layout.frame[1]=0x0e8e1000u;layout.frame[2]=0x0e9c2000u;
 *c=layout;
 return 0;
}
