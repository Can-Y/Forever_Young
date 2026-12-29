#ifndef AX7020_GBA_INDEX_POSIX_H
#define AX7020_GBA_INDEX_POSIX_H
/* Match the bare-metal saves/GBA/INDEX/<8 hex>.IDX contract. lease returns 0
 * while the caller owns the volume and hardware state. Returns 1 on an index
 * digest collision, -1 on untrusted path, pre-existing unindexed save, I/O,
 * lease loss or uncertain durability. Never overwrites an existing index. */
int gba_index_claim(const char *volume_root,const char key[9],const unsigned char digest[32],void *ctx,int (*lease)(void *));
#endif
