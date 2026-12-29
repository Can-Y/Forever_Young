#include "menu.h"
#include "core_picker.h"

/* Font is copied from the existing KU5P menu_overlay.sv. */
static const uint64_t font[128] = {
#include "menu_font.inc"
};
static const uint8_t brand_qr[129u * 17u] = {
#include "fpgaer_zone_qr.inc"
};
#include "core_logos.inc"
typedef struct {
    uint32_t background, border, panel, header, accent, text, muted, selected, selected_text;
} palette;
static const palette themes[3] = {
    {0x2a0710,0x910c26,0xf7e9d0,0x850a23,0x910c26,0x5c0b1c,0x782439,0x910c26,0xffffff},
    {0x020a17,0x18d7ea,0x071a31,0x071426,0x2adbed,0xf2fbff,0xa8c9d8,0x06466a,0xffffff},
    {0x16051d,0xffc62d,0x2e1037,0x581333,0xffc62d,0xfff9e5,0xe6c77d,0xffc62d,0x250725}
};
#ifdef AX7020_CORE_PACKAGES
#include "core_packages.h"
#define PICKER_CAPACITY MENU_SLOT_MAX
#else
#define PICKER_CAPACITY CORE_PICKER_COUNT
#endif
static uint64_t core_rom_counts[PICKER_CAPACITY];
static uint32_t core_rom_known;
static unsigned core_highlight_phase;
static uint32_t core_ready_mask=1u;
static char linux_version_text[80], fpga_version_text[80];
API void core_picker_set_versions(const char *linux_version, const char *fpga_version) {
    unsigned i;
    for (i=0;i+1u<sizeof linux_version_text && linux_version && linux_version[i];i++) linux_version_text[i]=linux_version[i];
    linux_version_text[i]=0;
    for (i=0;i+1u<sizeof fpga_version_text && fpga_version && fpga_version[i];i++) fpga_version_text[i]=fpga_version[i];
    fpga_version_text[i]=0;
}

API void core_picker_set_ready_mask(uint32_t mask) {core_ready_mask=mask&((1u<<CORE_PICKER_COUNT)-1u);}

void core_picker_set_highlight_phase(unsigned phase) {core_highlight_phase=phase & 7u;}

#ifdef AX7020_TV_MENU
static uint32_t inventory_revision;
uint32_t tv_inventory_revision(void){return inventory_revision;}
#endif
void core_picker_set_rom_count(unsigned core, uint64_t count, int known) {
    if (core >= PICKER_CAPACITY) return;
#ifdef AX7020_TV_MENU
    if(core_rom_counts[core]!=count || !!(core_rom_known&(1u<<core))!=!!known)
        inventory_revision++;
#endif
    core_rom_counts[core] = count;
    if (known) core_rom_known |= 1u << core;
    else core_rom_known &= ~(1u << core);
}

static void count_text(char out[27], uint64_t n, int known, int inventory) {
    unsigned i = 0, j = 0;
    const char *prefix=inventory ? "FILES " : "ROMS ";
    char reversed[20];
    while (*prefix) out[i++]=*prefix++;
    if (!known) {out[i++]='-'; out[i++]='-'; out[i]=0; return;}
    do {reversed[j++]=(char)('0'+n%10u); n/=10u;} while(n && j<20u);
    while(j) out[i++]=reversed[--j];
    out[i]=0;
}

static void rectangle(uint32_t *fb, uint32_t w, uint32_t h, uint32_t stride,
                      uint32_t x, uint32_t y, uint32_t rw, uint32_t rh, uint32_t colour) {
    uint32_t xx, yy;
    for (yy = y; yy < h && yy - y < rh; yy++)
        for (xx = x; xx < w && xx - x < rw; xx++) fb[yy * stride + xx] = colour;
}

static void text(uint32_t *fb, uint32_t w, uint32_t h, uint32_t stride,
                 uint32_t x, uint32_t y, uint32_t scale, uint32_t colour, const char *s) {
    uint32_t row, col;
    while (*s) {
        unsigned char ch = (unsigned char)*s++;
        uint64_t glyph = font[ch < 128 ? ch : '?'];
        for (row = 0; row < 8; row++) {
            uint8_t bits = (uint8_t)(glyph >> (56 - row * 8));
            /* Widen strokes while leaving the final column as character space. */
            bits = (uint8_t)((bits | (bits >> 1)) & 0xfeu);
            for (col = 0; col < 8; col++)
                if (bits & (0x80u >> col)) rectangle(fb,w,h,stride,x+col*scale,y+row*scale,scale,scale,colour);
        }
        x += 8 * scale;
    }
}

#ifdef AX7020_TV_MENU
#include "console_tv.inc"
#endif
#include "menu_grid.inc"

/* User-supplied marks are stored as RGB565 on their original white background.
   Fit proportionally into the card and clip every write to the framebuffer. */
static void picker_logo(uint32_t *f, uint32_t w, uint32_t h, uint32_t stride,
                        uint32_t x, uint32_t y, uint32_t box_w, uint32_t box_h,
                        const uint16_t *image, uint32_t iw, uint32_t ih) {
    uint32_t dw, dh, px, py;
    if (!box_w || !box_h || !iw || !ih) return;
    /* All marks share the same visible white panel, regardless of the shape
       and whitespace of the user-supplied source image. */
    rectangle(f,w,h,stride,x,y,box_w,box_h,0xffffffu);
    dw = box_w; dh = (uint32_t)((uint64_t)dw * ih / iw);
    if (dh > box_h) { dh = box_h; dw = (uint32_t)((uint64_t)dh * iw / ih); }
    if (!dw || !dh) return;
    x += (box_w - dw) / 2u; y += (box_h - dh) / 2u;
    for (py = 0; py < dh && y + py < h; ++py) {
        for (px = 0; px < dw && x + px < w; ++px) {
            uint16_t v = image[(uint64_t)py * ih / dh * iw + (uint64_t)px * iw / dw];
            uint32_t r = (v >> 11) & 31u, g = (v >> 5) & 63u, b = v & 31u;
            f[(y + py) * stride + x + px] = ((r << 3 | r >> 2) << 16) |
                ((g << 2 | g >> 4) << 8) | (b << 3 | b >> 2);
        }
    }
}

void core_picker_render(uint32_t *f, uint32_t w, uint32_t h, uint32_t stride, unsigned selected) {
#ifdef AX7020_TV_MENU
    if(f && w==1920 && h==1080 && stride>=w && stride<=UINT32_MAX/h){
        tv_picker((tv_surface){f,stride},selected);
        return;
    }
#endif
    const palette *p = &themes[1];
    static const uint32_t glow[8] = {0x075b6a,0x087b8b,0x10a4b5,0x21c8da,0x2adbed,0x21c8da,0x10a4b5,0x087b8b};
    static const char *const names[] = {"NINTENDO ENTERTAINMENT", "NINTENDO GAME BOY", "GAME BOY ADVANCE", "SUPER NINTENDO", "SEGA MASTER SYSTEM", "SNK NEO GEO", "GAME BOY COLOR"};
    static const char *const names2[] = {"SYSTEM", "", "", "ENTERTAINMENT SYSTEM", "", "", ""};
    static const uint16_t *const marks[] = {core_logo_nes, core_logo_gb, core_logo_gba, core_logo_snes, core_logo_sms, core_logo_neogeo, core_logo_gb};
    static const uint32_t widths[] = {CORE_LOGO_NES_W, CORE_LOGO_GB_W, CORE_LOGO_GBA_W, CORE_LOGO_SNES_W, CORE_LOGO_SMS_W, CORE_LOGO_NEOGEO_W, CORE_LOGO_GB_W};
    static const uint32_t heights[] = {CORE_LOGO_NES_H, CORE_LOGO_GB_H, CORE_LOGO_GBA_H, CORE_LOGO_SNES_H, CORE_LOGO_SMS_H, CORE_LOGO_NEOGEO_H, CORE_LOGO_GB_H};
    uint32_t x, y, cw, ch, s, i, detail_scale;
    char count[27];
    if (!f || !w || !h || stride < w) return;
    rectangle(f,w,h,stride,0,0,w,h,p->background);
    s = w >= 1600u && h >= 900u ? 4u : (w >= 1000u ? 2u : 1u);
    text(f,w,h,stride,30,24,s,p->text,"FPGAer Zone");
    {
        uint32_t vs = w >= 1000u ? 2u : 1u;
        uint32_t n=0,m=0,lw,fw;
        while (linux_version_text[n]) n++;
        while (fpga_version_text[m]) m++;
        lw=n*8u*vs; fw=m*8u*vs;
        if (lw+16u < w) text(f,w,h,stride,w-lw-16u,12u,vs,p->muted,linux_version_text);
        if (fw+16u < w) text(f,w,h,stride,w-fw-16u,12u+10u*vs,vs,p->muted,fpga_version_text);
    }
    text(f,w,h,stride,48u*w/1920u,115u*h/1080u,s,p->text,"SELECT SYSTEM");
    cw=(1800u/AX7020_CORE_COLUMNS-80u)*w/1920u; ch=250u*h/1080u;
    detail_scale = s/2u ? s/2u : 1u;
    for (i=0;i<CORE_PICKER_COUNT && cw>8u && ch>8u;i++) {
        uint32_t inset = i == selected && cw > 16u && ch > 16u ? 8u : 4u;
        x=(48u + (i%AX7020_CORE_COLUMNS)*(1800u/AX7020_CORE_COLUMNS))*w/1920u; y=(210u + (i/AX7020_CORE_COLUMNS)*320u)*h/1080u;
        rectangle(f,w,h,stride,x,y,cw,ch,(core_ready_mask & (1u<<i)) ? 0x30d47au : 0xea5262u);
        if (inset == 8u) rectangle(f,w,h,stride,x+4u,y+4u,cw-8u,ch-8u,glow[core_highlight_phase]);
        rectangle(f,w,h,stride,x+inset,y+inset,cw-2u*inset,ch-2u*inset,p->header);
        picker_logo(f,w,h,stride,x+40u*w/1920u,y+22u*h/1080u,
                    (1800u/AX7020_CORE_COLUMNS-160u)*w/1920u,125u*h/1080u,marks[i],widths[i],heights[i]);
        text(f,w,h,stride,x+24u*w/1920u,y+150u*h/1080u,detail_scale,p->text,names[i]);
        text(f,w,h,stride,x+24u*w/1920u,y+170u*h/1080u,detail_scale,p->text,names2[i]);
        count_text(count,core_rom_counts[i],(core_rom_known & (1u<<i)) != 0,i==CORE_PICKER_NEOGEO-1u);
        text(f,w,h,stride,x+24u*w/1920u,y+211u*h/1080u,detail_scale,p->accent,count);
    }
    text(f,w,h,stride,48u*w/1920u,890u*h/1080u,detail_scale,0x30d47au,"GREEN READY");
    text(f,w,h,stride,350u*w/1920u,890u*h/1080u,detail_scale,0xea5262u,"RED NOT READY");
    text(f,w,h,stride,48u*w/1920u,940u*h/1080u,s/2u ? s/2u : 1u,p->text,"DIRECTION SELECT   A OPEN");
    text(f,w,h,stride,48u*w/1920u,990u*h/1080u,s/2u ? s/2u : 1u,p->text,menu_status());
}
