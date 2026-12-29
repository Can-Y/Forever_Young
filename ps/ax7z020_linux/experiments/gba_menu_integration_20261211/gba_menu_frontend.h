#ifndef GBA_MENU_FRONTEND_H
#define GBA_MENU_FRONTEND_H

#include "console_frontend.h"
#include "gba_checked_session.h"
#include "gba_frontend_return.h"

/* GBA-only console_frontend binding. Cross-core switching remains refused;
 * the caller owns the verified session, video transaction and hardware lease. */
struct gba_menu_frontend {
    struct gba_linux_session *session;
    struct gba_frontend_return *local_return;
    int failed;
};

int gba_menu_frontend_init(struct gba_menu_frontend *,
                           struct gba_linux_session *,
                           struct gba_frontend_return *);
void gba_menu_frontend_ops_init(struct console_frontend_ops *);

int gba_menu_frontend_ready(void *, unsigned);
int gba_menu_frontend_switch(void *, unsigned, unsigned);
int gba_menu_frontend_load(void *, unsigned, const char *);
int gba_menu_frontend_save(void *, unsigned);
int gba_menu_frontend_stop(void *, unsigned);

#endif
