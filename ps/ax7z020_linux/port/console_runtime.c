#include "../../common/core_count.h"
#include "console_runtime.h"
#ifdef TV11_SHELF
#include "shelf.h"
#ifdef TV_FAVORITES
#include "favorites.h"
#endif
#include "core_packages.h"
#endif
#ifdef AX7020_MENU_MEMORY
#include "menu_memory.h"
#endif
#ifdef AX7020_TV_MENU
#include "tv_menu.h"
#endif
#include "console_render.h"
#include "joystick.h"
#include "menu.h"
#include "menu_covers.h"
#include <stdint.h>
#include <stdio.h>
#include <string.h>

int console_runtime_init(struct console_runtime *r,struct console_frontend *f,
 uint32_t *pixels,uint32_t w,uint32_t h,uint32_t stride,console_present present,void *context,uint32_t levels){
 if(!r || !f || !pixels || !present || !w || !h || stride<w || stride>UINT32_MAX/h)return -1;
 memset(r,0,sizeof(*r));r->pixels=pixels;r->width=w;r->height=h;r->stride=stride;
 r->present=present;r->present_context=context;
 return console_input_init(&r->input,f,joystick_levels_to_menu(levels),(levels>>8)&1u);
}
#ifdef AX7020_TV_MENU
/* Only rearm a pure navigation edge. Never repeat launch, page, back,
 * screen-size chords or in-game controls. At most one move per poll. */
static int repeat_navigation(struct console_runtime *r,uint32_t levels,uint64_t now){
 uint32_t key=joystick_levels_to_menu(levels);
 int nav_allowed=r->input.frontend->state==CONSOLE_GAME_LIST;
#ifdef TV11_SHELF
 nav_allowed|=r->input.frontend->state==CONSOLE_CORE_MENU;
#endif
 if(!nav_allowed || (levels&256u) ||
    (key!=MENU_LEFT && key!=MENU_RIGHT && key!=MENU_UP && key!=MENU_DOWN)){
  r->held_direction=0;
  return 0;
 }
 if(key!=r->held_direction || now<r->held_since){
  r->held_direction=key;
  r->held_since=now;
  r->repeat_at=now+350;
  return 0;
 }
 if(now<r->repeat_at)return 0;
 uint64_t held=now-r->held_since;
 unsigned period=held<900?135:held<1800?85:60;
 r->repeat_at=now+period;
#ifdef TV11_SHELF
 if(r->input.frontend->state==CONSOLE_CORE_MENU)core_picker_sync(&r->input.picker,0);
 else
#endif
 menu_sync_input(0);
 return 1;
}
#endif
int console_runtime_step(struct console_runtime *r,uint32_t levels,uint64_t now_ms){
 struct console_frontend *f;uint32_t selected,core,scale,progress,mask=0,phase,i;const char *status;int rc,cover=0,draw;
 if(!r || !(f=r->input.frontend) || !f->ops || !f->ops->ready || !r->present)return -1;
#ifdef AX7020_TV_MENU
 int repeating=repeat_navigation(r,levels,now_ms);
#endif
#ifdef AX7020_MENU_MEMORY
 unsigned old_state=f->state;
#endif
#ifdef TV_FAVORITES
 if(favorites_return(&r->input,levels))r->drawn=0;
 unsigned fav_old=favorites_selected();
 int fav_was=favorites_visible();
 unsigned fav_count=favorites_size();
 if(favorites_input(&r->input,levels,repeating,&rc)){
  if(fav_old!=favorites_selected() || fav_was!=favorites_visible() || fav_count!=favorites_size())
      r->drawn=0;
 }else
#endif
 rc=console_input_step_levels(&r->input,levels);
#ifdef TV_FAVORITES
 if(!rc && favorites_return(&r->input,levels))r->drawn=0;
#endif
#ifdef AX7020_MENU_MEMORY
 if(!rc)menu_memory_step(&r->input,old_state,now_ms);
#endif
 if(rc) {
  const char *status=menu_status();
  if(f->state==CONSOLE_QUARANTINED)return -2;
  if(!status || !*status)menu_set_status("ACTION FAILED");
  rc=1;
 }
 if(f->state==CONSOLE_GAME) {r->drawn=0;return rc;}
 if(f->state!=CONSOLE_CORE_MENU && f->state!=CONSOLE_GAME_LIST)return -2;
 if(f->state==CONSOLE_GAME_LIST)cover=menu_cover_pump();
 selected=menu_selected();core=core_picker_selected(&r->input.picker);
#ifdef TV11_SHELF
 if(f->state==CONSOLE_CORE_MENU){
#ifdef TV_FAVORITES
  if(favorites_visible()){if(favorites_art(now_ms))cover=1;}
  else
#endif
  if(shelf_update(core+1,now_ms))cover=1;
 }else shelf_cancel();
#endif
 scale=(uint32_t)menu_scale_enabled();progress=(uint32_t)menu_progress();phase=(uint32_t)((now_ms/200u)&7u);
 for(i=1;i<=AX7020_CORE_COUNT;i++)if(f->ops->ready(f->ctx,i)==1)mask|=1u<<(i-1u);
 status=menu_status();if(!status)status="";
#ifdef AX7020_TV_MENU
 /* Avoid a full 1080p redraw every 200 ms while waiting for a key. */
 phase=tv_inventory_revision();
#endif
 draw=!r->drawn || f->state!=r->last_state || selected!=r->last_selected || core!=r->last_core ||
  scale!=r->last_scale || progress!=r->last_progress || mask!=r->last_ready ||
  (f->state==CONSOLE_CORE_MENU && phase!=r->last_phase) || strcmp(status,r->last_status) || cover>0;
#ifdef AX7020_TV_MENU
#ifdef TV11_SHELF
 if(f->state==CONSOLE_CORE_MENU){
  if(!r->drawn || f->state!=r->last_state || repeating)r->slide_direction=0;
  else if(core!=r->last_core){
   unsigned n=package_count();
   r->slide_direction=(r->last_core+1)%n==core?1:(core+1)%n==r->last_core?-1:0;
   r->slide_start=now_ms;
  }
 }else
#endif
 if(repeating || !r->drawn || f->state!=CONSOLE_GAME_LIST || f->state!=r->last_state)
  r->slide_direction=0;
 else if(selected!=r->last_selected){
  r->slide_direction=selected==r->last_selected+1?1:r->last_selected==selected+1?-1:0;
  if(menu_count()>=12 && !selected && r->last_selected==menu_count()-1)r->slide_direction=1;
  if(menu_count()>=12 && !r->last_selected && selected==menu_count()-1)r->slide_direction=-1;
  r->slide_start=now_ms;
 }
 uint64_t elapsed=now_ms-r->slide_start;
 if(elapsed>=150)r->slide_direction=0;
 int offset=0;
 if(r->slide_direction){
  unsigned left=150-(unsigned)elapsed;
  offset=r->slide_direction*(int)(200*left*left/22500);
 }
#ifdef TV11_SHELF
 shelf_scroll(f->state==CONSOLE_CORE_MENU?offset:0);
#endif
 tv_scroll(offset);
 if(offset!=r->last_offset || r->last_language!=tv_chinese())draw=1;
 r->last_offset=offset;r->last_language=tv_chinese();
#endif
 static unsigned shown26;
 extern unsigned pad26_labels(void);
 unsigned pads26=pad26_labels();
 if(shown26!=pads26 && f->state==CONSOLE_CORE_MENU){draw=1;shown26=pads26;}
 if(draw){
  if(console_render(&r->input,r->pixels,r->width,r->height,r->stride,phase) ||
     r->present(r->present_context,r->pixels,r->width,r->height,r->stride))return -1;
  r->drawn=1;r->last_state=f->state;r->last_selected=selected;r->last_core=core;r->last_scale=scale;
  r->last_progress=progress;r->last_ready=mask;r->last_phase=phase;
  (void)snprintf(r->last_status,sizeof(r->last_status),"%s",status);
 }
 return rc;
}
