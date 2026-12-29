#ifndef GBA_SAVE_KEY_H
#define GBA_SAVE_KEY_H
#include <stdint.h>
#include <stddef.h>
/* read_at must read exactly n bytes; claim must atomically persist key->all
 * 32 digest bytes or report existing identical/conflicting entry. A missing,
 * corrupt, non-durable or failed index must fail closed. Caller guarantees
 * ROM file contents stay unchanged for the whole read and subsequent load. */
typedef struct {
 void *ctx;
 int (*read_at)(void *,uint32_t,void *,size_t);
 /* 0=new durable entry or existing exact match; 1=collision; -1=I/O error */
 int (*claim)(void *,const char key[9],const unsigned char digest[32]);
} gba_save_key_ops;
/* Hash all raw file bytes, including any copier header. Returns 0 success,
 * 1 collision, -1 bad argument/I/O. No key is returned on failure. */
int gba_save_key_for_rom(const gba_save_key_ops *,uint32_t size,char key[9],unsigned char digest[32]);
/* Separate deterministic formatter for index validation and collision tests. */
void gba_save_key_format(const unsigned char digest[32],char key[9]);
#endif
