#include "gb_mm2s_mailbox.h"
int gb_mm2s_mailbox_init(gb_mm2s_mailbox *m,struct dfx_cmd_device *d,uint32_t a,uint32_t b) {
 /* The current hardware fence decodes these exact two DDR regions. */
 if(!m||!d||a!=0x0e800000u||b!=0x0e840000u||d->state!=DFX_CMD_IDLE)return -1;
 m->dev=d;m->frame[0]=a;m->frame[1]=b;m->pending=0;m->word=0;m->failed=0;return 0;
}
static int transact(gb_mm2s_mailbox *m,unsigned word) {
 struct dfx_cmd_result result;int r;
 if(!m||!m->dev||m->failed)return -1;
 if(!m->pending) {
  r=dfx_cmd_start(m->dev,0,0,word,15);
  if(r!=DFX_CMD_OK) {m->failed=1;return -1;}
  m->pending=1;m->word=word;return 0;
 }
 if(word!=m->word) {m->failed=1;return -1;}
 r=dfx_cmd_poll(m->dev,&result);
 if(r==DFX_CMD_OK)return 0;
 /* Timeout is not cancellation: refuse reuse until platform recovery. */
 if(r!=DFX_CMD_COMPLETE) {m->failed=1;return -1;}
 if(dfx_cmd_consume(m->dev)!=DFX_CMD_OK || result.code!=0) {m->failed=1;return -1;}
 m->pending=0;return 1;
}
int gb_mm2s_mailbox_enter(gb_mm2s_mailbox *m){return transact(m,1);}
int gb_mm2s_mailbox_exit(gb_mm2s_mailbox *m){return transact(m,0);}
int gb_mm2s_mailbox_prepare(void *ctx,uint32_t target) {
 gb_mm2s_mailbox *m=ctx;if(!m||(target!=m->frame[0]&&target!=m->frame[1]))return -1;
 return transact(m,1);
}
int gb_mm2s_mailbox_retire(void *ctx,uint32_t old) {
 gb_mm2s_mailbox *m=ctx;if(!m||(old!=m->frame[0]&&old!=m->frame[1]))return -1;
 return transact(m,3u|(old==m->frame[1]?4u:0u));
}
