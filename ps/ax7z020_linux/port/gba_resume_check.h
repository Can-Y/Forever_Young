#ifndef GBA_RESUME_CHECK_H
#define GBA_RESUME_CHECK_H
#include <stdint.h>
int gba_resume_check(uint32_t controller,uint32_t cap_control,uint32_t cap_status,uint32_t dma_status,uint32_t core_status,uint32_t save_status);
#endif
