/* Reuse the isolated NES implementation in its own translation unit; the
 * resident process retains the lease and owns input, framebuffer and menu. */
void resident_launch_handoff(void);
#define NES_BEFORE_CLEAR() resident_launch_handoff()
#define main nes_candidate_standalone_main
#include "../nes_mm2s_real_vdma/nes_pl_dual_candidate.c"
#undef main
#include "resident_legacy.h"
#include "core_packages.h"

static struct ctx resident_nes;
static struct input13 *resident_input;
static int resident_nes_open;

void resident_nes_close(void)
{
    struct ctx *c = &resident_nes;
    if (!resident_nes_open) return;
    munmap((void *)c->cart, 65536); munmap((void *)c->dma, 65536);
    munmap((void *)c->mm2s, 65536); munmap((void *)c->mb, 65536);
    munmap((void *)c->hp0, 4096); munmap((void *)c->hp1, 4096);
    munmap((void *)c->ddr, 0x140000); munmap((void *)c->capture, 0x40000);
    resident_nes_open = 0; resident_input = NULL;
}

int resident_nes_init(int fd, struct input13 *input, void *fb, uint32_t stride)
{
    struct ctx *c = &resident_nes;
    void *maps[8]; unsigned i;
    const uintptr_t addr[8] = {0x41210000u,0x43010000u,0x43000000u,0x43c40000u,
                               0xf8008000u,0xf8009000u,0x08000000u,0x0e800000u};
    const size_t size[8] = {65536,65536,65536,65536,4096,4096,0x140000,0x40000};
    if (fd < 0 || !input || !fb || resident_nes_open) return -1;
    memset(c, 0, sizeof(*c));
    for (i = 0; i < 8; ++i) {
        maps[i] = mmap(NULL,size[i],PROT_READ|PROT_WRITE,MAP_SHARED,fd,(off_t)addr[i]);
        if (maps[i] == MAP_FAILED) { while (i) { --i; munmap(maps[i],size[i]); } return -1; }
    }
    c->cart=maps[0]; c->dma=maps[1]; c->mm2s=maps[2]; c->mb=maps[3];
    c->hp0=maps[4]; c->hp1=maps[5]; c->ddr=maps[6]; c->capture=maps[7];
    resident_nes_open=1; resident_input=input; c->fb=fb; c->line=stride;
    c->input=*input; c->save_dir.directory="/mnt/sd";
    c->gpio=(cart_gpio){c,cart_rd,cart_wr,c->cart[0]};
    c->video=(video_capture_io){c,dma_rd,dma_wr};
    /* After PCAP the held status can already be high while GPIO control is
     * zero. The loader requires both an asserted reset command and its ACK. */
    if (cart_gpio_hold_reset(&c->gpio,1000000)) {
        resident_nes_close(); return -1;
    }
    cart_gpio_set_display(&c->gpio,1,0);
    if (nes_hw_backend_init(&c->backend,&c->gpio,c->ddr,0x140000,permitted,c,start_game,c)) {
        resident_nes_close(); return -1;
    }
    nes_hw_backend_ops(&c->backend,&c->commit);
    c->loader=(struct nes_frontend_loader){"/mnt/sd",&c->commit,nes_save_prepare,&c->save_dir};
    return 0;
}
int resident_nes_load(const char *name)
{
    int rc; if (!resident_nes_open) return -2;
    resident_nes.input=*resident_input;
    printf("RESIDENT_NES_PRELOAD ctl=%08x status=%08x dma=%08x tri=%08x/%08x\n",
           resident_nes.gpio.control,resident_nes.cart[2],resident_nes.dma[0x34/4],resident_nes.cart[1],resident_nes.cart[3]);
    resident_nes.loader.rom_directory=package_rom_dir(1,"/mnt/sd");
    resident_nes.save_dir.directory=resident_nes.loader.rom_directory;
    rc=load(&resident_nes,1,name);
    *resident_input=resident_nes.input;
    return rc;
}
int resident_nes_save(void) { return resident_nes_open ? save(&resident_nes,1) : -2; }
int resident_nes_stop(void) { return resident_nes_open ? stop(&resident_nes,1) : -2; }
int resident_nes_tick(uint64_t now)
{
    unsigned before;int rc;(void)now;
    if(!resident_nes_open)return -2;
    before=resident_nes.frames;rc=tick(&resident_nes);
    return rc<0?-2:(resident_nes.frames!=before?1:0);
}
