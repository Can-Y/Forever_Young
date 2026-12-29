#include "gba_sram_store.h"

static int valid(const gba_sram_ops *ops, const void *words,
                 const uint8_t *scratch, size_t size)
{
 uintptr_t a=(uintptr_t)words,b=(uintptr_t)scratch;size_t span;
 if(!ops || !words || !scratch || !size || size>131072u || (a&3u))return 0;
 span=size*sizeof(uint32_t);
 if(a>UINTPTR_MAX-span || b>UINTPTR_MAX-size)return 0;
 return a+span<=b || b+size<=a;
}

int gba_sram_save(const gba_sram_ops *ops, const uint32_t *words,
                  uint8_t *scratch, size_t size)
{
 size_t i; int result;
 if(!valid(ops,words,scratch,size) || !ops->paused_and_drained ||
    !ops->invalidate || !ops->replace_atomic || !ops->commit)
  return GBA_SRAM_BAD_ARGUMENT;
 if(ops->paused_and_drained(ops->ctx)!=0)return GBA_SRAM_NOT_SAFE;
 if(ops->invalidate(ops->ctx,words,size*sizeof(*words))!=0)return GBA_SRAM_IO_ERROR;
 for(i=0;i<size;i++)scratch[i]=(uint8_t)words[i];
 if(ops->replace_atomic(ops->ctx,scratch,size)!=0)return GBA_SRAM_IO_ERROR;
 result=ops->commit(ops->ctx);
 if(result==0)return GBA_SRAM_OK;
 return result==1 ? GBA_SRAM_COMMIT_REJECTED : GBA_SRAM_COMMIT_UNKNOWN;
}

int gba_sram_restore(const gba_sram_ops *ops, uint32_t *words,
                     uint8_t *scratch, size_t size)
{
 size_t i; int result;
 if(!valid(ops,words,scratch,size) || !ops->stopped_for_load ||
    !ops->read_exact || !ops->clean)return GBA_SRAM_BAD_ARGUMENT;
 if(ops->stopped_for_load(ops->ctx)!=0)return GBA_SRAM_NOT_SAFE;
 result=ops->read_exact(ops->ctx,scratch,size);
 if(result!=0 && result!=1)return GBA_SRAM_IO_ERROR;
 if(result==1)for(i=0;i<size;i++)scratch[i]=0xff;
 for(i=0;i<size;i++)words[i]=scratch[i];
 if(ops->clean(ops->ctx,words,size*sizeof(*words))!=0)return GBA_SRAM_IO_ERROR;
 return GBA_SRAM_OK;
}
