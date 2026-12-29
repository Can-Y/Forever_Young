#include "gba_dfx_exchange.h"
int gba_dfx_exchange_command_addr(void *context,uint8_t opcode,uint32_t addr,uint32_t data,uint32_t *out) {
 struct gba_dfx_exchange *x=context;struct dfx_cmd_result result;
 uint32_t start;unsigned count;int rc;
 if(!x || !x->device || !x->now || !out || !x->timeout_ticks ||
    x->timeout_ticks>=0x80000000u || !x->max_polls)return 1;
 rc=dfx_cmd_start(x->device,opcode,addr,data,0xf);
 if(rc!=DFX_CMD_OK)
  return (rc==DFX_CMD_INVALID || rc==DFX_CMD_IO || rc==DFX_CMD_NOT_READY)?1:2;
 start=x->now(x->clock_context);
 for(count=0;count<x->max_polls;count++) {
  rc=dfx_cmd_poll(x->device,&result);
  if(rc==DFX_CMD_COMPLETE) {
   if(dfx_cmd_consume(x->device)!=DFX_CMD_OK)return 2;
   if(result.code)return 1;
   *out=result.data;return 0;
  }
  if(rc!=DFX_CMD_OK)return 2;
  if((uint32_t)(x->now(x->clock_context)-start)>=x->timeout_ticks)return 2;
 }
 return 2;
}

int gba_dfx_exchange_command(void *context,unsigned opcode,unsigned data,unsigned *out) {
 uint32_t value=0;int r;
 if(opcode>255u || !out)return 1;
 r=gba_dfx_exchange_command_addr(context,(uint8_t)opcode,0,data,&value);
 if(r==0)*out=(unsigned)value;
 return r;
}
