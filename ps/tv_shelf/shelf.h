#pragma once
#include <stdint.h>
enum { SHELF_ITEMS=7, SHELF_W=220, SHELF_H=254 };
/* All indices are library slots, never hardware backend numbers. */
const char *shelf_index_name(unsigned slot,unsigned index);
void shelf_advance(unsigned slot,int delta);
int shelf_update(unsigned slot,uint64_t now);
void shelf_invalidate(void);
void shelf_cancel(void);
void shelf_draw(uint32_t *fb,unsigned pitch,unsigned slot,unsigned ordinal,int x,int y);
int shelf_has_art(unsigned slot,unsigned ordinal);
unsigned shelf_first(unsigned slot);
void shelf_scroll(int shift);
void shelf_cards_reset(void);
