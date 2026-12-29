#include "gba_save_linux.h"
#include "save_posix.h"
#include "gba_sram_store.h"
#include <string.h>

#define DIRTY 0x80000000u
#define RANGE_FAULT 0x40000000u
#define LENGTH_MASK 0x3ffffu
int gba_linux_save_init(struct gba_linux_save *s,const struct gba_linux_save_ops *o,const char *directory,const char *name,unsigned kind){
 if(!s||!o||!o->exchange||!o->lease||!o->invalidate||!o->clean||!directory||!name||kind<1||kind>3)return -1;
 s->ops=*o;s->directory=directory;s->filename=name;s->kind=kind;s->size=0;s->quarantined=0;s->busy=0;return 0;
}
static int lease_bad(struct gba_linux_save *s){if(!s->ops.lease(s->ops.ctx))return 0;if(s->busy)s->quarantined=1;return 1;}
static int cmd(struct gba_linux_save *s,unsigned op,unsigned *value){int r=s->ops.exchange(s->ops.ctx,op,0,value);
 if(r==0)return 0;
 if(r!=1)s->quarantined=1;
 return -1;}
static int preflight(struct gba_linux_save *s,size_t size){unsigned cap,kind;
 if(!s||s->quarantined||s->busy||!s->ops.exchange||!s->ops.lease||!s->ops.invalidate||!s->ops.clean||
    !((s->kind==1&&(size==32768u||size==65536u))||(s->kind==2&&(size==512u||size==8192u))||
      (s->kind==3&&(size==65536u||size==131072u))))return -1;
 s->size=size;
 if(lease_bad(s)||cmd(s,1,&cap)||cap!=0x10004u||cmd(s,0x1b,&kind)||kind!=s->kind)return -1;
 return 0;
}
static int snapshot(struct gba_linux_save *s,int restoring,int need_dirty){unsigned kind,status,save;
 if(lease_bad(s)||cmd(s,0x1b,&kind)||kind!=s->kind||cmd(s,0x15,&status))return -1;
 if(restoring ? ((status&9u)!=1u || (status&0xc0u)) : ((status&0x38u)!=0x38u || (status&0xc0u)))return -1;
 if(cmd(s,9,&save)||(save&RANGE_FAULT)||(save&LENGTH_MASK)!=s->size)return -1;
 if((restoring&&(save&DIRTY))||(need_dirty&&!(save&DIRTY)))return -1;
 return 0;
}
static int paused(void *ctx){return snapshot(ctx,0,1);}
static int stopped(void *ctx){return snapshot(ctx,1,0);}
static int invalidate(void *ctx,const void *p,size_t n){struct gba_linux_save *s=ctx;return lease_bad(s)||s->ops.invalidate(s->ops.ctx,p,n);}
static int clean(void *ctx,const void *p,size_t n){struct gba_linux_save *s=ctx;return lease_bad(s)||s->ops.clean(s->ops.ctx,p,n);}
static int replace(void *ctx,const uint8_t *p,size_t n){struct gba_linux_save *s=ctx;int r;
 if(lease_bad(s))return -1;
 r=save_posix_commit(s->directory,s->filename,p,n);
 if(r==-2)s->quarantined=1;
 return r;}
static int read_save(void *ctx,uint8_t *p,size_t n){struct gba_linux_save *s=ctx;char name[256];size_t len;int r;
 if(lease_bad(s))return -1;
 r=save_posix_load(s->directory,s->filename,p,n);
 if(r!=1)return r;
 len=strlen(s->filename);
 if(len<5||len>=sizeof name||s->filename[len-4]!='.'||
    (s->filename[len-3]!='s'&&s->filename[len-3]!='S')||
    (s->filename[len-2]!='a'&&s->filename[len-2]!='A')||
    (s->filename[len-1]!='v'&&s->filename[len-1]!='V'))return -1;
 memcpy(name,s->filename,len-4);memcpy(name+len-4,".BAK",5);
 if(lease_bad(s))return -1;
 r=save_posix_load(s->directory,name,p,n);
 if(r!=1)return r;
 memcpy(name+len-4,".TMP",5);
 if(lease_bad(s))return -1;
 /* An orphan TMP is an ambiguous first save; do not initialise blank RAM. */
 r=save_posix_load(s->directory,name,p,n);
 return r==1?1:-1;
}
static int commit(void *ctx){struct gba_linux_save *s=ctx;unsigned ignored;
 if(snapshot(s,0,1))return s->quarantined?2:1;
 return cmd(s,0x1a,&ignored) ? (s->quarantined?2:1) : 0;
}
static void setup(struct gba_linux_save *s,gba_sram_ops *o){o->ctx=s;o->paused_and_drained=paused;o->stopped_for_load=stopped;
 o->invalidate=invalidate;o->clean=clean;o->replace_atomic=replace;o->read_exact=read_save;o->commit=commit;}
int gba_linux_save_commit(struct gba_linux_save *s,const uint32_t *words,uint8_t *scratch,size_t size){gba_sram_ops o;unsigned status,save;int r;
 if(preflight(s,size))return -1;
 s->busy=1;setup(s,&o);
 if(lease_bad(s)||cmd(s,0x15,&status)||(status&0x38u)!=0x38u||(status&0xc0u)||
    cmd(s,9,&save)||(save&RANGE_FAULT)||(save&LENGTH_MASK)!=size){s->busy=0;return -1;}
 if(!(save&DIRTY)){s->busy=0;return 1;}
 r=gba_sram_save(&o,words,scratch,size);
 if(r==GBA_SRAM_OK && (lease_bad(s)||cmd(s,9,&save)||(save&(DIRTY|RANGE_FAULT))||(save&LENGTH_MASK)!=size)){s->quarantined=1;r=GBA_SRAM_COMMIT_UNKNOWN;}
 if(r==GBA_SRAM_COMMIT_UNKNOWN)s->quarantined=1;
 s->busy=0;return r==GBA_SRAM_OK?0:-1;
}
int gba_linux_save_restore(struct gba_linux_save *s,uint32_t *words,uint8_t *scratch,size_t size){gba_sram_ops o;int r;
 if(preflight(s,size))return -1;
 s->busy=1;setup(s,&o);r=gba_sram_restore(&o,words,scratch,size);s->busy=0;
 if(r!=GBA_SRAM_OK){s->quarantined=1;return -1;}return 0;
}
