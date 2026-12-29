#include "gb_frontend_loader.h"
#include "gb_loader_posix.h"

struct proxy {const struct gb_stage_mbc1_ops *ops; int touched,phase,failed;};
static int result(struct proxy *s,int rc,int phase){if(rc)s->failed=1;else s->phase=phase;return rc;}
static int reject(struct proxy *s){s->failed=1;return -1;}
static int begin(void *p,uint32_t n){struct proxy *s=p;if(s->failed||s->phase!=0)return reject(s);s->touched=1;return result(s,s->ops->begin(s->ops->context,n),1);}
static int copy(void *p,const uint8_t *b,uint32_t n){struct proxy *s=p;if(s->failed||s->phase!=1)return reject(s);s->touched=1;return result(s,s->ops->copy_rom(s->ops->context,b,n),2);}
static int word(void *p,uint32_t a,uint16_t v){struct proxy *s=p;if(s->failed||(s->phase!=2&&s->phase!=3))return reject(s);s->touched=1;return result(s,s->ops->word(s->ops->context,a,v),3);}
static int finish(void *p){struct proxy *s=p;if(s->failed||s->phase!=3)return reject(s);s->touched=1;return result(s,s->ops->finish(s->ops->context),4);}
static int start(void *p){struct proxy *s=p;if(s->failed||s->phase!=4)return reject(s);s->touched=1;return result(s,s->ops->start(s->ops->context),5);}

int gb_frontend_load(const char *dir,const char *name,uint8_t *scratch,uint32_t capacity,
 const struct gb_stage_mbc1_ops *ops,gb_stage_progress progress,void *ctx){
 struct proxy p;struct gb_stage_mbc1_ops wrapped;int rc;
 if(!dir||!name||!scratch||!ops||!ops->begin||!ops->copy_rom||!ops->word||!ops->finish||!ops->start)return -1;
 p.ops=ops;p.touched=0;p.phase=0;p.failed=0;
 wrapped.context=&p;wrapped.begin=begin;wrapped.copy_rom=copy;wrapped.word=word;wrapped.finish=finish;wrapped.start=start;
 rc=gb_loader_posix_load(dir,name,scratch,capacity,&wrapped,progress,ctx);
 if(!rc && p.phase==5 && !p.failed)return 0;
 return p.touched?-2:-1;
}
