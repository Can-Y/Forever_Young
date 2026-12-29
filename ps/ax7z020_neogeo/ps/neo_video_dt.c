#include "neo_video_platform.h"
#include "neo_video_dt.h"
#include "neo_video_reservation.h"
static int read_property(struct neo_video_platform *p,const struct neo_video_dt_io *io,
 const char *name,uint8_t *buf,size_t cap,size_t *len,int *present) {
 int r;
 if(p->io->lease(p->io->context)!=1)return -1;
 *len=0;r=io->read(io->context,name,buf,cap,len);
 if(p->io->lease(p->io->context)!=1 || (r!=0 && r!=1) || *len>cap)return -1;
 *present=(r==0);
 if(r==1 && *len!=0)return -1;
 return 0;
}
int neo_video_platform_load_reservation(struct neo_video_platform *p,const struct neo_video_dt_io *io) {
 struct neo_video_reservation_properties r;
 uint8_t ac[4],sc[4],ranges[1],nomap[1],reg[8],parent_status[16],node_status[16];
 int have_ac,have_sc,have_reg;
 if(!p || !p->io || !p->io->lease || !io || !io->read || p->session.phase || p->session.dma.phase)return -1;
 r.address_cells=ac;r.size_cells=sc;r.reg=reg;r.parent_status=parent_status;r.node_status=node_status;
 if(read_property(p,io,"#address-cells",ac,sizeof ac,&r.address_cells_len,&have_ac) || !have_ac ||
    read_property(p,io,"#size-cells",sc,sizeof sc,&r.size_cells_len,&have_sc) || !have_sc ||
    read_property(p,io,"ranges",ranges,sizeof ranges,&r.ranges_len,&r.ranges_present) ||
    read_property(p,io,"status",parent_status,sizeof parent_status,&r.parent_status_len,&r.parent_status_present) ||
    read_property(p,io,"video@e800000/no-map",nomap,sizeof nomap,&r.no_map_len,&r.no_map_present) ||
    read_property(p,io,"video@e800000/reg",reg,sizeof reg,&r.reg_len,&have_reg) || !have_reg ||
    read_property(p,io,"video@e800000/status",node_status,sizeof node_status,&r.node_status_len,&r.node_status_present))return -1;
 return neo_video_platform_set_reservation(p,&r);
}
