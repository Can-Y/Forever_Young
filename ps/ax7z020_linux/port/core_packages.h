#ifndef AX7020_CORE_PACKAGES_H
#define AX7020_CORE_PACKAGES_H
#include "../../common/core_count.h"
#include <stdint.h>

/* Menu slots are 1-based. Only backend IDs may reach hardware callbacks.
 * Keep the high bit available to the existing one-based scan completion mask. */
#ifdef AX7020_CORE_PACKAGES
#define MENU_SLOT_MAX 31u
struct threecore_target;
struct console_frontend;
struct core_package {
    char id[25], name[65], name_cn[97], extension[5];
    char source[512], rom[512];
    unsigned backend, external, linear, mega_drive, md_v8, cps, cps_hi64;
    unsigned atari; /* 0 other, 1 VCS, 2 SuperSystem, 3 ProSystem */
    uint8_t digest[32];
    uint32_t stamp;
};
#include <strings.h>
#include <string.h>
static inline int package_lynx(const struct core_package *p){
    return p && p->backend==5 && p->external && p->linear &&
           !strcasecmp(p->id,"LYNX") && !strcasecmp(p->extension,".lnx");
}
static inline int package_is_ws(const struct core_package *p){
    return p && p->external && p->linear && p->backend==5 &&
           !strcasecmp(p->id,"WS") && !strcasecmp(p->extension,".ws");
}
static inline int package_extension_matches(const struct core_package *p,const char *ext){
    return p && ext && (!strcasecmp(ext,p->extension) ||
        (package_is_ws(p) && !strcasecmp(ext,".wsc")) ||
        (!strcmp(p->id,"NGPC") && !strcasecmp(ext,".ngpc")) ||
        (p->mega_drive && (!strcasecmp(ext,".gen") || !strcasecmp(ext,".bin"))));
}
void package_discover(const char *root,struct threecore_target *targets);
/* Only the import thread sees a newly committed catalog until session close. */
int package_id_allowed(const char *id);
int package_validate_dir(int fd,const char *id,struct core_package *out);
void package_import_note(const struct core_package *pkg);
const struct core_package *package_get(unsigned slot);
unsigned package_count(void);
unsigned package_backend(unsigned slot);
unsigned package_active(void);
int package_linear(unsigned slot);
int package_pending_linear(void);
unsigned package_ngp(void);
unsigned package_cps(void);
int package_cps_hi64(void);
int package_is_md(void);
int package_md_v8(void);
const char *package_image_id(unsigned backend,const char *fallback);
uint32_t package_stamp(unsigned backend,uint32_t fallback);
/* Slots and persisted library counts are independent of grid capacity. */
#ifdef AX7020_SEGA_SLOTS
#define PACKAGE_PAGE_SIZE (3u*AX7020_CORE_COLUMNS)
#else
#define PACKAGE_PAGE_SIZE (2u*AX7020_CORE_COLUMNS)
#endif
static inline unsigned package_page_start(unsigned index){
    return index/PACKAGE_PAGE_SIZE*PACKAGE_PAGE_SIZE;
}
static inline unsigned package_page_end(unsigned start){
    unsigned end=start+PACKAGE_PAGE_SIZE;
    return end<package_count()?end:package_count();
}
#ifdef AX7020_TV_MENU
#define SYSTEM_ART_WIDTH (1788u/AX7020_CORE_COLUMNS-44u)
#ifdef AX7020_SEGA_SLOTS
#define SYSTEM_ART_HEIGHT 220u
#else
#define SYSTEM_ART_HEIGHT 312u
#endif
const uint16_t *package_art(unsigned slot);
#endif
const char *package_rom_dir(unsigned backend,const char *fallback);
int package_switch(struct console_frontend *frontend,unsigned slot);
#else
#define MENU_SLOT_MAX AX7020_CORE_COUNT
#define package_cps_hi64() 0
#define package_is_md() 0
#define package_md_v8() 0
#define package_stamp(core,value) (value)
#define package_count() AX7020_CORE_COUNT
#define package_backend(slot) (slot)
#define package_rom_dir(core,path) (path)
#endif
#endif
