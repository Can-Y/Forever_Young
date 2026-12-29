#include "dfx_cmd_driver.h"
#define CMD_OPCODE 0x20u
#define CMD_ADDR 0x24u
#define CMD_DATA 0x28u
#define CMD_SUBMIT 0x2cu
#define CMD_STATUS 0x30u
#define CMD_RESULT 0x34u
#define CMD_STRB 0x3cu
#define CMD_ACCEPTED 0x50u
#define CMD_REJECTED 0x54u
#define BUSY 1u
#define DONE 2u
#define TIMEOUT 4u
#define FAULT 8u

void dfx_cmd_init(struct dfx_cmd_device *d,void *c,dfx_cmd_read_fn read,dfx_cmd_write_fn write) {
 if(!d)return;
 d->context=c;d->read=read;d->write=write;d->state=DFX_CMD_IDLE;
 d->result.sequence=0;d->result.code=0;d->result.data=0;
}
int dfx_cmd_start(struct dfx_cmd_device *d,unsigned op,unsigned addr,unsigned data,unsigned strb) {
 unsigned st,accepted,rejected,after_accepted,after_rejected;
 if(!d || !d->read || !d->write || op>255u || strb>15u)return DFX_CMD_INVALID;
 if(d->state!=DFX_CMD_IDLE)return DFX_CMD_NOT_READY;
 if(d->read(d->context,CMD_STATUS,&st))return DFX_CMD_IO;
 if(st & FAULT) {d->state=DFX_CMD_QUARANTINED;return DFX_CMD_FAULT;}
 if(st & (BUSY|DONE|TIMEOUT))return DFX_CMD_NOT_READY;
 if(d->read(d->context,CMD_ACCEPTED,&accepted) || d->read(d->context,CMD_REJECTED,&rejected))return DFX_CMD_IO;
 if(d->write(d->context,CMD_OPCODE,op) || d->write(d->context,CMD_ADDR,addr) ||
    d->write(d->context,CMD_DATA,data) || d->write(d->context,CMD_STRB,strb))return DFX_CMD_IO;
 /* A failed submit may have reached hardware; never retry it automatically. */
 if(d->write(d->context,CMD_SUBMIT,1u)) {d->state=DFX_CMD_QUARANTINED;return DFX_CMD_UNCERTAIN;}
 /* The transport must make these reads ordered behind the submit write.
  * Only a single producer may access these shared registers. */
 if(d->read(d->context,CMD_ACCEPTED,&after_accepted) || d->read(d->context,CMD_REJECTED,&after_rejected)) {
  d->state=DFX_CMD_QUARANTINED;return DFX_CMD_UNCERTAIN;
 }
 if(after_accepted==accepted && after_rejected==rejected+1u)return DFX_CMD_NOT_READY;
 if(after_accepted!=accepted+1u || after_rejected!=rejected) {d->state=DFX_CMD_QUARANTINED;return DFX_CMD_UNCERTAIN;}
 d->state=DFX_CMD_WAIT;return DFX_CMD_OK;
}
int dfx_cmd_poll(struct dfx_cmd_device *d,struct dfx_cmd_result *result) {
 unsigned st,data;
 if(!d || !d->read || !result)return DFX_CMD_INVALID;
 if(d->state!=DFX_CMD_WAIT)return DFX_CMD_NOT_READY;
 if(d->read(d->context,CMD_STATUS,&st)) {d->state=DFX_CMD_QUARANTINED;return DFX_CMD_UNCERTAIN;}
 if(st & FAULT) {d->state=DFX_CMD_QUARANTINED;return DFX_CMD_FAULT;}
 if(st & DONE) {
  if(d->read(d->context,CMD_RESULT,&data)) {d->state=DFX_CMD_QUARANTINED;return DFX_CMD_UNCERTAIN;}
  d->result.sequence=st>>16;d->result.code=(st>>8)&255u;d->result.data=data;
  *result=d->result;d->state=DFX_CMD_DONE;return DFX_CMD_COMPLETE;
 }
 return (st & TIMEOUT) ? DFX_CMD_TIMEOUT : DFX_CMD_OK;
}
int dfx_cmd_consume(struct dfx_cmd_device *d) {
 unsigned st;
 if(!d || !d->write)return DFX_CMD_INVALID;
 if(d->state!=DFX_CMD_DONE)return DFX_CMD_NOT_READY;
 if(d->write(d->context,CMD_STATUS,1u)) {d->state=DFX_CMD_QUARANTINED;return DFX_CMD_UNCERTAIN;}
 if(!d->read || d->read(d->context,CMD_STATUS,&st) || (st & (DONE|FAULT))) {
  d->state=DFX_CMD_QUARANTINED;return DFX_CMD_UNCERTAIN;
 }
 d->state=DFX_CMD_IDLE;return DFX_CMD_OK;
}
int dfx_cmd_clear_timeout(struct dfx_cmd_device *d) {
 unsigned st,i;
 if(!d || !d->read || !d->write)return DFX_CMD_INVALID;
 if(d->state!=DFX_CMD_IDLE)return DFX_CMD_NOT_READY;
 if(d->read(d->context,CMD_STATUS,&st))return DFX_CMD_IO;
 if(st & FAULT) {d->state=DFX_CMD_QUARANTINED;return DFX_CMD_FAULT;}
 if((st & (BUSY|DONE)) || !(st & TIMEOUT))return DFX_CMD_NOT_READY;
 if(d->write(d->context,CMD_STATUS,2u)) {d->state=DFX_CMD_QUARANTINED;return DFX_CMD_UNCERTAIN;}
 /* The hardware clears its sticky timeout one source clock after the AXI
  * write; a write response alone does not prove the flag has propagated. */
 for(i=0;i<8u;i++) {
  if(d->read(d->context,CMD_STATUS,&st) || (st & FAULT)) {
   d->state=DFX_CMD_QUARANTINED;return DFX_CMD_UNCERTAIN;
  }
  if(!(st & TIMEOUT))return DFX_CMD_OK;
 }
 d->state=DFX_CMD_QUARANTINED;return DFX_CMD_UNCERTAIN;
}
