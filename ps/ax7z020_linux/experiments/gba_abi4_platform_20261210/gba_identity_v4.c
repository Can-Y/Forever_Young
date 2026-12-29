#include "gba_identity_v4.h"
int gba_identify_v4(struct gba_dfx_exchange *x) {
 unsigned core,abi,status,hardware_status;uint32_t version=0;int r;
 if(!x || !x->device || !x->device->read)return GBA_ID_INVALID;
 if(x->device->state!=DFX_CMD_IDLE)return GBA_ID_NOT_READY;
 if(x->device->read(x->device->context,0,&core) || x->device->read(x->device->context,4,&abi) ||
    x->device->read(x->device->context,0x30,&status) || x->device->read(x->device->context,8,&hardware_status))return GBA_ID_IO;
 if(core!=0x47424120u || abi!=0x47420004u)return GBA_ID_MISMATCH;
 if((status&15u) || hardware_status)return GBA_ID_NOT_READY;
 r=gba_dfx_exchange_command_addr(x,1,0,0,&version);
 if(r==2)return GBA_ID_UNCERTAIN;
 if(r!=0)return GBA_ID_NOT_READY;
 return version==0x00010004u?GBA_ID_OK:GBA_ID_MISMATCH;
}

