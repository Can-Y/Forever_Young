#ifndef AX7020_CONSOLE_RUNTIME_H
#define AX7020_CONSOLE_RUNTIME_H
#include "console_input.h"
#include <stdint.h>
typedef int (*console_present)(void *,const uint32_t *,uint32_t,uint32_t,uint32_t);
struct console_runtime {
 struct console_input input;
 uint32_t *pixels,width,height,stride;
 console_present present;void *present_context;
 uint32_t last_state,last_selected,last_core,last_scale,last_progress,last_ready,last_phase;
 char last_status[128];
 int drawn;
#ifdef AX7020_TV_MENU
 uint64_t slide_start,held_since,repeat_at;
 uint32_t held_direction;
 int slide_direction,last_offset,last_language;
#endif
};
/* The caller supplies a framebuffer and starts input with the current levels,
 * so a key held during startup is not misinterpreted as a fresh press. */
int console_runtime_init(struct console_runtime *,struct console_frontend *,
 uint32_t *,uint32_t,uint32_t,uint32_t,console_present,void *,uint32_t levels);
/* One bounded input/UI iteration. 0: success; 1: user action rejected with
 * state intact; -1: frontend/render error; -2: hardware quarantined. The
 * core backend owns game frame updates. */
int console_runtime_step(struct console_runtime *,uint32_t levels,uint64_t now_ms);
#endif
