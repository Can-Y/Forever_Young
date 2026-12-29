#include "gba_resume_check.h"
int gba_resume_check(uint32_t ctl,uint32_t capctl,uint32_t capst,uint32_t dma,uint32_t core,uint32_t save){
 return (ctl&0x1ffu)==0x0fu && capctl==0 && capst==0 && (dma&0xff1u)==1u &&
        (core&0xd8u)==0 && !(save&0xc0000000u);
}
