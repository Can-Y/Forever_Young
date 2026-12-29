#ifndef NGP_STORE_H
#define NGP_STORE_H
#include <stdint.h>
/* Caller owns the immutable original and its validated SHA-256 digest. */
typedef struct {
    const uint8_t *original;
    uint32_t bytes;
    uint8_t sha256[32];
    const char *path;
} ngp_store;
/* Missing file means a new cart. A damaged or mismatched file fails closed. */
int ngp_restore(const ngp_store *, uint8_t *out);
int ngp_commit(void *store,const uint8_t *cart,uint32_t bytes,uint64_t dirty);
#endif
