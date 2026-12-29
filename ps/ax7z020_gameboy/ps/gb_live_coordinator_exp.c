#include "gb_live_coordinator_exp.h"
enum { CAPTURE=0, SWAP=1, RELEASE=2, FAILED=3 };
int gb_live_coordinator_step_exp(gb_live_coordinator_exp *p,const gb_capture_io *io,uint32_t cap,uint32_t dma){
 int rc;uint32_t old;
 if(!p||!io||!p->swap||p->front==p->back||p->phase>=FAILED)return GB_CAPTURE_INVALID;
 if(p->phase==CAPTURE){
  rc=gb_manual_capture_step_exp(&p->capture,io,cap,dma,p->back,p->begin,p->end,0);
  if(rc==GB_CAPTURE_PENDING)return rc;
  if(rc!=GB_CAPTURE_OK){p->phase=FAILED;return GB_CAPTURE_FAULT;}
  if(p->initial){p->initial=0;p->phase=RELEASE;return GB_CAPTURE_PENDING;}
  p->phase=SWAP;return GB_CAPTURE_PENDING;
 }
 if(p->phase==SWAP){
  /* A display switch may span many polls. If the retained capture becomes
   * unstable, quarantine both buffers; never reuse the old display buffer. */
  rc=gb_manual_capture_step_exp(&p->capture,io,cap,dma,p->back,p->begin,p->end,0);
  if(rc!=GB_CAPTURE_OK){p->phase=FAILED;return GB_CAPTURE_FAULT;}
  rc=p->swap(p->ctx,p->back,p->front);
  if(rc>0)return GB_CAPTURE_PENDING;
  if(rc<0){p->phase=FAILED;return GB_CAPTURE_FAULT;}
  rc=gb_manual_capture_step_exp(&p->capture,io,cap,dma,p->back,p->begin,p->end,0);
  if(rc!=GB_CAPTURE_OK){p->phase=FAILED;return GB_CAPTURE_FAULT;}
  old=p->front;p->front=p->back;p->back=old;p->phase=RELEASE;
  return GB_CAPTURE_OK;
 }
 rc=gb_manual_capture_step_exp(&p->capture,io,cap,dma,p->back,p->begin,p->end,1);
 if(rc!=GB_CAPTURE_PENDING){p->phase=FAILED;return GB_CAPTURE_FAULT;}
 if(p->capture.phase==2)p->phase=CAPTURE;
 return GB_CAPTURE_PENDING;
}
int gb_live_coordinator_park_step_exp(gb_live_coordinator_exp *p,const gb_capture_io *io,uint32_t cap,uint32_t dma){
 int rc;
 if(!p||!io)return GB_CAPTURE_INVALID;
 if(p->phase==RELEASE && p->capture.phase==5)return GB_CAPTURE_OK;
 rc=gb_live_coordinator_step_exp(p,io,cap,dma);
 if(rc!=GB_CAPTURE_PENDING && rc!=GB_CAPTURE_OK)return rc;
 return p->phase==RELEASE && p->capture.phase==5?GB_CAPTURE_OK:GB_CAPTURE_PENDING;
}
