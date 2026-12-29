#ifndef AX7020_ROM_CATALOG_H
#define AX7020_ROM_CATALOG_H
#include "core_packages.h"
#include "../../common/rom_window.h"
#include "../../common/sega_media.h"
#include <stdio.h>
#include <string.h>

/* Use stable IDs on the network. Slots can change on every boot. */
struct rom_target {
    const char *id,*title,*extensions,*abi;
    unsigned backend,limit;
    int package,linear,mega_drive,md_v8;
    unsigned cps;
    char games[40],art[40];
};
static inline int rom_target_at(unsigned slot,struct rom_target *out){
    static const struct {
        const char *id,*title,*extensions,*games,*art;
        unsigned limit;
    } builtin[]={
        {"NES","NES",".nes","","icons",0x140000+528},
        {"GB","Game Boy",".gb","games/GB/","covers/GB",2<<20},
        {"GBA","Game Boy Advance",".gba","games/GBA/","covers/GBA",32<<20},
        {"SNES","Super Nintendo",".sfc,.smc","games/SNES/","covers/SNES",(8<<20)+512},
#if defined(AX7020_SEGA_SLOTS)
        {"SMS",SEGA_SYSTEM_TITLE,".sms,.bin","games/SMS/","covers/SMS",ROM_V1_MAX+512},
#elif defined(AX7020_SMS_IMAGE) && !defined(AX7020_SMS_GG_SG)
        {"SMS","Master System",".sms,.bin","games/SMS/","covers/SMS",ROM_V1_MAX+512},
#else
        {"SMS",SEGA_SYSTEM_TITLE,".sms,.gg,.sg,.bin","games/SMS/","covers/SMS",ROM_V1_MAX+512},
#endif
        {"NEOGEO","Neo Geo",".neo","assets/NEOGEO/","covers/NeoGeo",96<<20},
        {"GBC","Game Boy Color",".gbc","games/GBC/","covers/GBC",2<<20}
    };
    unsigned core=package_backend(slot);
    if(!out || !core || core>AX7020_CORE_COUNT)return -1;
    unsigned i=core-1;
    *out=(struct rom_target){.id=builtin[i].id,.title=builtin[i].title,
        .extensions=builtin[i].extensions,.abi="legacy",.backend=core,.limit=builtin[i].limit};
#ifdef AX7020_CORE_PACKAGES
    const struct core_package *pkg=package_get(slot);
    if(pkg){
        out->package=1;
        out->id=pkg->id;
        out->title=pkg->name;
        out->extensions=package_is_ws(pkg)?".ws,.wsc":pkg->extension;
#ifdef AX7020_SEGA_SLOTS
        if(slot==MENU_SG_SLOT)out->limit=49152+512;
#endif
        if(pkg->linear){out->linear=1;out->abi="linear-v1";out->limit=ROM_V1_MAX;}
        if(!strcmp(pkg->id,"PSX")){out->abi="psx-r5c";out->limit=4096;}
        if(!strcmp(pkg->id,"NGP") || !strcmp(pkg->id,"NGPC")){
            int color=!strcmp(pkg->id,"NGPC");
            out->limit=4194304;
            out->abi=color?"ngpc-tv11":"ngp-tv11";
            out->extensions=color?".ngc,.ngpc":".ngp";
        }
        if(pkg->cps){
            out->cps=pkg->cps;
            out->limit=pkg->cps==22?0x60000u:pkg->cps_hi64?0x04000000u:0x02000000u;
            out->abi=pkg->cps==22?"gng-k08":pkg->cps==1?"cps1-tv11d":pkg->cps==15?"cps15-tv11d":
                     pkg->cps_hi64?"cps2-hi64":"cps2-tv11d";
        }
        if(pkg->mega_drive){
            out->mega_drive=1;
            out->md_v8=pkg->md_v8;
            out->abi="md-rom1";
            out->limit=0x400200;
            out->extensions=".md,.gen,.bin";
        }
        snprintf(out->games,sizeof out->games,"games/%s/",pkg->id);
        snprintf(out->art,sizeof out->art,"covers/%s",pkg->id);
        return 0;
    }
#endif
    strcpy(out->games,builtin[i].games);
    strcpy(out->art,builtin[i].art);
    return 0;
}
#ifdef AX7020_SEGA_SHARED
/* These paths share slot 5. Never use a cartridge mode as a hardware ID. */
static inline void sega_paths(struct rom_target *t,int mode){
    if(mode!=SEGA_GG && mode!=SEGA_SG1000)return;
    t->id=mode==SEGA_GG?"GG":"SG-1000";
    t->extensions=mode==SEGA_GG?".gg":".sg";
    if(mode==SEGA_SG1000)t->limit=49152+512;
    snprintf(t->games,sizeof t->games,"games/%s/",t->id);
    snprintf(t->art,sizeof t->art,"covers/%s",t->id);
}
int menu_sega_folder(unsigned index);
#endif
static inline int rom_target_accepts(const struct rom_target *t,const char *ext){
    for(const char *s=t->extensions;*s;){
        size_t n=strcspn(s,",");
        if(strlen(ext)==n && !memcmp(s,ext,n))return 1;
        s+=n;
        if(*s)s++;
    }
    return 0;
}
#endif
