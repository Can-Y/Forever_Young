#ifndef NES_SAVE_PREPARE_H
#define NES_SAVE_PREPARE_H
struct nes_save_directory {const char *directory;};
/* Loader callback: a missing save is zero-filled only when no interrupted
 * temporary save is present. Existing malformed saves are never replaced. */
int nes_save_prepare(void *,const char *,unsigned char *,unsigned);
#endif
