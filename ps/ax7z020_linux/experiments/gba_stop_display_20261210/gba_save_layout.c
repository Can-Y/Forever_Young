#include "gba_save_layout.h"
int gba_save_layout(void*data,size_t window,unsigned kind,size_t bytes,uint32_t**words,size_t*span){size_t off,n;uintptr_t base=(uintptr_t)data;
 if(!data||!words||!span||(base&3u)||!((kind==1&&(bytes==32768u||bytes==65536u))||(kind==2&&(bytes==512u||bytes==8192u))||(kind==3&&(bytes==65536u||bytes==131072u))))return -1;
 off=kind==2?0xc0000u:0x40000u;n=bytes*4u;
 if(off>window||n>window-off||base>UINTPTR_MAX-off||base+off>UINTPTR_MAX-n)return -1;
 *words=(uint32_t *)(base+off);*span=n;return 0;
}
