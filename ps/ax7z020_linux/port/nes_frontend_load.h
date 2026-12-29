#ifndef NES_FRONTEND_LOAD_H
#define NES_FRONTEND_LOAD_H
#include "nes_rom_commit.h"
/* load_save must read a valid 8192-byte save or deliberately initialize a
 * new one before returning zero. It must reject uncertain/corrupt saves. */
struct nes_frontend_loader {
 const char *rom_directory;
 const struct nes_rom_commit_ops *commit_ops;
 int (*load_save)(void *,const char *,unsigned char *,unsigned);
 void *save_context;
};
/* Returns 0 success, -1 no hardware mutation, -2 hardware state uncertain. */
int nes_frontend_load(struct nes_frontend_loader *,unsigned core,const char *name);
#endif
