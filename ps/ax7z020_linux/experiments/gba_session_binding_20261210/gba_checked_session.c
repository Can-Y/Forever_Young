#include "gba_checked_session.h"
#include "gba_preflight.h"
#include "gba_save_policy_posix.h"
int gba_checked_session_start(struct gba_linux_session *s,const char *name){struct gba_frontend_loader *f;struct gba_rom_stage *hw;
 struct gba_save_policy policy;
 if(!s||!(f=s->frontend)||!(hw=f->hw)||!hw->lease||!f->directory)return -1;
 if(hw->quarantined)return -2;
 if(gba_save_policy_posix(f->directory,name,&policy))return -1;
 f->save_kind=policy.kind;f->save_bytes=policy.bytes;
 if(gba_preflight(f->directory,name,f->save_kind,f->save_bytes,hw->ctx,hw->lease))return -1;
 return gba_linux_session_start(s,name);
}
