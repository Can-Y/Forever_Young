#ifndef AX7020_NES_SAVE_LINUX_H
#define AX7020_NES_SAVE_LINUX_H
#include <stdint.h>
/* Mutating hardware callbacks return 0 for acknowledged success, 1 for a
 * definite rejection, 2 for unknown outcome. lease returns 0 only while the
 * caller exclusively owns the core and DDR. */
struct nes_save_ops {
 void *ctx;
 int (*lease)(void *);
 int (*status)(void *,unsigned *);
 int (*pause)(void *);
 int (*read)(void *,unsigned,uint8_t *);
 int (*clear_dirty)(void *);
 int (*resume)(void *);
 int (*held)(void *,unsigned *);
 int (*write)(void *,unsigned,uint8_t);
};
struct nes_linux_save {struct nes_save_ops ops;const char *directory;char name[33];unsigned battery;int quarantined;};
int nes_linux_save_init(struct nes_linux_save *,const struct nes_save_ops *,const char *,const char *,unsigned battery);
/* 0: clean or committed; -1: definite failure with core state intact;
 * -2: unknown outcome, no further reset/switch permitted. */
int nes_linux_save_commit(struct nes_linux_save *);
/* Call while the core is held and before starting the ROM. Loads .SAV or the
 * legacy .BAK, or zero-initializes a new save when no incomplete .TMP exists.
 * A partial hardware write is quarantined. */
int nes_linux_save_restore(struct nes_linux_save *);
#endif
