#ifndef AX7020_GBA_PATHS_POSIX_H
#define AX7020_GBA_PATHS_POSIX_H
#include <stdint.h>
struct gba_linux_paths {char key[9];uint8_t digest[32];char directory[1024];char filename[13];};
/* Hashes a stable /games/GBA file and claims the existing firmware's index.
 * Caller must serialize volume, core and the subsequent ROM load through the
 * provided lease; it must not call this for games without persistent saves. */
int gba_paths_prepare(const char *root,const char *rom_name,void *ctx,int (*lease)(void *),struct gba_linux_paths *out);
int gba_paths_prepare_at(const char *game_root,const char *save_root,const char *rom_name,void *ctx,int (*lease)(void *),struct gba_linux_paths *out);
#endif
