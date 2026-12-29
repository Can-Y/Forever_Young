#include "gba_resident_save.h"
#include "gba_save_layout.h"
#include <string.h>
int gba_resident_save_prepare(struct gba_resident_save *s,const char *game_root,const char *save_root,const char *name,void *ctx,int (*lease)(void *)){
 if(!s)return -1;
 memset(s,0,sizeof(*s));
 if(gba_paths_prepare_at(game_root,save_root,name,ctx,lease,&s->paths))return -1;
 s->prepared=1;return 0;
}
int gba_resident_save_restore(struct gba_resident_save *s,void *data,size_t window,unsigned kind,size_t size,const struct gba_linux_save_ops *ops){
 uint32_t *words;size_t span;
 if(!s||!s->prepared||!ops||size>sizeof(s->scratch))return -1;
 s->ready=0;
 if(gba_save_layout(data,window,kind,size,&words,&span)||
    gba_linux_save_init(&s->save,ops,s->paths.directory,s->paths.filename,kind)||
    gba_linux_save_restore(&s->save,words,s->scratch,size))return -1;
 (void)span;s->data=data;s->window=window;s->kind=kind;s->size=size;s->ready=1;return 0;
}
int gba_resident_save_attach(struct gba_resident_save *s,struct gba_switch_stop_linux *stop,struct gba_abi4_platform *p,struct gba_linux_capture *c,gba_capture_poll *poll,void *ctx,int (*clock)(void *,uint64_t *),uint64_t timeout){
 if(!s||!s->ready)return -1;
 return gba_switch_stop_linux_init_mapped(stop,p,c,poll,&s->save,s->data,s->window,s->kind,s->size,s->scratch,sizeof(s->scratch),ctx,clock,timeout);
}
