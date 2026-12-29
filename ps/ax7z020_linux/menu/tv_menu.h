#ifndef AX7020_TV_MENU_H
#define AX7020_TV_MENU_H
#include <stdint.h>
uint32_t tv_inventory_revision(void);
int tv_chinese(void);
void tv_toggle_language(void);
int64_t tv_slot_index(int distance);
void tv_scroll(int offset);
struct tv_slot { int x, y, w, h; };
struct tv_slot tv_cover_slot(int distance);
#endif
