#include "../../common/core_count.h"
#include "console_frontend.h"
#include "core_packages.h"
#include "k02.h"
#include <string.h>
#ifdef TV11_AUDIO9
#include "audio9.h"
#endif
#include "menu.h"
#include "menu_sd.h"
#include "menu_covers.h"
#if defined(__GNUC__)
__attribute__((weak))
#endif
int menu_index_available(unsigned core) {(void)core;return 1;}
int console_frontend_init(struct console_frontend *c,const struct console_frontend_ops *ops,void *ctx,unsigned active) {
    if(!c || !ops || !ops->ready || !ops->switch_core || !ops->load || !ops->save || !ops->stop || active<1 || active>AX7020_CORE_COUNT) return -1;
    c->ops=ops;c->ctx=ctx;c->state=CONSOLE_CORE_MENU;c->active=active;return 0;
}
int console_frontend_select(struct console_frontend *c,unsigned core) {
    int rc;
    if(!c || !c->ops || c->state!=CONSOLE_CORE_MENU || core<1 || core>package_count()) return -1;
    if(c->ops->ready(c->ctx,package_backend(core))!=1)return -1;
    rc=menu_index_available(core);
    if(rc!=1){menu_set_status(rc==0?"SCANNING GAMES":"GAME SCAN FAILED");return -1;}
#ifdef AX7020_CORE_PACKAGES
    rc=package_switch(c,core);
    if(rc)return rc;
#else
    if(core!=c->active) {
        rc=c->ops->switch_core(c->ctx,c->active,core);
        if(rc) {if(rc!=-1)c->state=CONSOLE_QUARANTINED;return rc;}
        c->active=core;
    }
#endif
    if(menu_scan_sd_for_core(core))return -1;
    menu_covers_reset();c->state=CONSOLE_GAME_LIST;return 0;
}
int console_frontend_load(struct console_frontend *c) {
    const char *name;int rc;
    if(!c || !c->ops || c->state!=CONSOLE_GAME_LIST)return -1;
    if(c->active==5 && k02_psx() && !k02_reserve_start()){
        /* HALT is terminal on R5c. Go through the same lease, idle proof,
           manager and input bind callbacks as a normal external switch.
           Re-read the selection only after rebuilding the single-disc list. */
        unsigned slot=package_active();
        extern void menu_restore_scale(int);
        int saved_scale=menu_scale_enabled();
        char wanted[65];
        const char *selected_name=menu_index_name(menu_selected());
        if(!selected_name || !k02_known(selected_name) || strlen(selected_name)>=sizeof wanted)return -1;
        strcpy(wanted,selected_name);
        if(!slot || c->ops->ready(c->ctx,3)!=1 || c->ops->ready(c->ctx,5)!=1)return -1;
        if(console_frontend_back(c))return -1;
        rc=package_switch(c,3);
        if(rc)return rc;
        rc=console_frontend_select(c,slot);
        if(rc)return rc;
        if(c->active!=5 || package_active()!=slot || !k02_reserve_start())return -1;
        /* Reconfiguration rebuilds the list. Restore by full CUE name. */
        unsigned idx=0;
        for(;idx<menu_count();idx++){
            const char *candidate=menu_index_name(idx);
            if(candidate && !strcmp(candidate,wanted))break;
        }
        if(idx>=menu_count() || (idx!=menu_selected() && menu_restore_selection(idx)))return -1;
        if(!menu_index_name(menu_selected()) || strcmp(menu_index_name(menu_selected()),wanted))return -1;
        menu_restore_scale(saved_scale);
        (void)menu_refresh_page();
        puts("K02B_RECONFIGURED via=GBA");
    }
    name=menu_index_name(menu_selected());if(!name)return -1;
    rc=c->ops->load(c->ctx,c->active,name);
    if(rc){if(rc!=-1)c->state=CONSOLE_QUARANTINED;return rc;}
    c->state=CONSOLE_GAME;return 0;
}
int console_frontend_return(struct console_frontend *c) {
    int rc;
    if(!c || !c->ops || c->state!=CONSOLE_GAME)return -1;
    rc=c->ops->save(c->ctx,c->active);
    if(rc){if(rc!=-1)c->state=CONSOLE_QUARANTINED;return rc;}
#ifdef TV11_AUDIO9
    a9_finish();
#endif
    rc=c->ops->stop(c->ctx,c->active);
    if(rc){c->state=CONSOLE_QUARANTINED;return rc;}
    /* Covers can arrive over Ethernet during play. Retry missing slots. */
    if(c->active==6u)menu_covers_reset();
    c->state=CONSOLE_GAME_LIST;return 0;
}
int console_frontend_back(struct console_frontend *c) {
    if(!c || !c->ops || c->state!=CONSOLE_GAME_LIST)return -1;
    menu_covers_reset();c->state=CONSOLE_CORE_MENU;return 0;
}
