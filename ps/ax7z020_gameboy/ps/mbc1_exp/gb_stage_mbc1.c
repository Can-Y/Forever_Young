#include "gb_stage_mbc1.h"
#include "gb_header.h"
static int stage_words(const uint8_t *image,uint32_t size,const struct gb_stage_mbc1_ops *ops,gb_stage_progress progress,void *ctx) {
 uint32_t i,step=0,next;
 if(!ops||!ops->begin||!ops->copy_rom||!ops->word||!ops->finish||!ops->start)return -1;
 if(ops->begin(ops->context,size))return -3;
 if(ops->copy_rom(ops->context,image,size))return -4;
 next=(size+19u)/20u;
 if(progress)progress(ctx,0,size);
 for(i=0;i<size;i+=2) {
  uint16_t word=(uint16_t)(image[i]|((uint16_t)image[i+1]<<8));
  if(ops->word(ops->context,i,word))return -5;
  if(progress && i+2u>=next){step++;progress(ctx,i+2u,size);next=(uint32_t)(((uint64_t)size*(step+1u)+19u)/20u);}
 }
 if(ops->finish(ops->context))return -6;
 if(ops->start(ops->context))return -7;
 return 0;
}
int gb_stage_mbc1_image_progress(const uint8_t *image,uint32_t size,const struct gb_stage_mbc1_ops *ops,gb_stage_progress progress,void *ctx) {
 struct gb_image_info info;
 if(!ops||!ops->begin||!ops->copy_rom||!ops->word||!ops->finish||!ops->start)return -1;
 if(gb_header_parse(image,size,size,&info))return -2;
 return stage_words(image,info.rom_bytes,ops,progress,ctx);
}
#ifdef AX7020_GBC_IMAGE
#include "gbc_header.h"
int gbc_stage_image(const uint8_t *image,uint32_t size,const struct gb_stage_mbc1_ops *ops,gb_stage_progress progress,void *ctx) {
 if(!gbc_header_valid(image,size,size))return -2;
 return stage_words(image,size,ops,progress,ctx);
}
#endif
int gb_stage_mbc1_image(const uint8_t *image,uint32_t size,const struct gb_stage_mbc1_ops *ops) {
 return gb_stage_mbc1_image_progress(image,size,ops,0,0);
}
