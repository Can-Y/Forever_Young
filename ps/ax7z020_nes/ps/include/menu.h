#ifndef AX7Z020_NES_MENU_H
#define AX7Z020_NES_MENU_H
#include <stdint.h>
#ifdef _WIN32
#define API __declspec(dllexport)
#else
#define API
#endif

#define MENU_PAGE_SIZE 18u
#define MENU_COLUMNS 6u
#define MENU_NAME_MAX 32u
#define MENU_UP 1u
#define MENU_DOWN 2u
#define MENU_PAGE_PREV 4u /* physical Y */
#define MENU_PAGE_NEXT 8u /* physical X */
#define MENU_CONFIRM 16u /* physical A */
#define MENU_BACK 32u /* physical B */
#define MENU_LEFT 64u
#define MENU_RIGHT 128u

API void menu_reset(void);
/* Set the game-list format. Core 1 is NES, 2 is GB, 3 is GBA, 4 is SNES. */
API int menu_select_core(unsigned core);
API unsigned menu_core(void);
API void menu_reload_begin(void);
API int menu_add(const char *name);
API int menu_input(uint32_t buttons);
API void menu_sync_input(uint32_t buttons);
API uint32_t menu_selected(void);
#ifdef AX7020_MENU_MEMORY
/* Restore only a validated index. The caller reloads its label page. */
API int menu_restore_selection(uint32_t index);
#endif
API uint32_t menu_count(void);
API const char *menu_name(uint32_t index);
API const char *menu_display_name(uint32_t index);
API void menu_set_status(const char *text);
API const char *menu_status(void);
/* Negative hides the bar; otherwise progress is clamped to 0..100. */
API void menu_set_progress(int percent);
API int menu_progress(void);
API int menu_scale_enabled(void);
API unsigned menu_theme(void);
/* Pixels are 0x00RRGGBB; stride is measured in pixels. */
API void menu_render(uint32_t *pixels, uint32_t width, uint32_t height, uint32_t stride);
#endif
