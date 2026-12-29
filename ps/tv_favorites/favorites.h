#pragma once
#include <stdint.h>
struct console_input;
enum { FAV_VIEW=255, FAV_PAGE=6, FAV_MAX=1024 };
struct favorite_game { char core[25],file[65]; };
void favorites_open(const char *directory,uint32_t levels);
int favorites_visible(void);
unsigned favorites_size(void);
unsigned favorites_selected(void);
int favorites_marked(unsigned slot,const char *name);
const struct favorite_game *favorites_get(unsigned i);
unsigned favorites_resolve(unsigned i,unsigned *index);
unsigned favorites_priority(void);
int favorites_input(struct console_input *u,uint32_t levels,int repeating,int *rc);
int favorites_return(struct console_input *u,uint32_t levels);
int favorites_art(uint64_t now);
