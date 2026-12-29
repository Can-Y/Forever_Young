#ifndef MENU_COVERS_H
#define MENU_COVERS_H
#include <stdint.h>
void menu_draw_covers(uint32_t *pixels,uint32_t width,uint32_t height,uint32_t stride);
void menu_covers_reset(void);
int menu_cover_pump(void);
#endif
