#include "menu.h"
#include "../../../common/sega_media.h"
#include "core_picker.h"
#ifdef AX7020_CORE_PACKAGES
#include "core_packages.h"
#include <strings.h>
#include <string.h>
#endif

static char names[MENU_PAGE_SIZE][MENU_NAME_MAX + 1];
static char display_names[MENU_PAGE_SIZE][MENU_NAME_MAX - 3];
static uint32_t page_base;
static char status_text[MENU_NAME_MAX + 1];
static uint32_t count, selected, previous;
static int back_chord;
static int progress = -1;
static int scale_enabled;
void menu_restore_scale(int active){scale_enabled=!!active;}
static unsigned active_core=1u;

API void menu_reset(void) { count = 0; selected = 0; page_base=0; previous = 0; back_chord=0; status_text[0]=0; progress=-1; scale_enabled=0; active_core=1u; }
API int menu_select_core(unsigned core) { if(core<1u || core>CORE_PICKER_COUNT)return -1;menu_reset();active_core=core;return 0; }
API unsigned menu_core(void) {return active_core;}
API void menu_reload_begin(void) {page_base=(selected/MENU_PAGE_SIZE)*MENU_PAGE_SIZE;count=0;}
API int menu_scale_enabled(void) { return scale_enabled; }
API unsigned menu_theme(void) { return 1u; }
API void menu_sync_input(uint32_t buttons) { previous=buttons;back_chord=(buttons & MENU_BACK)!=0; }
API void menu_set_progress(int percent) { progress=percent<0 ? -1 : (percent>100 ? 100 : percent); }
API int menu_progress(void) {return progress;}
API void menu_set_status(const char *text) {
    unsigned i=0;
    if(text) while(i<MENU_NAME_MAX && text[i]) { status_text[i]=text[i];i++; }
    status_text[i]=0;
}
API const char *menu_status(void) { return status_text; }

static int upper(int c) { return (c >= 'a' && c <= 'z') ? c - 'a' + 'A' : c; }

API int menu_add(const char *name) {
    uint32_t n = 0, i, suffix;
    uint32_t slot;
    if (!name || count == UINT32_MAX) return 0;
    while (name[n]) {
        unsigned char c = (unsigned char)name[n];
        if (n == MENU_NAME_MAX || c < 32 || c > 126 || c == '/' || c == '\\') return 0;
        n++;
    }
    int sega = active_core==5u ? sega_media_mode(name) : SEGA_INVALID;
    suffix=(active_core==2u || sega>SEGA_SMS) ? 3u : 4u;
    int linear=0;
#ifdef AX7020_CORE_PACKAGES
    const struct core_package *pkg=package_get(package_active());
    if(active_core==5u && pkg && pkg->linear){
        const char *dot=strrchr(name,'.');
        if(!package_extension_matches(pkg,dot))return 0;
        suffix=(uint32_t)strlen(dot);
        linear=1;
    }
#endif
    if(n<=suffix || n-suffix>28u || name[n-suffix]!='.')return 0;
    if(active_core==2u) {
        if(upper(name[n-2])!='G' || upper(name[n-1])!='B')return 0;
    } else if(active_core==7u) {
        if(upper(name[n-3])!='G' || upper(name[n-2])!='B' || upper(name[n-1])!='C')return 0;
    } else if(active_core==3u) {
        if(upper(name[n-3])!='G' || upper(name[n-2])!='B' || upper(name[n-1])!='A')return 0;
    } else if(active_core==4u) {
        if(!((upper(name[n-3])=='S' && upper(name[n-2])=='F' && upper(name[n-1])=='C') ||
             (upper(name[n-3])=='S' && upper(name[n-2])=='M' && upper(name[n-1])=='C')))return 0;
    } else if(active_core==5u) {
        if(!linear && sega==SEGA_INVALID)return 0;
    } else if(active_core==6u) {
        if(!((upper(name[n-3])=='N' && upper(name[n-2])=='E' && upper(name[n-1])=='O') ||
             (upper(name[n-3])=='Z' && upper(name[n-2])=='I' && upper(name[n-1])=='P')))return 0;
    }
#ifdef AX7020_CORE_PACKAGES
    else if(pkg && !strcmp(pkg->id,"FDS")){
        if(!package_extension_matches(pkg,name+n-4))return 0;
    }
#endif
    else if(upper(name[n-3])!='N' || upper(name[n-2])!='E' || upper(name[n-1])!='S')return 0;
    if (count >= page_base && count-page_base < MENU_PAGE_SIZE) {
        slot=count-page_base;
        for (i = 0; i <= n; i++) names[slot][i] = name[i];
        for (i = 0; i < n-suffix; i++) display_names[slot][i] = name[i];
        display_names[slot][n-suffix]=0;
    }
    count++;
    return 1;
}

API int menu_input(uint32_t buttons) {
    uint32_t pressed = buttons & ~previous;
    uint32_t released = previous & ~buttons;
    previous = buttons;
    if (pressed & MENU_BACK) back_chord=0;
    if ((buttons & MENU_BACK) && (buttons & (MENU_LEFT|MENU_RIGHT))) {
        back_chord=1;
        if (buttons & MENU_LEFT) scale_enabled=0;
        if (buttons & MENU_RIGHT) scale_enabled=1;
        pressed &= ~(MENU_LEFT|MENU_RIGHT);
    }
    if (!count) return ((released & MENU_BACK) && !back_chord) ? 2 : 0;
    if ((pressed & MENU_UP) && selected >= MENU_COLUMNS) selected-=MENU_COLUMNS;
    else if ((pressed & MENU_DOWN) && selected + MENU_COLUMNS < count) selected+=MENU_COLUMNS;
#ifdef AX7020_TV_MENU
    else if ((pressed & MENU_LEFT) && count>=12 && !selected)selected=count-1;
    else if ((pressed & MENU_RIGHT) && count>=12 && selected==count-1)selected=0;
#endif
    else if ((pressed & MENU_LEFT) && selected > 0) selected--;
    else if ((pressed & MENU_RIGHT) && selected + 1 < count) selected++;
    else if (pressed & MENU_PAGE_PREV) selected = selected >= MENU_PAGE_SIZE ? selected - MENU_PAGE_SIZE : 0;
    else if (pressed & MENU_PAGE_NEXT) selected = selected + MENU_PAGE_SIZE < count ? selected + MENU_PAGE_SIZE : count - 1;
    if (pressed & MENU_CONFIRM) return 1;
    if ((released & MENU_BACK) && !back_chord) return 2;
    return 0;
}

#ifdef AX7020_MENU_MEMORY
API int menu_restore_selection(uint32_t index) {
    if(index>=count)return -1;
    selected=index;
    return 0;
}
#endif
API uint32_t menu_selected(void) { return selected; }
API uint32_t menu_count(void) { return count; }
API const char *menu_name(uint32_t index) { return index < count && index >= page_base && index-page_base < MENU_PAGE_SIZE ? names[index-page_base] : (const char *)0; }
API const char *menu_display_name(uint32_t index) { return index < count && index >= page_base && index-page_base < MENU_PAGE_SIZE ? display_names[index-page_base] : (const char *)0; }
