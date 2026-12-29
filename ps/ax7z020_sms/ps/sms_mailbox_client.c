#include "sms_mailbox_client.h"
enum { OP=0x20, ADDR=0x24, DATA=0x28, SUBMIT=0x2c, STATUS=0x30, RESULT=0x34, STROBE=0x3c, ACCEPTED=0x50 };
static int bad(sms_mailbox_client *c){c->quarantined=1;return -1;}
static int readreg(sms_mailbox_client *c,uint32_t off,uint32_t *v){return c->io.read32(c->io.ctx,c->base+off,v);}
static int writereg(sms_mailbox_client *c,uint32_t off,uint32_t v){return c->io.write32(c->io.ctx,c->base+off,v);}
int sms_mailbox_init(sms_mailbox_client *c,const sms_mailbox_io *io,uint32_t base,uint32_t limit){
 if(!c||!io||!io->read32||!io->write32||!limit||(base&3)||base>UINT32_MAX-ACCEPTED)return -1;
 c->io=*io;c->base=base;c->limit=limit;c->last_seq=0;c->have_seq=0;c->quarantined=0;return 0;
}
int sms_mailbox_command_serviced(sms_mailbox_client *c,uint8_t op,uint32_t addr,uint32_t data,uint8_t strobe,uint32_t *out,int (*service)(void *),void *service_ctx){
 uint32_t before,after,s,value,i;uint16_t seq;
 if(!c||!out||c->quarantined||strobe>15)return -1;
 *out=0;
 if(readreg(c,STATUS,&s)<0||(s&15u)||readreg(c,ACCEPTED,&before)<0)return bad(c);
 if(writereg(c,OP,op)<0||writereg(c,ADDR,addr)<0||writereg(c,DATA,data)<0||writereg(c,STROBE,strobe)<0||writereg(c,SUBMIT,1)<0)return bad(c);
 if(readreg(c,ACCEPTED,&after)<0||after!=before+1u)return bad(c);
 for(i=0;i<c->limit;i++){
  if(service&&service(service_ctx)<0)return bad(c);
  if(readreg(c,STATUS,&s)<0||(s&12u))return bad(c);
  if(s&2u)break;
 }
 if(i==c->limit)return bad(c);
 seq=(uint16_t)(s>>16);
 if(c->have_seq&&seq!=(uint16_t)(c->last_seq+1u))return bad(c);
 if(readreg(c,RESULT,&value)<0||writereg(c,STATUS,1)<0)return bad(c);
 c->last_seq=seq;c->have_seq=1;
 if((s>>8)&255u)return -1;
 *out=value;return 0;
}
int sms_mailbox_command(sms_mailbox_client *c,uint8_t op,uint32_t addr,uint32_t data,uint8_t strobe,uint32_t *out){return sms_mailbox_command_serviced(c,op,addr,data,strobe,out,0,0);}
