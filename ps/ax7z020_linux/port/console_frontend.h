#ifndef AX7020_CONSOLE_FRONTEND_H
#define AX7020_CONSOLE_FRONTEND_H
/* Backends own all PL/DDR quiescing and save-format details. Their switch/load
 * callbacks return 0 on success, -1 when the prior state is known intact,
 * or -2 when the hardware state is uncertain. No unverified core is ready. */
struct console_frontend_ops {
    int (*ready)(void *ctx, unsigned core);
    int (*switch_core)(void *ctx, unsigned old_core, unsigned new_core);
    int (*load)(void *ctx, unsigned core, const char *rom_name);
    int (*save)(void *ctx, unsigned core);
    int (*stop)(void *ctx, unsigned core);
};
enum console_frontend_state { CONSOLE_CORE_MENU=0, CONSOLE_GAME_LIST=1, CONSOLE_GAME=2, CONSOLE_QUARANTINED=3 };
struct console_frontend { const struct console_frontend_ops *ops; void *ctx; unsigned state, active; };
int console_frontend_init(struct console_frontend *, const struct console_frontend_ops *, void *, unsigned);
int console_frontend_select(struct console_frontend *, unsigned);
int console_frontend_load(struct console_frontend *);
int console_frontend_return(struct console_frontend *);
int console_frontend_back(struct console_frontend *);
#endif
