#include "sms_read_stop.h"
static int valid(sms_read_stop *s){return s&&s->read32&&s->write32&&s->valid&&s->core_held&&s->hardware_proof_ready&&s->valid(s->ctx)==1;}
int sms_read_stop_begin(sms_read_stop *s){uint32_t v;
 if(!valid(s)||(s->mm2s_base&3u)||(s->capture_regs&3u))return -1;
 s->hold_completed=0;s->mm_samples=0;s->rom_samples=0;
 v=s->read32(s->ctx,s->mm2s_base);s->write32(s->ctx,s->mm2s_base,v&~1u);return 0;
}
int sms_read_stop_hold_completed(sms_read_stop *s){if(!valid(s))return -1;s->hold_completed=1;return 0;}
int sms_read_stop_mm2s(sms_read_stop *s){uint32_t status,taps;
 if(!valid(s))return -1;
 status=s->read32(s->ctx,s->mm2s_base+4u);taps=s->read32(s->ctx,s->capture_regs+8u);
 if((status&0xff0u)||(taps&2u))return -1;
 if(!(status&1u)||!(taps&1u)||s->hardware_proof_ready(s->ctx)!=1){s->mm_samples=0;return 0;}
 if(s->mm_samples<16)s->mm_samples++;
 return s->mm_samples>=16;
}
int sms_read_stop_rom(sms_read_stop *s){uint32_t taps;
 if(!valid(s))return -1;
 if(!s->hold_completed)return 0;
 if(s->core_held(s->ctx)!=1)return -1;
 taps=s->read32(s->ctx,s->capture_regs+8u);
 if(taps&8u)return -1;
 if(!(taps&4u)||s->hardware_proof_ready(s->ctx)!=1){s->rom_samples=0;return 0;}
 if(s->rom_samples<16)s->rom_samples++;
 return s->rom_samples>=16;
}
