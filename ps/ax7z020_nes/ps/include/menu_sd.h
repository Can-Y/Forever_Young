#ifndef AX7Z020_NES_MENU_SD_H
#define AX7Z020_NES_MENU_SD_H
#include "menu.h"
/* Scan the root of PS SD volume 0. Returns zero on success. */
int menu_scan_sd(void);
API int menu_scan_sd_for_core(unsigned core);
/* Build the filtered list ahead of core selection. The scan is performed
 * here, not on the first game-list entry. */
API int menu_prewarm_sd_for_core(unsigned core);
API uint64_t menu_cached_rom_count(unsigned core);
int menu_refresh_page(void);
const char *menu_index_name(uint32_t index);
API int menu_sd_last_error(void);
#endif
