#ifndef FW_SHA256_H
#define FW_SHA256_H
#include <stdint.h>
#include <stddef.h>
typedef struct {uint32_t h[8];uint64_t bits;unsigned used;unsigned char block[64];} fw_sha256;
void fw_sha256_init(fw_sha256 *);
void fw_sha256_update(fw_sha256 *,const unsigned char *,size_t);
void fw_sha256_finish(fw_sha256 *,unsigned char[32]);
#endif
