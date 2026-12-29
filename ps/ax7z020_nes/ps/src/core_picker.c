#include "core_picker.h"
#ifdef TV11_SHELF
#include "shelf.h"
#endif
#ifdef AX7020_CORE_PACKAGES
#include "core_packages.h"
#endif
int core_picker_input(struct core_picker *picker, uint32_t buttons) {
    if (!picker) return 0;
    uint32_t pressed = buttons & ~picker->previous;
    picker->previous = buttons;
#ifdef AX7020_CORE_PACKAGES
    unsigned i=picker->selected<package_count()?picker->selected:0;
#ifdef TV11_SHELF
    unsigned n=package_count();
    if(pressed&MENU_RIGHT)i=(i+1)%n;
    else if(pressed&MENU_LEFT)i=(i+n-1)%n;
    else if(pressed&MENU_DOWN)shelf_advance(i+1,1);
    else if(pressed&MENU_UP)shelf_advance(i+1,-1);
#else
    unsigned start=package_page_start(i),end=package_page_end(start);
    unsigned col=(i-start)%AX7020_CORE_COLUMNS;
    if((pressed&MENU_RIGHT) && col+1<AX7020_CORE_COLUMNS && i+1<end)i++;
    else if((pressed&MENU_LEFT) && col)i--;
    else if(pressed&MENU_DOWN){
        if(i+AX7020_CORE_COLUMNS<end)i+=AX7020_CORE_COLUMNS;
        else if(end<package_count())i=end;
    }else if(pressed&MENU_UP){
        if(i>=start+AX7020_CORE_COLUMNS)i-=AX7020_CORE_COLUMNS;
        else if(start)i=start-1;
    }
#endif
    picker->selected=i;
#else
    if (picker->selected >= CORE_PICKER_COUNT) picker->selected = 0;
    if ((pressed & MENU_RIGHT) && picker->selected % AX7020_CORE_COLUMNS < AX7020_CORE_COLUMNS-1u && picker->selected + 1u < CORE_PICKER_COUNT) ++picker->selected;
    else if ((pressed & MENU_LEFT) && picker->selected % AX7020_CORE_COLUMNS) --picker->selected;
    else if ((pressed & MENU_DOWN) && picker->selected + AX7020_CORE_COLUMNS < CORE_PICKER_COUNT) picker->selected += AX7020_CORE_COLUMNS;
    else if ((pressed & MENU_UP) && picker->selected >= AX7020_CORE_COLUMNS) picker->selected -= AX7020_CORE_COLUMNS;
#endif
    return (pressed & MENU_CONFIRM) ? (int)picker->selected + 1 : 0;
}
void core_picker_sync(struct core_picker *picker, uint32_t buttons) { if (picker) picker->previous = buttons; }
unsigned core_picker_selected(const struct core_picker *picker) {
#ifdef AX7020_CORE_PACKAGES
    return picker && picker->selected<package_count()?picker->selected:0;
#else
    return picker && picker->selected<CORE_PICKER_COUNT?picker->selected:0;
#endif
}
