#include "neo_machine_video.h"
#include "neo_video_dt.h"
#include <string.h>

/* Match the Linux shared console ROM window. Never derive permission
 * to map a physical range from the device tree alone. */
int neo_machine_video_load_reservations(struct neo_machine_video *s,const struct neo_video_dt_io *dt)
{
 static const uint8_t reg[8]={8,0,0,0,2,0,0,0};
 uint8_t buf[16];
 size_t n=0;
 if(!s || !s->rom || !s->io || !s->io->lease || !dt || !dt->read ||
    s->video.phase || s->video.dma.phase || s->rom->physical!=0x08000000 ||
    !s->rom->capacity || s->rom->capacity>0x02000000)return -1;
 struct neo_video_platform p={.io=s->io};
 if(neo_video_platform_load_reservation(&p,dt))return -1;
 if(dt->read(dt->context,"rom@8000000/reg",buf,sizeof buf,&n) ||
    n!=sizeof reg || memcmp(buf,reg,n) || s->io->lease(s->io->context)!=1)return -1;
 if(dt->read(dt->context,"rom@8000000/no-map",buf,sizeof buf,&n) ||
    n || s->io->lease(s->io->context)!=1)return -1;
 int r=dt->read(dt->context,"rom@8000000/status",buf,sizeof buf,&n);
 if(!((r==1 && !n) || (!r && ((n==3 && !memcmp(buf,"ok",3)) ||
                             (n==5 && !memcmp(buf,"okay",5))))) ||
    s->io->lease(s->io->context)!=1)return -1;
 s->video.config=p.session.config;
 return 0;
}
