#include "../../common/core_count.h"
#include "console_input.h"
#ifdef AX7020_MENU_MEMORY
#include "menu_memory.h"
#endif
#ifdef AX7020_TV_MENU
#include "tv_menu.h"
#endif
#include "menu_covers.h"
#include "menu_sd.h"
#include "joystick.h"

int console_input_init(struct console_input *u,struct console_frontend *f,uint32_t buttons,unsigned ok) {
    if (!u || !f || !f->ops || f->state!=CONSOLE_CORE_MENU || f->active<1 || f->active>AX7020_CORE_COUNT) return -1;
    u->frontend=f;u->picker.selected=f->active-1;u->ok_previous=!!ok;
    core_picker_sync(&u->picker,buttons);return 0;
}

int console_input_step(struct console_input *u,uint32_t buttons,unsigned ok) {
    struct console_frontend *f;unsigned ok_edge;int rc,action;uint32_t before;
    if (!u || !(f=u->frontend) || !f->ops) return -1;
    ok_edge=!!ok && !u->ok_previous;u->ok_previous=!!ok;
    if (f->state==CONSOLE_CORE_MENU) {
#ifdef AX7020_TV_MENU
        if((buttons & (MENU_PAGE_NEXT|MENU_PAGE_PREV)) && !(u->picker.previous & (MENU_PAGE_NEXT|MENU_PAGE_PREV)))tv_toggle_language();
#endif
        action=core_picker_input(&u->picker,buttons);
        if (!action) return 0;
        rc=console_frontend_select(f,(unsigned)action);
        if (!rc) menu_sync_input(buttons);
        return rc;
    }
    if (f->state==CONSOLE_GAME_LIST) {
        before=menu_selected();action=menu_input(buttons);
        if (before/MENU_PAGE_SIZE!=menu_selected()/MENU_PAGE_SIZE) {
            if (menu_refresh_page()) return -1;
#ifndef AX7020_TV_MENU
            menu_covers_reset();
#endif
        }
#ifdef AX7020_MENU_MEMORY
        if(action==1 || action==2){
            menu_memory_step(u,CONSOLE_GAME_LIST,0);
            menu_memory_flush();
        }
#endif
        if (action==1) return console_frontend_load(f);
        if (action==2) {
            rc=console_frontend_back(f);
            if (!rc) core_picker_sync(&u->picker,buttons);
            return rc;
        }
        return 0;
    }
    if (f->state==CONSOLE_GAME) {
        if (!ok_edge) return 0;
        rc=console_frontend_return(f);
        if (!rc) menu_sync_input(buttons);
        return rc;
    }
    return -2;
}

int console_input_step_levels(struct console_input *u,uint32_t levels) {
    return console_input_step(u,joystick_levels_to_menu(levels),(levels>>8)&1u);
}
