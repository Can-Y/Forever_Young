#include "gba_menu_frontend.h"
#include <string.h>

static struct gba_rom_stage *session_stage(struct gba_menu_frontend *m)
{
    if (!m || !m->session || !m->session->frontend)
        return 0;
    return m->session->frontend->hw;
}

static int return_empty(const struct gba_frontend_return *r)
{
    return r && !r->local.ctx && !r->local.guard && !r->local.clock &&
           !r->ctx && !r->guard && !r->clock && !r->wait && !r->timeout &&
           !r->active && !r->done && !r->failed;
}

static int return_ready(const struct gba_frontend_return *r)
{
    return r && !return_empty(r) && r->guard && r->clock && r->wait &&
           r->timeout && r->local.guard && r->local.clock;
}

int gba_menu_frontend_init(struct gba_menu_frontend *m,
                           struct gba_linux_session *session,
                           struct gba_frontend_return *local_return)
{
    if (!m || !session || !session->frontend || !session->frontend->hw ||
        !session->identity_and_lease || !local_return)
        return -1;
    memset(m, 0, sizeof *m);
    m->session = session;
    m->local_return = local_return;
    return 0;
}

void gba_menu_frontend_ops_init(struct console_frontend_ops *ops)
{
    if (!ops)
        return;
    ops->ready = gba_menu_frontend_ready;
    ops->switch_core = gba_menu_frontend_switch;
    ops->load = gba_menu_frontend_load;
    ops->save = gba_menu_frontend_save;
    ops->stop = gba_menu_frontend_stop;
}

int gba_menu_frontend_ready(void *v, unsigned core)
{
    struct gba_menu_frontend *m = v;
    struct gba_rom_stage *hw = session_stage(m);

    if (core != 3 || !hw || m->failed || hw->quarantined ||
        !m->local_return || m->local_return->failed)
        return 0;
    if (return_ready(m->local_return)) {
        if (m->local_return->guard(m->local_return->ctx) != 1)
            return 0;
    } else if (!return_empty(m->local_return)) {
        return 0;
    }
    if (m->session->identity_and_lease(m->session->ctx) != 1)
        return 0;
    if (hw->lease && hw->lease(hw->ctx))
        return 0;
    return 1;
}

int gba_menu_frontend_switch(void *v, unsigned old_core, unsigned new_core)
{
    (void)v;
    (void)old_core;
    (void)new_core;
    return -1;
}

int gba_menu_frontend_load(void *v, unsigned core, const char *name)
{
    struct gba_menu_frontend *m = v;
    int rc;

    if (!m || !m->session || core != 3 || !name || !*name)
        return -1;
    if (m->failed)
        return -2;
    rc = gba_checked_session_start(m->session, name);
    if (!rc || rc == -1)
        return rc;
    m->failed = 1;
    return -2;
}

int gba_menu_frontend_save(void *v, unsigned core)
{
    struct gba_menu_frontend *m = v;
    int rc;

    if (!m || !m->local_return)
        return -1;
    if (m->failed)
        return -2;
    if (!return_ready(m->local_return))
        return -1;
    rc = gba_frontend_return_save(m->local_return, core);
    if (rc)
        m->failed = 1;
    return rc;
}

int gba_menu_frontend_stop(void *v, unsigned core)
{
    struct gba_menu_frontend *m = v;
    int rc;

    if (!m || !m->local_return)
        return -1;
    if (m->failed)
        return -2;
    if (!return_ready(m->local_return))
        return -1;
    rc = gba_frontend_return_stop(m->local_return, core);
    if (rc)
        m->failed = 1;
    return rc;
}
