#ifndef AX_MENU_IMPORT_H
#define AX_MENU_IMPORT_H
#include <stdint.h>
int import_neo_allowed(const char *name, unsigned size, const unsigned char *digest);
void tv_import_screen(uint32_t *pixels,const char *ip,const char *code,unsigned progress,unsigned count,unsigned version);
void firmware_booted(void);
void tv_update_screen(uint32_t *,unsigned,unsigned);
/* A 31-bit change mask cannot share a signed status code. */
unsigned game_import_changes(void);
#define GAME_IMPORT_CATALOG (1u<<31)
#define GAME_IMPORT_REDRAW 256
/* home 2 waits for indexing. 0 pass, 1 consume, 2 closed, 3 closed with changes. */
int game_import_poll(unsigned home,unsigned buttons,uint32_t *pixels);
void menu_invalidate_cores(unsigned mask);
#endif
