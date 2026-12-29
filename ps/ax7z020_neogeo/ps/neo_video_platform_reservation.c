#include "neo_video_platform.h"
#include "neo_video_reservation.h"
int neo_video_platform_set_reservation(struct neo_video_platform *p,const struct neo_video_reservation_properties *r) {
 struct neo_vdma_config c;
 if(!p || !p->io || !p->io->lease || p->session.phase || p->session.dma.phase ||
    p->io->lease(p->io->context)!=1 || neo_video_reservation_layout(r,&c) ||
    p->io->lease(p->io->context)!=1) return -1;
 p->session.config=c;
 return 0;
}
