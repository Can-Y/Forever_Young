#ifndef MENU_ASYNC_H
#define MENU_ASYNC_H
#include <stdint.h>
int menu_async_start(int (*scan)(unsigned), uint64_t (*count)(unsigned));
int menu_async_state(unsigned core);
int menu_async_count(unsigned core,uint64_t *out);
int menu_async_join(void);
#ifdef TV18_INDEX
void menu_async_prefer(unsigned slot);
void menu_async_checkpoint(void);
#endif
#endif
