#define _GNU_SOURCE
#include <sched.h>
#include "gba_menu_frontend.h"
#include "k02.h"
#include "gba_session_binding.h"
#include "gba_video_session.h"
#include "gba_video_frontend.h"
#include "gba_switch_stop_linux.h"
#include "gba_frontend_return.h"
#include "gba_display_linux.h"
#include "reserved_ddr.h"
#include "console_runtime.h"
#include "core_frontend_registry.h"
#include "core_profiles.h"
#include "core_packages.h"
#ifdef TV11_AUDIO9
#include "audio9.h"
#endif
#include "../../../common/rom_window.h"
#include "menu.h"
#include "menu_sd.h"
#ifdef TV14_TITLES
#include "titles.h"
#endif
#include "menu_covers.h"
#ifdef TV11_SHELF
#include "shelf.h"
#endif
#include "menu_async.h"
#ifdef AX7020_GAME_IMPORT
#include "game_import.h"
#endif
#ifdef AX7020_MENU_MEMORY
#include "menu_memory.h"
#ifdef TV_FAVORITES
#include "favorites.h"
#endif
#endif
#include "gba_resident_save.h"
#include "gba_resume_check.h"
#include "resident_guard.h"
#include "resident_reset_gate.h"
#include "resident_game_tick.h"
#include "resident_legacy.h"
#include "threecore_input13_attach.h"
#include "platform_process_lease.h"
#include "usb_pad_evdev.h"
#include "video_pixels.h"
#include "input13_candidate.h"
#include "fpga_version.h"
#include <errno.h>
#include <fcntl.h>
#include <linux/fb.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/file.h>
#include <sys/mman.h>
#include <sys/prctl.h>
#include <sys/wait.h>
#include <sys/stat.h>
#include <sys/utsname.h>
#include <time.h>
#include <unistd.h>
#include "snes_linux_stop.h"
#include "snes_rom_posix.h"
#include "snes_video_v2.h"
#include "snes_identity_candidate.h"
#include "reserved_ddr.h"
#include "core_compat.h"

#define FRAME0 0x0e800000u
#define FRAME1 0x0e840000u
#define FRAME_BYTES 115200u
#define GBA_DIR "/mnt/sd/games/GBA"
#define GBA_BIOS "GBA_TEST_BIOS_95E6.gba"
#define GBA_SAVE_ROOT "/mnt/sd/fpgaer-linux"
#define GBA_GAME "Wario Land 4 USA Europe_D16C.gba"
#define MAP_SIZE 0x10000u

struct screen { unsigned char *base; uint32_t stride; };
struct app {
    int memfd, lockfd, fb, failed;
    volatile uint8_t *gpio, *dma, *cap_dma, *cap_map, *identity, *mm2s_mb;
    volatile uint8_t *abi_mailbox;
    uint8_t *rom, *data;
    struct gba_linux_mailbox mb;
    struct gba_abi4_platform platform;
    struct gba_linux_capture capture;
    struct gba_video_frontend front;
    struct gba_video_session video;
    struct gba_video_mmio mm2s_io;
    struct gba_switch_stop_linux stop;
    struct gba_frontend_return local;
    struct gba_resident_save resident_save;
    struct gba_session_binding binding;
    struct gba_frontend_loader loader;
    struct gba_linux_session session;
    struct gba_menu_frontend menu_adapter;
    struct console_frontend frontend;
    struct console_runtime runtime;
    struct core_registry registry;
    struct core_standard_profiles profiles;
    struct core_frontend_registry registry_front;
    struct core_backend_ops backends[AX7020_CORE_COUNT];
    struct screen screen;
    uint32_t *pixels;
    struct input13 input;
    struct threecore_switch_linux sw;
    struct switch_input13_bridge switch_bridge;
    unsigned current_core, switch_count;
    int state_fd;
    uint64_t generation, frames;
    int lease_ok, local_ready;
    struct snes_linux_io sio;
    struct snes_linux_stop sstop;
    struct dfx_cmd_device scmd;
    snes_video_backend svideo;
    cpu_set_t snes_affinity;
    struct sched_param snes_param;
    int snes_policy,snes_pinned,snes_rr;
    int snes_720;
    uint32_t snes_pending;
    uint64_t snes_window;
    volatile uint32_t *bsram;
    uint8_t *sframes;
    uint32_t sepoch, signature;
    uint64_t sdeadline;
    unsigned changes;
    int senabled;
};

static struct app g_app;
static struct resident_reset_gate *g_reset_gate;
static struct platform_process_lease g_owner = {.fd=-1,.root_fd=-1};
static void refresh_versions(struct app *a)
{
    static const char *const names[]={"UNKNOWN","NES","GB","GBA","SNES","SMS","NEOGEO","GBC"};
    struct utsname u;
    char linux_text[80], fpga_text[80], timestamp[32]="UNKNOWN";
    void *mapped;
    uint32_t value=0;
    const char *name=a->current_core<=AX7020_CORE_COUNT ? names[a->current_core] : names[0];
#ifdef AX7020_CORE_PACKAGES
    name=package_image_id(a->current_core,name);
#endif
    if (uname(&u)==0) snprintf(linux_text,sizeof linux_text,"LINUX %.65s",u.release);
    else snprintf(linux_text,sizeof linux_text,"LINUX UNKNOWN");
    /* Only the matching DTB asserts that all packaged cores expose this ABI. */
    if (access("/proc/device-tree/pl-bus/fpga-version@41240000/compatible",R_OK)==0) {
        mapped=mmap(NULL,MAP_SIZE,PROT_READ,MAP_SHARED,a->memfd,FPGA_VERSION_PHYS);
        if (mapped!=MAP_FAILED) {
            value=*(volatile uint32_t *)mapped;
            munmap(mapped,MAP_SIZE);
            if(fpga_timestamp_format(value,timestamp,sizeof timestamp))
                snprintf(timestamp,sizeof timestamp,"UNKNOWN");
        }
    }
    snprintf(fpga_text,sizeof fpga_text,"ACTIVE FPGA %s %s",name,timestamp);
    core_picker_set_versions(linux_text,fpga_text);
    printf("RESIDENT_VERSION linux=%s core=%s usr_access=%08x timestamp=%s\n",linux_text,name,value,timestamp);
}
static int g_index_async;
static unsigned g_index_reported;
int menu_index_available(unsigned core)
{
    return g_index_async ? menu_async_state(core) : 1;
}
static void publish_rom_counts(void)
{
    unsigned core;uint64_t count;int state;
    if(!g_index_async)return;
    for(core=1;core<=package_count();core++){
        if(g_index_reported & (1u<<core))continue;
        state=menu_async_state(core);if(!state)continue;
        count=0;if(state==1)(void)menu_async_count(core,&count);
        core_picker_set_rom_count(core-1,count,state==1);
        printf("RESIDENT_ROM_COUNT core=%u known=%d count=%llu rc=%d\n",
               core,state==1,(unsigned long long)count,state==1?0:-1);
        g_index_reported|=1u<<core;
    }
}
static volatile sig_atomic_t g_guide_requested;
static volatile sig_atomic_t g_supervisor_stop;
static pid_t g_child_pid;

struct resident_options {
    int neo_ram_sms;
    const char *diag_game;
    const char *auto_game;
    unsigned diag_frames;
    const char *test_nes;
    const char *test_gb;
    const char *test_snes;
    const char *test_gba;
    const char *test_sms;
    const char *test_gbc;
    const char *second[7];
};

static uint64_t now_ms(void)
{
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC, &ts))
        return 0;
    return (uint64_t)ts.tv_sec * 1000u + (uint64_t)ts.tv_nsec / 1000000u;
}

static uint64_t resident_clock(void *ctx)
{
    (void)ctx;
    return now_ms();
}

static int resident_core_tick(void *ctx, unsigned core, uint64_t now)
{
    struct app *a = ctx;
    return core_frontend_registry_tick(&a->registry_front, core, now);
}

static int clock_ms(void *ctx, uint64_t *t)
{
    (void)ctx;
    if (!t)
        return -1;
    *t = now_ms();
    return 0;
}

static uint32_t tick32(void *ctx)
{
    (void)ctx;
    return (uint32_t)now_ms();
}

static int wait_tick(void *ctx)
{
    int rc;
    (void)ctx;
    do {
        rc = usleep(1000);
    } while (rc < 0 && errno == EINTR);
    return rc;
}

static int read_levels(struct app *a, uint32_t *levels)
{
    int rc;
    do {
        /* PSX writes independent ABI32 buttons in k02_tick. Never interleave
           the SMS mask. The supervisor still handles Guide independently. */
        if(a->frontend.state==CONSOLE_GAME && a->current_core==5 && k02_psx()){*levels=0;return 0;}
        rc = input13_read(&a->input, levels);
    } while (rc < 0 && errno == EINTR && !a->failed);
    return rc;
}

static void notify_supervisor(int fd, char state)
{
    ssize_t n;
    if (fd < 0)
        return;
    do {
        n = write(fd, &state, 1);
    } while (n < 0 && errno == EINTR);
    if (n != 1 && errno != EAGAIN && errno != EPIPE)
        perror("resident supervisor state");
}

static void seed_rom_counts(struct app *a)
{
    unsigned i;
    for (i = 0; i < core_registry_count(&a->registry); ++i) {
        const struct core_profile *p = core_registry_at(&a->registry, i);
        uint64_t count;
        int rc;
        if (!p || p->id < 1u || p->id > AX7020_CORE_COUNT)
            continue;
        rc = menu_prewarm_sd_for_core(p->id);
        count = menu_cached_rom_count(p->id);
        if (!rc)
            core_picker_set_rom_count(p->id - 1u, count, 1);
        else
            core_picker_set_rom_count(p->id - 1u, 0, 0);
        printf("RESIDENT_ROM_COUNT core=%u known=%d count=%llu rc=%d\n",
               p->id, rc == 0, (unsigned long long)count, rc);
    }
    fflush(stdout);
}

static void flush_range(const void *p, size_t n)
{
    __sync_synchronize();
    __builtin___clear_cache((char *)p, (char *)p + n);
    __sync_synchronize();
}

static int hw_live(struct app *a)
{
    if (!a || !a->lease_ok || a->failed || !a->identity || !a->cap_map)
        return 0;
    if (g_owner.fd >= 0 && !platform_process_lease_valid(&g_owner,1))
        return 0;
    if (*(volatile uint32_t *)(a->identity + 0) != 0x47424120u ||
        *(volatile uint32_t *)(a->identity + 4) != 0x47420004u)
        return 0;
    return (*(volatile uint32_t *)(a->cap_map + 0x0c) & 3u) == 3u;
}

static int control_wait(struct app *a, uint32_t mask)
{
    unsigned i;
    for (i = 0; i < 1000000u; i++) {
        uint32_t s = *(volatile uint32_t *)(a->cap_map + 0x0c);
        if ((s & 0x60u) || (s & 3u) != 3u)
            return -1;
        if ((s & mask) == mask)
            return 0;
    }
    return -1;
}

static int control_start(struct app *a)
{
    uint32_t c, dma_status, status,core_status,save_status;
    unsigned i;
    if (!a || !a->cap_dma || !a->cap_map)
        return -1;
    status=*(volatile uint32_t *)(a->cap_map+0x0c);
    if((status&0x1ffu)==0x0fu){
        dma_status=*(volatile uint32_t *)(a->cap_dma+0x34);
        if(gba_linux_mailbox_command(&a->mb,0x15,0,0,&core_status)||
           gba_linux_mailbox_command(&a->mb,9,0,0,&save_status)||
           !gba_resume_check(status,*(volatile uint32_t *)a->cap_map,
                             *(volatile uint32_t *)(a->cap_map+4),dma_status,core_status,save_status))return -1;
        puts("GBA_LINUX_STOPPED_CORE_REUSED");return 0;
    }
    c = *(volatile uint32_t *)(a->cap_dma + 0x30);
    *(volatile uint32_t *)(a->cap_dma + 0x30) = c & ~1u;
    /* A disable write clears the VDMA halt observer. Re-read the live S2MM
     * status register after the write so the next control transaction cannot
     * consume stale "halted" evidence. */
    for (i = 0; i < 1000000u; i++) {
        dma_status = *(volatile uint32_t *)(a->cap_dma + 0x34);
        status = *(volatile uint32_t *)(a->cap_map + 0x0c);
        if (i < 4u)
            printf("GBA_CONTROL_WAIT i=%u dma=%08x status=%08x\n",
                   i, dma_status, status);
        if ((dma_status & 1u) && (status & 0x180u) == 0x180u)
            break;
        if ((status & 0x60u) || (status & 3u) != 3u)
            return -1;
    }
    if (i == 1000000u)
        return -1;
    puts("GBA_LINUX_CAPTURE_HALT_OK");
    *(volatile uint32_t *)(a->cap_map + 0x08) = 0x47ba0001u;
    if (control_wait(a, 4u))
        return -1;
    *(volatile uint32_t *)(a->cap_map + 0x08) = 0x47ba0000u;
    *(volatile uint32_t *)(a->cap_map + 0x08) = 0x47ba0002u;
    return control_wait(a, 8u);
}

static int platform_lease(void *ctx, uint64_t gen)
{
    struct app *a = ctx;
    return hw_live(a) && gen == a->generation ? 1 : 0;
}

static int map_lease(void *ctx)
{
    struct app *a = ctx;
    return hw_live(a) ? 0 : -1;
}

static int guard(void *ctx)
{
    return hw_live(ctx) ? 1 : 0;
}

static int clean_rom(void *ctx, const void *p, size_t n)
{
    struct app *a = ctx;
    if (!hw_live(a) || !p || !n)
        return -1;
    flush_range(p, n);
    return hw_live(a) ? 0 : -1;
}

static int resident_save_exchange(void *ctx,unsigned op,unsigned data,unsigned *out)
{
    struct app *a=ctx;
    return gba_linux_mailbox_command(&a->mb,(uint8_t)op,0,data,out);
}
static int resident_save_cache(void *ctx,const void *p,size_t n)
{
    struct app *a=ctx;uintptr_t base=(uintptr_t)a->data,addr=(uintptr_t)p;
    if(!hw_live(a)||!p||!n||addr<base||n>0x00400000u||addr-base>0x00400000u-n)return -1;
    /* /dev/mem is opened O_SYNC; the reserved DDR mapping is uncached. */
    flush_range(p,n);return hw_live(a)?0:-1;
}
static int ensure_save_root(void)
{
    int root,dir,made=0,rc=-1;
    root=open("/mnt/sd",O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);if(root<0)return -1;
    if(mkdirat(root,"fpgaer-linux",0700)==0)made=1;
    else if(errno!=EEXIST)goto done;
    dir=openat(root,"fpgaer-linux",O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
    if(dir<0)goto done;
    if(!made||!fsync(root))rc=0;
    close(dir);
done:
    close(root);return rc;
}

static int restore_save(void *ctx)
{
    struct app *a = ctx;
    struct gba_linux_save_ops ops;
    if (!hw_live(a) || !a->data)return -1;
    memset(&ops,0,sizeof(ops));
    ops.ctx=a;ops.exchange=resident_save_exchange;ops.lease=map_lease;
    ops.invalidate=resident_save_cache;ops.clean=resident_save_cache;
    if(gba_resident_save_restore(&a->resident_save,a->data,0x00400000u,
                                 a->loader.save_kind,a->loader.save_bytes,&ops))return -1;
    puts("GBA_SAVE_RESTORED");return 0;
}

static int clean_frame(void *ctx, uint32_t addr, uint32_t n)
{
    struct app *a = ctx;
    if (!hw_live(a) || !n ||
        (addr != FRAME0 && addr != FRAME1) ||
        n > FRAME_BYTES)
        return -1;
    flush_range((void *)(uintptr_t)addr, n);
    return hw_live(a) ? 0 : -1;
}

static int scalar_apply(void *ctx, int enabled)
{
    struct app *a = ctx;
    uint32_t value;
    if (!hw_live(a) || (enabled != 0 && enabled != 1))
        return -1;
    value = *(volatile uint32_t *)a->gpio;
    value &= ~0x60000000u;
    if (enabled)
        value |= 0x40000000u | (menu_scale_enabled() ? 0x20000000u : 0);
    *(volatile uint32_t *)a->gpio = value;
    __sync_synchronize();
    return hw_live(a) ? 0 : -1;
}

static int menu_stop(void *ctx)
{
    struct app *a = ctx;
    uint64_t start, now;
    uint32_t status;

    if (!hw_live(a))
        return -1;
    now = now_ms();
    start = now;
    *(volatile uint32_t *)a->dma &= ~1u;
    for (;;) {
        status = *(volatile uint32_t *)(a->dma + 4);
        if (status & 0xff0u)
            return -1;
        if (status & 1u)
            return 0;
        if (now < start || now - start > 5000u)
            return -1;
        if (wait_tick(a))
            return -1;
        now = now_ms();
    }
}

static int menu_restore(void *ctx)
{
    struct app *a = ctx;
    int rc;

    if (!hw_live(a))
        return -1;
    rc = system("/tmp/linux_display_init");
    if (rc)
        return -1;
    return hw_live(a) ? 0 : -1;
}

static int video_start(void *ctx)
{
    struct app *a = ctx;

    if (!hw_live(a)) {
        puts("VIDEO_START_LEASE_FAIL");
        return -1;
    }
    if(a->video.started &&
       gba_video_session_rearm(&a->video,a->local_ready && a->local.done &&
                               !a->local.active && !a->local.failed)) {
        puts("VIDEO_REARM_FAIL");return -1;
    }
    if (menu_stop(a)) {
        puts("VIDEO_START_MENU_STOP_FAIL");
        return -1;
    }
    if (menu_restore(a)) {
        puts("VIDEO_START_MENU_RESTORE_FAIL");
        return -1;
    }
    puts("VIDEO_START_MENU_READY");
    /* gba_video_session_start() performs the whole first-frame transaction and
     * records last_frame only after the bootstrap has completed. Do not arm
     * the watchdog before that potentially multi-second operation. */
    if (gba_video_session_start(&a->video)) {
        printf("VIDEO_START_BOOTSTRAP_FAIL phase=%u front_failed=%d capture_fault=%d mmio_fault=%d cap=%08x dma=%08x mm2s=%08x\n",
               a->front.bootstrap.phase,a->front.failed,a->capture.fault,a->mm2s_io.fault,
               *(volatile uint32_t *)(a->cap_map+4),*(volatile uint32_t *)(a->cap_dma+0x34),
               *(volatile uint32_t *)(a->dma+4));
        return -1;
    }
    if (gba_resident_save_attach(&a->resident_save,&a->stop,&a->platform,
                                 &a->capture,&a->video.live.poll,a,clock_ms,10000u))
        return -1;
    if (gba_frontend_return_init(&a->local, &a->video, &a->stop, a,
                                 guard, clock_ms, wait_tick, 10000u))
        return -1;
    a->local_ready = 1;
    puts("GBA_LINUX_VIDEO_STARTED");
    fflush(stdout);
    return 0;
}

static int present(void *ctx, const uint32_t *pixels, uint32_t w, uint32_t h,
                   uint32_t stride)
{
    struct screen *s = ctx;
    int rc = video_pack_rgb24(s->base, s->stride, pixels, stride, w, h);
    __sync_synchronize();
    return rc;
}

static int session_identity(void *ctx)
{
    struct app *a = ctx;
    if (!hw_live(a))
        return -1;
    return gba_abi4_platform_check(&a->platform);
}

static int gba_backend_ready(void *ctx)
{
    struct app *a = ctx;
    if (a->current_core != 3u)
        return access("/cores/gba.bin", R_OK) == 0;
    return gba_menu_frontend_ready(&a->menu_adapter, 3u);
}

static int gba_backend_load(void *ctx, const char *name)
{
    struct app *a = ctx;
    int rc;
    resident_reset_gate_latch(g_reset_gate);
    if(!name||ensure_save_root()||
       gba_resident_save_prepare(&a->resident_save,"/mnt/sd",GBA_SAVE_ROOT,name,a,map_lease)){
        menu_set_status("GBA SAVE DIRECTORY ERROR");return -1;
    }
    rc = gba_menu_frontend_load(&a->menu_adapter, 3u, name);
    printf("RESIDENT_LOAD core=3 name=%s rc=%d\n", name ? name : "-", rc);
    if (!rc)
        menu_set_status("");
    else if (rc == -1)
        menu_set_status("GBA ROM/SAVE REJECTED");
    else
        menu_set_status("GBA HARDWARE QUARANTINED");
    fflush(stdout);
    return rc;
}

static int gba_backend_save(void *ctx)
{
    struct app *a = ctx;
    return gba_menu_frontend_save(&a->menu_adapter, 3u);
}

static int gba_backend_stop(void *ctx)
{
    struct app *a = ctx;
    return gba_menu_frontend_stop(&a->menu_adapter, 3u);
}

static int resident_select(void *ctx, unsigned old_core, unsigned new_core);

#include "resident_fds.inc"
static int legacy_ready(void *ctx) { return ctx != NULL; }
static int nes_load_backend(void *ctx,const char *name) { (void)ctx;resident_reset_gate_latch(g_reset_gate);return k06.attached?k06_load(ctx,name):resident_nes_load(name); }
static int nes_save_backend(void *ctx) { (void)ctx;return k06.attached?k06_save(ctx):resident_nes_save(); }
static int nes_stop_backend(void *ctx) { (void)ctx;return k06.attached?k06_stop(ctx):resident_nes_stop(); }
static int nes_tick_backend(void *ctx,uint64_t now) { struct app *a=ctx;int rc=k06.attached?k06_tick(a):resident_nes_tick(now);if(rc==1)a->frames++;return rc; }
static int gb_load_backend(void *ctx,const char *name) { resident_reset_gate_latch(g_reset_gate);return resident_gb_load(((struct app *)ctx)->current_core,name); }
static int gb_save_backend(void *ctx) { (void)ctx;return resident_gb_save(); }
static int gb_stop_backend(void *ctx) { (void)ctx;return resident_gb_stop(); }
static int gb_tick_backend(void *ctx,uint64_t now) { struct app *a=ctx;int rc=resident_gb_tick(now);if(rc==1)a->frames++;return rc; }

static int gba_backend_tick(void *ctx, uint64_t now)
{
    struct app *a = ctx;
    int rc = gba_video_session_step(&a->video, now);
    if (rc == 1)
        a->frames++;
    if (rc < 0)
        printf("RESIDENT_TICK_FAIL now=%llu last=%llu started=%u failed=%u "
               "live=%d phase=%u capstatus=%08x dmastatus=%08x state=%u\n",
               (unsigned long long)now,
               (unsigned long long)a->video.last_frame,
               a->video.started, a->video.failed, hw_live(a),
               a->video.live.pipeline.phase,
               *(volatile uint32_t *)(a->cap_map + 0x0c),
               *(volatile uint32_t *)(a->cap_dma + 0x34),
               a->frontend.state);
    return rc;
}

static void *map_region(int fd, uintptr_t base, size_t size)
{
    return mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, (off_t)base);
}

static int map_all(struct app *a)
{
    a->memfd = open("/dev/mem", O_RDWR | O_SYNC | O_CLOEXEC);
    if (a->memfd < 0)
        return -1;
#ifdef IO36_GBA_STAMP
    /* Check the cold boot PL before accessing the GP0 SDRAM aperture. */
    if(a->current_core==3){
        volatile uint32_t *stamp=map_region(a->memfd,FPGA_VERSION_PHYS,4096);
        if(stamp==MAP_FAILED)return -1;
        uint32_t id=*stamp;
        if(munmap((void *)stamp,4096) || id!=IO36_GBA_STAMP)return -1;
    }
#endif
    a->gpio = map_region(a->memfd, 0x41210000u, 0x1000u);
    a->dma = map_region(a->memfd, 0x43000000u, MAP_SIZE);
    a->cap_dma = map_region(a->memfd, 0x43010000u, MAP_SIZE);
    a->cap_map = map_region(a->memfd, 0x43c30000u, 0x1000u);
    a->identity = map_region(a->memfd, 0x43c20000u, MAP_SIZE);
    a->mm2s_mb = map_region(a->memfd, 0x43c40000u, 0x1000u);
    a->abi_mailbox = a->identity;
#ifdef AX7020_TV11_DDR
    a->rom = map_region(a->memfd, 0x08000000u, 0x02000000u);
#else
    a->rom = map_region(a->memfd, 0x60000000u, 0x02000000u);
#endif
    a->data = map_region(a->memfd, 0x0a000000u, 0x00400000u);
    if (a->gpio == MAP_FAILED || a->dma == MAP_FAILED ||
        a->cap_dma == MAP_FAILED || a->cap_map == MAP_FAILED ||
        a->identity == MAP_FAILED || a->mm2s_mb == MAP_FAILED ||
        a->rom == MAP_FAILED || a->data == MAP_FAILED)
        return -1;
    return 0;
}

static int init_hw(struct app *a)
{
    if (*(volatile uint32_t *)(a->identity + 0) != 0x47424120u ||
        *(volatile uint32_t *)(a->identity + 4) != 0x47420004u ||
        (*(volatile uint32_t *)(a->cap_map + 0x0c) & 3u) != 3u)
        return -1;
    puts("GBA_LINUX_PL_IDENTITY_OK");
    /* The menu MM2S is intentionally running at this point; menu_stop()
     * retires it before the first game frame. Capture must already be idle. */
    if ((*(volatile uint32_t *)(a->cap_dma + 0x34) & 1u) != 1u)
        return -1;
    puts("GBA_LINUX_CAPTURE_DMA_IDLE_OK");
    a->generation = 1;
    a->lease_ok = 1;
    if (menu_stop(a))
        return -1;
    puts("GBA_LINUX_MENU_STOP_OK");
    if (gba_linux_mailbox_init(&a->mb, a->abi_mailbox, 0x1000u, a,
                               map_lease, tick32, a, 1000000u, 10000u))
        return -1;
    puts("GBA_LINUX_MAILBOX_OK");
    if (control_start(a))
        return -1;
    puts("GBA_LINUX_CORE_CONTROL_OK");
    if (gba_abi4_platform_init(&a->platform, &a->mb, a,
                               platform_lease, a->generation) ||
        gba_abi4_platform_verify(&a->platform))
        return -1;
    puts("GBA_LINUX_PLATFORM_OK");
    if (gba_linux_capture_init(&a->capture, 0x43c30000u, a->cap_map, 0x1000u,
                               0x43010000u, a->cap_dma, MAP_SIZE, a, map_lease))
        return -1;
    puts("GBA_LINUX_CAPTURE_OK");
    puts("GBA_LINUX_VIDEO_BACKEND_OK");
    a->front.capture = &a->capture;
    a->front.clock = clock_ms;
    a->front.clock_ctx = a;
    a->front.wait_tick = wait_tick;
    a->front.timeout = 5000u;
    if (gba_video_mmio_init(&a->mm2s_io, a->gpio, 0x1000u,
                            a->dma, MAP_SIZE, a->mm2s_mb, 0x1000u,
                            a, guard, clean_frame, menu_stop,
                            scalar_apply, menu_restore))
        return -1;
    if (gba_video_session_init(&a->video, &a->front, &a->mm2s_io,
                               &a->capture, a, platform_lease,
                               a->generation, 2000u))
        return -1;
    a->mm2s_io.witness = &a->video.witness;
    if (gba_video_mmio_ops(&a->mm2s_io, &a->front.ops))
        return -1;
    if (gba_session_binding_init(&a->binding, &a->platform, a,
                                 clean_rom, restore_save, video_start) ||
        gba_session_binding_attach(&a->binding, &a->loader))
        return -1;
    puts("GBA_LINUX_BINDING_OK");
    a->loader.directory = GBA_DIR;
    a->loader.destination = a->rom;
    a->loader.rom_base = 0x08000000u;
    a->loader.rom_window = 0x02000000u;
    a->loader.data_base = 0x0a000000u;
    a->loader.data_window = 0x00400000u;
    a->loader.save_kind = 1;
    a->loader.save_bytes = 32768u;
    a->session.frontend = &a->loader;
    a->session.ctx = a;
    a->session.bios_directory = GBA_DIR;
    a->session.bios_name = GBA_BIOS;
    a->session.bios_buffer = calloc(1, 16384u);
    a->session.bios_capacity = 16384u;
    a->session.identity_and_lease = session_identity;
    if (!a->session.bios_buffer ||
        gba_menu_frontend_init(&a->menu_adapter, &a->session, &a->local))
        return -1;
    return 0;
}

static int init_display(struct app *a)
{
    struct fb_var_screeninfo v;
    struct fb_fix_screeninfo f;

    a->fb = open("/dev/fb0", O_RDWR | O_CLOEXEC);
    if (a->fb < 0 || ioctl(a->fb, FBIOGET_VSCREENINFO, &v) ||
        ioctl(a->fb, FBIOGET_FSCREENINFO, &f))
        return -1;
    if (v.xres != 1920u || v.yres != 1080u || v.bits_per_pixel != 24u ||
        v.red.offset != 16u || v.green.offset != 8u || v.blue.offset != 0u ||
        v.xoffset || v.yoffset || f.line_length < 5760u ||
        f.smem_len < (uint64_t)f.line_length * 1080u)
        return -1;
    a->screen.base = mmap(NULL, f.smem_len, PROT_READ | PROT_WRITE,
                          MAP_SHARED, a->fb, 0);
    a->screen.stride = f.line_length;
    a->pixels = calloc(1920u * 1080u, sizeof(*a->pixels));
    return a->screen.base == MAP_FAILED || !a->pixels ? -1 : 0;
}

/* These exact images are the menu-switch candidates previously exercised on
 * the board. Never infer the target from a filename alone. */
#ifdef AX7020_INPUT_ABI_ALL32
#include "threecore_abi32_images.h"
#else
static const uint8_t resident_hashes[3][32] = {
 {0x0e,0xbc,0xce,0x3f,0x58,0x4d,0x11,0x8b,0xdc,0x82,0xe7,0xfd,0xa6,0xe9,0x43,0x8f,0x0e,0x63,0xf4,0xe9,0x59,0xaf,0x28,0xfa,0xa2,0x52,0x7b,0x76,0xaf,0xee,0xdb,0x24},
 {0x9d,0x45,0x2f,0x2b,0x1d,0x91,0x63,0x98,0xfb,0x14,0x5c,0x6a,0x3d,0xa6,0x48,0xb5,0xe0,0x20,0x3d,0xfa,0xec,0x4c,0x3d,0x96,0xff,0xfd,0x8c,0xb0,0x4a,0xb3,0x4a,0xa4},
 {0x3a,0xbc,0x3d,0x4c,0xe7,0xe3,0x81,0x9d,0x5a,0x7c,0x70,0x93,0x25,0xa2,0x94,0x2a,0x52,0x30,0x52,0x78,0x90,0x6c,0xa4,0xdb,0x79,0x6d,0xde,0x52,0xb4,0x46,0xc5,0x9a}
};
#endif
static int switch_lease(void *ctx) { struct app *a=ctx; return a && a->lease_ok && a->lockfd>=0 && (g_owner.fd<0 || platform_process_lease_valid(&g_owner,1)); }
static int switch_halted(struct app *a)
{
    uint32_t s=*(volatile uint32_t *)(a->dma+4);
    return (s&0xff1u)==1u;
}
static int resident_switch(struct app *,unsigned,unsigned);
#include "resident_launch.inc"
#include "resident_snes.inc"
#include "resident_sms.inc"
#ifdef AX7020_NEO_IMAGE
#include "resident_neogeo.inc"
#ifdef NEO_DIAG_STAMP
#include "resident_neogeo_diag.inc"
#endif
#endif
#ifdef AX7020_GAME_IMPORT
int import_neo_allowed(const char *name,unsigned size,const unsigned char *digest){
#ifdef AX7020_NEO_IMAGE
    if(!strcmp(name,AES_GAME))return size==0x790000u && !memcmp(digest,bstars_digest,32);
    for(unsigned i=0;i<sizeof carts/sizeof carts[0];i++)
        if(!strcmp(name,carts[i].name))
            return size==carts[i].bytes && !memcmp(digest,carts[i].hash,32);
#else
    (void)name;(void)size;(void)digest;
#endif
    return 0;
}
#endif
static int switch_verify(void *ctx,unsigned old,unsigned next)
{
    struct app *a=ctx; (void)next;
#ifdef AX7020_NEO_IMAGE
    if(old==6)return next==3 && aes_source(ctx)?0:-2;
    if(next==6 && aes.ram_sms)
        return old==5 && a->current_core==5 && a->frontend.active==6 &&
               a->frontend.state==CONSOLE_GAME_LIST && aes.verified &&
               a->switch_count==1 && sms_list_valid(a) ? 0 : -1;
    if(next==6)return old==3 && a->current_core==3 && a->frontend.active==6 &&
        a->frontend.state==CONSOLE_GAME_LIST && aes.verified && !aes.video_free &&
        (*(volatile uint32_t *)(a->cap_dma+0x34)&0xff1u)==1u ? 0 : -1;
#endif
    unsigned physical=a->frontend.active==6 ? 3 : a->frontend.active;
    if(a->frontend.state!=CONSOLE_CORE_MENU || physical!=old ||
       a->current_core!=old || (next==4 && !snes_ready(a)))return -1;
    if(next==5&&!sms_ready(a))return -1;
    if(old==1 && k06.attached && !k06_safe())return -1;
    if(old==5)return sms_list_valid(a)?0:-1;
    if(old==4)return snes_safe(a)?0:-1;
    return
        (*(volatile uint32_t *)(a->cap_dma+0x34)&0xff1u)==1u ? 0 : -1;
}
static int switch_stop(void *ctx,unsigned old,unsigned next)
{
    struct app *a=ctx;uint64_t end=now_ms()+2000u;(void)old;(void)next;
    if(old==5)return sms_leave(a);
    if(old==4)return snes_drain(a);
    *(volatile uint32_t *)a->dma &= ~1u;__sync_synchronize();
    while(now_ms()<end){if(switch_halted(a))return 0;usleep(1000);}
    return -2;
}
static int switch_drain(void *ctx,unsigned old,unsigned next)
{
    struct app *a=ctx;(void)old;(void)next;
    if(old==5)return sms_retired(a)?0:-2;
    if(old==4)return snes_frozen(a)?0:-2;
    return switch_halted(a) && (*(volatile uint32_t *)(a->cap_dma+0x34)&0xff1u)==1u ? 0 : -2;
}
static int switch_guard(void *ctx,unsigned old,unsigned next)
{
    struct app *a=ctx;(void)next;
#ifdef AX7020_NEO_IMAGE
    if(old==6)return next==3 && aes_drained(ctx);
#endif
    if(old==5)return a->current_core==5&&!a->input.active_bits&&sms_retired(a);
    if(old==4)return a->current_core==4 && !a->input.active_bits && snes_frozen(a);
    return a->current_core==old && !a->input.active_bits && switch_halted(a) &&
           (*(volatile uint32_t *)(a->cap_dma+0x34)&0xff1u)==1u;
}
static int switch_unbind(void *ctx,unsigned old,unsigned next)
{
    struct app *a=ctx;(void)next;
#ifdef AX7020_NEO_IMAGE
    if(next==6 && aes_release_video(a))return -2;
#endif
    if(old==1 && k06.attached)return k06_close();
    if(old==1)resident_nes_close();
    if(old==2 || old==7)resident_gb_close();
    if(old==3){free(a->session.bios_buffer);a->session.bios_buffer=NULL;a->local_ready=0;}
    return 0;
}
static int switch_identity(void *ctx,unsigned old,unsigned next)
{
    struct app *a=ctx;uint32_t id=0,abi=0,cart=0,mb=0,cap=0;int ok=0;(void)old;
#ifdef AX7020_NEO_IMAGE
    if(next==6)return aes_admit(a);
    if(old==6 && aes_detach(a))return -2;
#endif
    if(next==5){
        int rc=sms_admit(a);
#ifdef AX7020_CORE_PACKAGES
        if(!rc && package_pending_linear()){
            unsigned signature=0;
            if(sms_cmd(ROM_V1_PROBE,0,0,&signature) || signature!=ROM_V1_MAGIC){
                puts("ROM1_INTERFACE_MISMATCH");
                return -2;
            }
            if(package_md_v8()){
                if(sms_cmd(0x7d,0,0,&signature) || signature!=0x4d440803u)return -2;
                puts("MD_V8_SRAM_PCM_PAL");
            }
        }
#endif
        return rc;
    }
    if(next==4)return snes_admit(a);
    if(next==1 && k06_selected())return k06_identity(a);
    if(next==1){cart=*(volatile uint32_t *)(a->gpio+8);mb=*(volatile uint32_t *)(a->mm2s_mb+0x38);cap=*(volatile uint32_t *)(a->cap_dma+0x34);ok=(cart&0xfffu)==0x4ffu&&(mb&3u)==2u&&(cap&1u);}
    else {id=*(volatile uint32_t *)a->identity;abi=*(volatile uint32_t *)(a->identity+4);
        if(next==2 || next==7)ok=id==0x47422020u&&abi==0x47420003u;
#ifdef AX7020_GBC_IMAGE
        /* GB and GBC intentionally share the mailbox ABI. Check USR_ACCESS too. */
        if(ok && next==7){
            volatile uint32_t *stamp=map_region(a->memfd,FPGA_VERSION_PHYS,4096);
            if(stamp==MAP_FAILED)return -2;
            ok=(*stamp==package_stamp(7,AX7020_GBC_STAMP));
            if(munmap((void *)stamp,4096))return -2;
        }
#endif
        if(next==3)ok=id==0x47424120u&&abi==0x47420004u;}
    printf("RESIDENT_SWITCH_ID core=%u id=%08x abi=%08x cart=%08x ok=%d\n",next,id,abi,cart,ok);
    return ok?0:-2;
}
static int switch_nop(void *ctx,unsigned old,unsigned next) { (void)ctx;(void)old;(void)next;return 0; }
static int switch_display(void *ctx,unsigned old,unsigned next)
{
    struct app *a=ctx;int rc;(void)old;
#ifdef AX7020_NEO_IMAGE
    if(next==6){
        if(!aes.binding.session.initialized || !aes_settled(a))return -2;
        a->current_core=6;
        return 0;
    }
#endif
    if(system("/tmp/linux_display_init")!=0)return -2;
    if(next==1 && k06_selected())rc=k06_init(a);
    else if(next==1)rc=resident_nes_init(a->memfd,&a->input,a->screen.base,a->screen.stride);
    else if(next==2 || next==7)rc=resident_gb_init(a->memfd);
    else if(next==4||next==5)rc=0;
    else rc=init_hw(a);
    if(rc)return -2;
    if(next==3 && menu_restore(a))return -2;
    a->current_core=next;refresh_versions(a);return 0;
}
static int setup_switch(struct app *a)
{
    static const char *names[3]={"nes.bin","gb.bin","gba.bin"};
    static const char *fw[3]={"fc-nes.bin","fc-gb.bin","fc-gba.bin"};unsigned i;
    struct threecore_switch_linux *s=&a->sw;
    memset(s,0,sizeof(*s));
    if(mkdir("/lib/firmware",0755)&&errno!=EEXIST)return -1;
    s->ctx=a;s->lease=switch_lease;s->guard=switch_guard;s->clock=clock_ms;s->wait_tick=wait_tick;
    s->phase_timeout=10000;s->total_timeout=60000;s->firmware_dir="/lib/firmware";
    s->manager_dir="/sys/class/fpga_manager/fpga0";
    s->platform=(struct console_switch_ops){a,switch_verify,0,0,switch_unbind,0,switch_identity,switch_nop,switch_nop,switch_display};
    for(i=1;i<=3;++i){s->core[i]=(struct console_core_ops){a,switch_stop,switch_drain};
        s->target[i].source_dir="/cores";s->target[i].source_name=names[i-1];s->target[i].firmware_name=fw[i-1];
        memcpy(s->target[i].sha256,resident_hashes[i-1],32);}
#ifdef AX7020_NEO_IMAGE
    aes_setup(s);
#endif
#ifdef AX7020_GBC_IMAGE
    static const uint8_t gbc_hash[32]=AX7020_GBC_IMAGE;
    s->core[7]=s->core[2];
    s->target[7]=(struct threecore_target){"/cores","gbc.bin","fc-gbc.bin",{0}};
    memcpy(s->target[7].sha256,gbc_hash,32);
#endif
    sms_setup(a,s);
    s->core[5]=(struct console_core_ops){a,switch_stop,switch_drain};
    s->core[4]=(struct console_core_ops){a,switch_stop,switch_drain};
#ifdef AX7020_SNES_IMAGE
    static const uint8_t hash[32]=AX7020_SNES_IMAGE;
    s->target[4].source_dir="/cores";
    s->target[4].source_name="snes.bin";
    s->target[4].firmware_name="fc-snes.bin";
    memcpy(s->target[4].sha256,hash,32);
    a->senabled=snes_map(a)==0;
#endif
    return threecore_switch_linux_init(s)||threecore_input13_attach(s,&a->switch_bridge,&a->input)?-1:0;
}
#ifdef AX7020_NEO_IMAGE
/* The list is available via GBA. Only aes_ready permits cartridge loading. */
static int aes_menu_ready(void *ctx)
{
    struct app *a=ctx;
    if(aes.ram_sms || a->current_core==3)return aes_ready(a);
    return a->current_core>=1 && (a->current_core<=5 || a->current_core==7) && aes.enabled &&
           !a->failed && !a->sw.adapter.quarantined && !aes.video_free &&
           g_owner.fd>=0 && gba_backend_ready(a);
}
#endif
static int resident_select(void *ctx,unsigned old,unsigned next)
{
    struct app *a=ctx;
#ifdef AX7020_NEO_IMAGE
    if(next==6 && aes.ram_sms)
        return old==5 && a->frontend.state==CONSOLE_CORE_MENU && aes_ready(a)?0:-1;
    if(old==6 && a->current_core==3)old=3;
    if(next==6){
        if(old!=a->current_core || a->frontend.state!=CONSOLE_CORE_MENU ||
           !aes_menu_ready(a))return -1;
        if(old!=3){
            int rc=resident_switch(a,old,3);
            if(rc)return rc;
        }
        return aes_ready(a)?0:-2;
    }
#endif
    if(old!=a->current_core || a->frontend.state!=CONSOLE_CORE_MENU)return -2;
    return resident_switch(a,old,next);
}
static int resident_switch(struct app *a,unsigned old,unsigned next)
{
    uint64_t start=now_ms();int rc;
    if(old==next)return 0;
    resident_reset_gate_latch(g_reset_gate);
    /* The supervisor's existing reset sequence is GBA-specific. Once a
     * switch begins, a failure must not invoke it on an unknown PL image. */
    notify_supervisor(a->state_fd,'X');
    ++a->switch_count;
    const char *saved_fw=a->sw.manager.firmware[5];
    if(next==5 && k02_psx())a->sw.manager.firmware[5]=a->sw.target[5].firmware_name;
    rc=threecore_input13_select(&a->sw,&a->switch_bridge,old,next,0);
    a->sw.manager.firmware[5]=saved_fw;
#ifdef AX7020_INPUT_ABI_ALL32
    if(!rc && next!=6){
        uint32_t control=a->input.control32?*(volatile uint32_t *)a->input.control32:0;
        if(!a->input.split32 || (control&0xfcu)!=0x24u)rc=-2;
        printf("RESIDENT_INPUT32 core=%u control=%02x buttons=%08x rc=%d\n",next,control,
               a->input.buttons32?*(volatile uint32_t *)a->input.buttons32:0,rc);
    }
#endif
    printf("RESIDENT_SWITCH old=%u next=%u rc=%d elapsed_ms=%llu\n",old,next,rc,(unsigned long long)(now_ms()-start));fflush(stdout);
    return rc;
}

static void on_signal(int sig)
{
    (void)sig;
    g_app.failed = 1;
}

static void on_guide(int sig)
{
    (void)sig;
    g_guide_requested = 1;
}

static void on_supervisor_stop(int sig)
{
    (void)sig;
    g_supervisor_stop = 1;
}

static int stage_probe(struct app *a)
{
    puts("RESIDENT_STAGE_COMM serial");
    fflush(stdout);
    memset(a, 0, sizeof *a); a->memfd = a->fb = a->lockfd = -1;
    puts("RESIDENT_STAGE_COMM map_begin"); fflush(stdout);
    if (map_all(a)) { puts("RESIDENT_STAGE_COMM map_fail"); return 1; }
    puts("RESIDENT_STAGE_COMM map_ok"); fflush(stdout);
    if (init_display(a)) { puts("RESIDENT_STAGE_COMM display_fail"); return 1; }
    puts("RESIDENT_STAGE_COMM display_ok"); fflush(stdout);
    if (init_hw(a)) { puts("RESIDENT_STAGE_COMM hw_fail"); return 1; }
    puts("RESIDENT_STAGE_COMM hw_ok"); fflush(stdout);
    if (input13_open(&a->input) || input13_bind_core(&a->input, 3u)) {
        puts("RESIDENT_STAGE_COMM input_fail"); return 1;
    }
    puts("RESIDENT_STAGE_COMM input_ok"); fflush(stdout);
    input13_close(&a->input);
    return 0;
}

static int select_named_core_game(struct app *a, unsigned core, const char *target)
{
    unsigned i;
    int rc;
    unsigned slot=core;
#ifdef AX7020_SEGA_SLOTS
    if(core==5 && target){
        int mode=sega_media_mode(target);
        if(mode==SEGA_GG)slot=MENU_GG_SLOT;
        if(mode==SEGA_SG1000)slot=MENU_SG_SLOT;
        if(a->frontend.state==CONSOLE_GAME_LIST && package_active()!=slot &&
           console_frontend_back(&a->frontend))return -1;
    }
#endif
    if (a->frontend.state==CONSOLE_CORE_MENU && console_frontend_select(&a->frontend, slot))
        return -1;
    if (a->frontend.state!=CONSOLE_GAME_LIST || a->frontend.active!=core || a->current_core!=core)
        return -1;
    if (!target)
        return 0;
    for (i=0;menu_selected() && i<menu_count();++i) {
        if(console_input_step(&a->runtime.input,MENU_LEFT,0) ||
           console_input_step(&a->runtime.input,0,0))return -1;
    }
    if(menu_selected())return -1;
    for (i = 0; i < menu_count(); ++i) {
        const char *name = menu_index_name(menu_selected());
        if(core==4 && name)printf("SNES_INDEX %u %s\n",menu_selected(),name);
        if (name && !strcmp(name, target))
            return 0;
        rc = console_input_step(&a->runtime.input, MENU_RIGHT, 0);
        if (rc)
            return -1;
        rc = console_input_step(&a->runtime.input, 0, 0);
        if (rc)
            return -1;
    }
    return -1;
}
static int select_named_game(struct app *a,const char *target)
{
    return select_named_core_game(a,3u,target);
}

struct frame_stats {
    uint32_t crc;
    uint64_t pixels;
    uint64_t white;
    uint64_t black;
};

static uint32_t crc32_bytes(const uint8_t *p, size_t n)
{
    uint32_t crc = 0xffffffffu;
    size_t i;
    unsigned bit;
    for (i = 0; i < n; ++i) {
        crc ^= p[i];
        for (bit = 0; bit < 8u; ++bit)
            crc = (crc >> 1) ^ (0xedb88320u & (0u - (crc & 1u)));
    }
    return ~crc;
}

static int frame_stats(uint32_t address, struct frame_stats *out)
{
    int fd;
    volatile uint8_t *p;
    size_t i;
    if (!out) {
        errno = EINVAL;
        return -1;
    }
    fd = open("/dev/mem", O_RDONLY | O_SYNC | O_CLOEXEC);
    if (fd < 0)
        return -1;
    p = mmap(NULL, FRAME_BYTES, PROT_READ, MAP_SHARED, fd, (off_t)address);
    if (p == MAP_FAILED) {
        close(fd);
        return -1;
    }
    memset(out, 0, sizeof(*out));
    for (i = 0; i + 2u < FRAME_BYTES; i += 3u) {
        uint8_t r = p[i], g = p[i + 1u], b = p[i + 2u];
        out->pixels++;
        if (r == 0xffu && g == 0xffu && b == 0xffu)
            out->white++;
        if (r == 0 && g == 0 && b == 0)
            out->black++;
    }
    out->crc = crc32_bytes((const uint8_t *)p, FRAME_BYTES);
    (void)munmap((void *)p, FRAME_BYTES);
    close(fd);
    return 0;
}

static void log_frame_stats(uint32_t address, const char *which)
{
    struct frame_stats s;
    if (frame_stats(address, &s))
        printf("RESIDENT_FRAME %s addr=%08x error=%d\n", which, address, errno);
    else
        printf("RESIDENT_FRAME %s addr=%08x crc=%08x pixels=%llu "
               "white=%llu black=%llu\n", which, address, s.crc,
               (unsigned long long)s.pixels,
               (unsigned long long)s.white,
               (unsigned long long)s.black);
    fflush(stdout);
}

static int run_diagnostic(struct app *a, const struct resident_options *opts,
                          int state_fd)
{
    uint64_t start;
    unsigned frames = 0;
    int rc;
    if (!opts || !opts->diag_game)
        return -1;
    if (select_named_game(a, opts->diag_game)) {
        printf("RESIDENT_DIAG_SELECT_FAIL name=%s\n", opts->diag_game);
        return 1;
    }
    if ((rc = console_runtime_step(&a->runtime, 0, now_ms())) < 0)
        return 1;
    rc = console_frontend_load(&a->frontend);
    printf("RESIDENT_DIAG_LOAD name=%s rc=%d\n", opts->diag_game, rc);
    fflush(stdout);
    if (rc)
        return 2;
    start = now_ms();
    while (frames < opts->diag_frames) {
        uint64_t now;
        if (a->failed || g_guide_requested)
            break;
        now = now_ms();
        rc = core_frontend_registry_tick(&a->registry_front,
                                         a->frontend.active, now);
        if (rc < 0) {
            printf("RESIDENT_DIAG_VIDEO_FAIL rc=%d phase=%u frames=%llu "
                   "capctl=%08x capstatus=%08x dmastatus=%08x dmactl=%08x\n",
                   rc, a->video.live.pipeline.phase,
                   (unsigned long long)a->video.live.pipeline.frames,
                   *(volatile uint32_t *)(a->cap_map + 0x08),
                   *(volatile uint32_t *)(a->cap_map + 0x04),
                   *(volatile uint32_t *)(a->cap_dma + 0x34),
                   *(volatile uint32_t *)(a->cap_dma + 0x30));
            return 2;
        }
        if (rc == 1) {
            frames++;
            if ((frames % 30u) == 0u) {
                printf("RESIDENT_DIAG_PROGRESS frames=%u phase=%u "
                       "pipeline_frames=%llu\n", frames,
                       a->video.live.pipeline.phase,
                       (unsigned long long)a->video.live.pipeline.frames);
                fflush(stdout);
            }
        }
        if (now < start || now - start > 30000u) {
            puts("RESIDENT_DIAG_FRAME_TIMEOUT");
            return 2;
        }
        if (wait_tick(a))
            return 2;
    }
    printf("RESIDENT_DIAG_FRAMES frames=%u pipeline_frames=%llu phase=%u\n",
           frames, (unsigned long long)a->video.live.pipeline.frames,
           a->video.live.pipeline.phase);
    log_frame_stats(FRAME0, "frame0");
    log_frame_stats(FRAME1, "frame1");
    rc = console_frontend_return(&a->frontend);
    printf("RESIDENT_DIAG_RETURN rc=%d\n", rc);
    if (rc)
        return 2;
    if (console_frontend_back(&a->frontend) ||
        console_runtime_step(&a->runtime, 0, now_ms())) {
        puts("RESIDENT_DIAG_MENU_FAIL");
        return 2;
    }
    notify_supervisor(state_fd, 'M');
    puts("RESIDENT_DIAG_OK");
    return 0;
}

static int run_multicore_test(struct app *a,const struct resident_options *opts,int state_fd)
{
    const char *games[7]={opts->test_nes,opts->test_gb,opts->test_gba,opts->test_snes,opts->test_sms,NULL,opts->test_gbc};
    unsigned core;
    for(core=1;core<=AX7020_CORE_COUNT;++core){
        if(!games[core-1])continue;
        unsigned expected=a->switch_count+(a->current_core!=core);
        for(unsigned pass=0;pass<2;++pass){
        const char *game=pass?opts->second[core-1]:games[core-1];
        if(!game)break;
        uint64_t start=now_ms(),load_start,deadline;unsigned frames=0;int rc;uint32_t levels;
        rc=select_named_core_game(a,core,game);
        printf("RESIDENT_TEST_SELECT core=%u rc=%d elapsed_ms=%llu\n",core,rc,(unsigned long long)(now_ms()-start));
        if(rc||a->switch_count!=expected)return 2;
        refresh_versions(a);
        load_start=now_ms();rc=console_frontend_load(&a->frontend);
        printf("RESIDENT_TEST_LOAD core=%u rc=%d elapsed_ms=%llu name=%s\n",core,rc,(unsigned long long)(now_ms()-load_start),game);
        fflush(stdout);if(rc)return 2;
        notify_supervisor(state_fd,'G');deadline=now_ms()+(core==4 ? 180000u : 30000u);
        while(frames<opts->diag_frames){
            if(read_levels(a,&levels))return 2;
            rc=resident_game_tick(a,resident_clock,resident_core_tick,core);
            if(rc<0){
                printf("RESIDENT_TEST_TICK_FAIL core=%u rc=%d frames=%u\n",core,rc,frames);
                if(((core==4 && snes_safe(a) && snes_linux_release_aborted(&a->sio)) ||
                    ((core==2 || core==7) && switch_lease(a) && resident_gb_stalled())) &&
                   !console_frontend_return(&a->frontend))notify_supervisor(state_fd,'M');
                return 2;
            }
            if(rc==1){++frames;if(frames%30u==0){printf("RESIDENT_TEST_FRAMES core=%u frames=%u\n",core,frames);fflush(stdout);}}
            if(now_ms()>deadline){printf("RESIDENT_TEST_TIMEOUT core=%u frames=%u\n",core,frames);return 2;}
            if(core==4)snes_pace(a);else if(wait_tick(a))return 2;
        }
        start=now_ms();
        rc=console_frontend_return(&a->frontend);
        if(core==4){
            printf("SNES_TEST_RETURN rc=%d elapsed_ms=%llu physical=%u changes=%u\n",
                rc,(unsigned long long)(now_ms()-start),a->current_core,a->changes);
            if(a->current_core!=4 || !a->changes)return 2;
        }
        printf("RESIDENT_TEST_RETURN core=%u rc=%d frames=%u\n",core,rc,frames);fflush(stdout);
        if(rc)return 2;
        notify_supervisor(state_fd,'M');
        if(a->current_core!=core || a->switch_count!=expected ||
           a->frontend.state!=CONSOLE_GAME_LIST || a->frontend.active!=core)return 2;
        refresh_versions(a);
        printf("RESIDENT_STAY core=%u game=%u switches=%u return_ms=%llu\n",core,pass+1,
               a->switch_count,(unsigned long long)(now_ms()-start));
        }
        if(console_frontend_back(&a->frontend))return 2;
    }
    if(console_frontend_select(&a->frontend,3)||console_frontend_back(&a->frontend)||
       console_runtime_step(&a->runtime,0,now_ms())<0)return 2;
    puts("RESIDENT_MULTICORE_TEST_PASS");fflush(stdout);notify_supervisor(state_fd,'T');
    return 0;
}

static int run_child(int state_fd, const struct resident_options *opts)
{
    struct app *a = &g_app;
    uint32_t levels = 0;
    uint64_t now, startup=now_ms();
    int lockfd, rc, in_game = 0;

    memset(a, 0, sizeof *a);
    a->memfd = a->fb = a->lockfd = -1;
    a->state_fd = state_fd;
    a->current_core = 3;
    g_guide_requested = 0;
    signal(SIGINT, on_signal);
    signal(SIGTERM, on_signal);
    signal(SIGUSR1, on_guide);
    signal(SIGPIPE, SIG_IGN);
    if (reserved_ddr_check("/proc/device-tree/reserved-memory")) {
        puts("GBA_LINUX_RESERVED_FAIL");
        return 1;
    }
    if (g_owner.fd >= 0) {
        if (!platform_process_lease_valid(&g_owner,1)) { puts("GBA_LINUX_PLATFORM_BUSY"); return 1; }
        lockfd = g_owner.fd;
    } else {
        lockfd = open("/run/fc-pl-owner.lock", O_CREAT | O_RDWR | O_CLOEXEC | O_NOFOLLOW, 0600);
        if (lockfd < 0 || flock(lockfd, LOCK_EX | LOCK_NB)) {
            puts("GBA_LINUX_PLATFORM_BUSY");
            return 1;
        }
    }
    a->lockfd = lockfd;
    puts("RESIDENT_STAGE lock");
#ifdef AX7020_NEO_IMAGE
    if(opts && opts->neo_ram_sms){
        resident_reset_gate_latch(g_reset_gate);
        notify_supervisor(state_fd,'X');
#ifdef NEO_DIAG_STAMP
        if(opts->neo_ram_sms==2){
            int result=diag_start(a);
            printf("AES_DIAG_EXIT rc=%d\n",result);
            return 2;
        }
#endif
        aes.ram_sms=1;
        a->current_core=5;
        a->lease_ok=1;
        if(map_all(a) || setenv("AX7020_GAME_ROOT",AES_RAM_ROOT,1) ||
           input13_open(&a->input) || setup_switch(a) || !aes_ready(a) ||
           !sms_valid(a) || !sms_normal(a) || sms_rd(a,SC+4) ||
           sms_rd(a,SC+16) || (sms_rd(a,SC+8)&~1u)!=4 || aes_sms_handoff(a)){
            puts("AES_RAM_SMS_HANDOFF_REFUSED");return 2;
        }
        a->backends[5]=(struct core_backend_ops){a,aes_menu_ready,aes_load,aes_save,aes_return,aes_tick,resident_select};
        if(core_standard_profiles_init(&a->registry,&a->profiles,a->backends) ||
           core_frontend_registry_init(&a->registry_front,&a->registry) ||
           console_frontend_init(&a->frontend,core_frontend_registry_ops(&a->registry_front),
                                 &a->registry_front,5) ||
           console_frontend_select(&a->frontend,6) || console_frontend_load(&a->frontend)){
            puts("AES_RAM_LOAD_FAIL");return 2;
        }
        notify_supervisor(state_fd,'A');
        puts("AES_RAM_POLL");
        while(!a->failed){
            if(read_levels(a,&levels) || resident_core_tick(a,6,now_ms())<0){
                puts("AES_RAM_QUARANTINE");return 2;
            }
            usleep(1000);
        }
        return 2;
    }
#endif
    if (map_all(a) || init_hw(a)) {
        puts("GBA_LINUX_HW_INIT_FAIL");
        return 1;
    }
    refresh_versions(a);
    memset(a->backends,0,sizeof(a->backends));
    a->backends[0]=(struct core_backend_ops){a,legacy_ready,nes_load_backend,nes_save_backend,nes_stop_backend,nes_tick_backend,resident_select};
    a->backends[1]=(struct core_backend_ops){a,legacy_ready,gb_load_backend,gb_save_backend,gb_stop_backend,gb_tick_backend,resident_select};
#ifdef AX7020_GBC_IMAGE
    a->backends[6]=a->backends[1];
#endif
    a->backends[2]=(struct core_backend_ops){a,gba_backend_ready,gba_backend_load,gba_backend_save,gba_backend_stop,gba_backend_tick,resident_select};
#ifdef AX7020_NEO_IMAGE
    a->backends[5]=(struct core_backend_ops){a,aes_menu_ready,aes_load,aes_save,aes_return,aes_tick,resident_select};
#endif
    a->backends[4]=(struct core_backend_ops){a,sms_ready,sms_load,sms_save,sms_stop,sms_tick,resident_select};
    a->backends[3]=(struct core_backend_ops){a,snes_ready,snes_load_backend,snes_save_backend,snes_stop_backend,snes_tick_backend,resident_select};
    if(core_standard_profiles_init(&a->registry,&a->profiles,a->backends)||
       core_frontend_registry_init(&a->registry_front,&a->registry))return 1;
    puts("RESIDENT_STAGE hw");
    if (menu_restore(a)) {
        puts("RESIDENT_MENU_DISPLAY_RESTORE_FAIL");
        return 1;
    }
    puts("RESIDENT_STAGE menu_display");
    if (init_display(a)) {
        puts("GBA_LINUX_DISPLAY_INIT_FAIL");
        return 1;
    }
    puts("RESIDENT_STAGE display");
    if (input13_open(&a->input) || input13_bind_core(&a->input, 3u) ||
        read_levels(a, &levels)) {
        puts("GBA_LINUX_INPUT_INIT_FAIL");
        return 1;
    }
    puts("RESIDENT_STAGE input");
#ifdef AX7020_INPUT_ABI_ALL32
    if(!a->input.split32 || !a->input.control32 ||
       ((*(volatile uint32_t *)a->input.control32)&0xfcu)!=0x24u){
        puts("RESIDENT_INPUT32_INITIAL_FAIL");return 1;
    }
    printf("RESIDENT_INPUT32 core=3 control=%02x buttons=%08x rc=0\n",
           *(volatile uint32_t *)a->input.control32,*(volatile uint32_t *)a->input.buttons32);
#endif
    if(setup_switch(a)){puts("RESIDENT_SWITCH_INIT_FAIL");return 1;}
    menu_reset();
    struct console_frontend_ops launch_ops=*core_frontend_registry_ops(&a->registry_front);
    launch_ops.load=launch_game;
    if (console_frontend_init(&a->frontend,
                              &launch_ops,
                              &a->registry_front, 3) ||
        console_runtime_init(&a->runtime, &a->frontend, a->pixels,
                             1920u, 1080u, 1920u, present, &a->screen, levels)) {
        puts("GBA_LINUX_MENU_INIT_FAIL");
        return 1;
    }
    puts("RESIDENT_STAGE runtime");
#ifdef TV14_TITLES
    title_table_open("/mnt/sd/fpgaer-linux");
#endif
#ifdef TV11_AUDIO9
    /* Keep the v8 BOOT.BIN untouched. Move off its old GBA fabric before
     * asking the normal checked switch path to install the v9 GBA image. */
    int boot_gba=a9_boot_gba_needed(a->memfd);
    if(boot_gba<0)return 1;
    if(boot_gba && (package_switch(&a->frontend,1) || package_switch(&a->frontend,3) ||
                    a9_boot_gba_needed(a->memfd)!=0))return 2;
    puts("A9_BOOT_READY");
#endif
#ifdef AX7020_CORE_PACKAGES
    if(!getenv("AX7020_GAME_ROOT") && !(opts && (opts->auto_game || opts->diag_game)))
        package_discover("/mnt/sd",a->sw.target);
#endif
    if(opts && (opts->test_sms || opts->test_snes || opts->test_gba || opts->test_nes || opts->test_gb || opts->test_gbc)){
        seed_rom_counts(a);
        rc=run_multicore_test(a,opts,state_fd);
        input13_close(&a->input);
        return rc;
    }
    if (opts && opts->diag_game) {
        seed_rom_counts(a);
        rc = run_diagnostic(a, opts, state_fd);
        input13_close(&a->input);
        return rc;
    }
#ifdef AX7020_NEO_IMAGE
    if(aes.ram_test){
        if(console_frontend_select(&a->frontend,6))return 2;
        menu_set_status("AES - GUIDE RETURNS TO MENU");
        if(aes.ram_test==1 && console_frontend_load(&a->frontend))return 2;
    }
#endif
    if (opts && opts->auto_game) {
        seed_rom_counts(a);
        if (select_named_game(a, opts->auto_game) ||
            console_runtime_step(&a->runtime, levels, now_ms()) ||
            console_frontend_load(&a->frontend)) {
            printf("RESIDENT_AUTO_LOAD_FAIL name=%s\n", opts->auto_game);
            if(a->frontend.state==CONSOLE_QUARANTINED)notify_supervisor(state_fd,'X');
            return 2;
        }
        printf("RESIDENT_AUTO_LOAD_OK name=%s\n", opts->auto_game);
        fflush(stdout);
    }
#ifdef AX7020_MENU_MEMORY
    if(a->frontend.state==CONSOLE_CORE_MENU && !getenv("AX7020_GAME_ROOT"))
        menu_memory_open("/mnt/sd/fpgaer-linux",&a->runtime.input);
#ifdef TV_FAVORITES
    if(!getenv("AX7020_GAME_ROOT"))favorites_open("/mnt/sd/fpgaer-linux",levels);
#endif
#endif
    if ((rc = console_runtime_step(&a->runtime, levels, now_ms())) < 0) {
        printf("RESIDENT_MENU_RENDER_FAIL rc=%d\n", rc);
        return 1;
    }
#ifdef AX7020_GAME_IMPORT
    if(a->frontend.state==CONSOLE_CORE_MENU && !getenv("AX7020_GAME_ROOT"))firmware_booted();
#endif
    puts("RESIDENT_MENU_READY core=menu");
    printf("RESIDENT_MENU_READY_MS %llu\n",(unsigned long long)(now_ms()-startup));
#ifdef AX7020_NEO_IMAGE
    if(!aes.ram_test)
#endif
    {
#ifdef TV18_INDEX
        menu_async_prefer(a->runtime.input.picker.selected+1);
#endif
        if(menu_async_start(menu_prewarm_sd_for_core,menu_cached_rom_count)){
            puts("RESIDENT_INDEX_WORKER_FAIL");return 1;
        }
        g_index_async=1;g_index_reported=0;
    }
    /* No supervisor-side proof currently covers every PL master or a stopped
     * clock. Keep the automatic reset gate closed even in the core menu. */
    notify_supervisor(state_fd, 'M');
    while (!a->failed) {
#ifdef TV18_INDEX
        if(a->frontend.state==CONSOLE_CORE_MENU)
            menu_async_prefer(a->runtime.input.picker.selected+1);
#endif
#ifdef TV_FAVORITES
        if(favorites_visible())menu_async_prefer(favorites_priority());
#endif
        publish_rom_counts();
        if (g_guide_requested
#ifdef AX7020_NEO_IMAGE
            && (a->current_core!=6 || aes.running)
#endif
        ) {
            g_guide_requested = 0;
            if (a->frontend.state == CONSOLE_GAME) {
                puts("RESIDENT_GUIDE_RETURN");
#ifdef AX7020_NEO_IMAGE
                if(a->current_core==6)printf("AES_GUIDE_FRAME f=%u\n",aes.last_frame);
                else
#endif
                printf("RESIDENT_GUIDE_FRAMES frames=%llu pipeline=%llu\n",
                       (unsigned long long)a->frames,
                       (unsigned long long)a->video.live.pipeline.frames);
                if(a->current_core<4){
                    log_frame_stats(FRAME0, "guide_frame0");
                    log_frame_stats(FRAME1, "guide_frame1");
                }
                rc = console_frontend_return(&a->frontend);
                printf("RESIDENT_GUIDE_RETURN_RESULT rc=%d\n", rc);
                if (rc) {
                    g_app.failed = 1;
                    return 2;
                }
                in_game = 0;
                notify_supervisor(state_fd, 'M');
                if (console_runtime_step(&a->runtime, levels, now_ms()) < 0) {
                    puts("RESIDENT_GUIDE_RENDER_FAIL");
                    return 2;
                }
#ifdef AX7020_NEO_IMAGE
                if(aes.ram_test && a->frontend.active==6){
                    static unsigned passes;
                    printf("AES_SELECTION index=%u name=%s\n",menu_selected(),menu_index_name(menu_selected()));
                    printf("AES_MENU_READY cycle=%u core=%u state=%u\n",++passes,
                           a->current_core,a->frontend.state);
                    if(aes.ram_test==1 && passes==1 && console_frontend_load(&a->frontend))return 2;
                }
#endif
            } else {
                notify_supervisor(state_fd, 'M');
            }
        }
        rx_context(a->frontend.state==CONSOLE_CORE_MENU?1:
                   a->frontend.state==CONSOLE_GAME_LIST?2:0);
        if (read_levels(a, &levels)) {
            puts("RESIDENT_INPUT_FAIL");
            return 2;
        }
        now = now_ms();
#ifdef AX7020_NEO_IMAGE
        if(a->current_core==6)levels=0; /* evdev snapshot remains available to aes_tick */
#endif
#ifdef AX7020_GAME_IMPORT
        int importing=game_import_poll(a->frontend.state==CONSOLE_CORE_MENU &&
#ifdef TV_FAVORITES
                                      !favorites_visible() &&
#endif
                                      g_index_async ?
                                      (g_index_reported==(((1u<<package_count())-1u)<<1)?1:2):0,levels,a->pixels);
        if(importing==1 || importing==GAME_IMPORT_REDRAW){
            menu_memory_flush();
            if(importing==GAME_IMPORT_REDRAW && present(&a->screen,a->pixels,1920,1080,1920))return 2;
            (void)wait_tick(a);
            continue;
        }
        if(importing){
            if(importing<0)menu_set_status(importing==-2?"UPDATE FAILED":"NETWORK UNAVAILABLE");
            if(importing>2){
                unsigned mask=game_import_changes();
                if(menu_async_join())return 2;
#ifdef AX7020_CORE_PACKAGES
                if(mask&GAME_IMPORT_CATALOG){
                    unsigned selected=a->runtime.input.picker.selected;
                    const struct core_package *p=package_get(selected+1);
                    char selected_id[25]={0};
                    if(p)strcpy(selected_id,p->id);
                    /* A new image must never inherit the old active slot's
                     * no-op fast path. Leave it using the old routing table. */
                    const struct core_package *old=package_get(package_active());
                    if(old && old->external && package_switch(&a->frontend,3))return 2;
                    menu_covers_reset();
                    package_discover("/mnt/sd",a->sw.target);
                    if(selected_id[0]){
                        selected=0;
                        for(unsigned i=1;i<=package_count();i++){
                            p=package_get(i);
                            if(p && !strcmp(p->id,selected_id)){selected=i-1;break;}
                        }
                    }
                    a->runtime.input.picker.selected=selected<package_count()?selected:0;
                    mask=GAME_IMPORT_CATALOG-1;
                    printf("CORE_REFRESH total=%u selected=%u\n",package_count(),selected+1);
                }
#endif
#ifdef TV11_SHELF
                shelf_invalidate();
#endif
                menu_invalidate_cores(mask);
                for(unsigned i=0;i<package_count();i++)if(mask&(1u<<i))core_picker_set_rom_count(i,0,0);
#ifdef TV18_INDEX
                menu_async_prefer(a->runtime.input.picker.selected+1);
#endif
                if(menu_async_start(menu_prewarm_sd_for_core,menu_cached_rom_count))return 2;
                g_index_reported=0;
            }
            core_picker_sync(&a->runtime.input.picker,levels&1u?MENU_CONFIRM:0);
            a->runtime.drawn=0;
        }
#endif
        if(k06.attached && a->frontend.state==CONSOLE_GAME){
            unsigned key=!!(levels&1024u); /* USB right shoulder */
            if(key!=((k06.bus.control>>16)&1u)){
                if(!switch_lease(a))return 2;
                k06.bus.control=(k06.bus.control&~0x10000u)|(key<<16);
                k06.bus.gpio[0]=k06.bus.control;
                __sync_synchronize();
            }
        }
        int before_state=a->frontend.state;
#ifdef AX7020_NEO_IMAGE
        unsigned previous_item=menu_selected();
#endif
        rc = console_runtime_step(&a->runtime, levels, now);
#ifdef AX7020_NEO_IMAGE
        if(a->frontend.state==CONSOLE_GAME_LIST &&
           a->frontend.active==6 && previous_item!=menu_selected())
            printf("AES_SELECTION index=%u name=%s\n",menu_selected(),menu_index_name(menu_selected()));
        if(before_state==CONSOLE_CORE_MENU && a->frontend.state==CONSOLE_GAME_LIST &&
           a->frontend.active==6)menu_set_status("AES - GUIDE RETURNS TO MENU");
#endif
        if(a->current_core==5 && before_state!=(int)a->frontend.state)
            printf("SMS_MENU state=%s levels=%08x switches=%u\n",
                a->frontend.state==CONSOLE_GAME?"game":
                a->frontend.state==CONSOLE_GAME_LIST?"list":
                a->frontend.state==CONSOLE_CORE_MENU?"cores":"fault",levels,a->switch_count);
        if (rc < 0) {
            printf("RESIDENT_MENU_FAIL rc=%d\n", rc);
            return 2;
        }
        if (a->frontend.state == CONSOLE_GAME) {
            if (!in_game) {
                printf("RESIDENT_GAME_STARTED core=%u\n",
                       a->frontend.active);
                notify_supervisor(state_fd, 'G');
                in_game = 1;
            }
            /* console_runtime_step() may have performed the blocking game
             * load above. Re-read time after that transition so the first
             * video tick cannot use a timestamp older than last_frame. */
            rc = resident_game_tick(a, resident_clock, resident_core_tick,
                                    a->frontend.active);
            if (rc < 0) {
                if(a->current_core==5&&sms.live&&sms_valid(a)&&(sms_rd(a,SC+20)&7)==1){
                    puts("SMS_CLOCK_FAULT_RETURN");
                    g_guide_requested=1;
                    continue;
                }
                if((a->current_core==2 || a->current_core==7) && switch_lease(a) && resident_gb_stalled()){
                    puts("GB_CAPTURE_TIMEOUT_RETURN");
                    g_guide_requested=1;
                    continue;
                }
                if(a->current_core==4 && snes_safe(a) &&
                   snes_linux_release_aborted(&a->sio)){
                    puts("SNES_RELEASE_ABORT_RETURN");
                    g_guide_requested=1;
                    continue;
                }
                printf("RESIDENT_VIDEO_FAIL rc=%d phase=%u frames=%llu\n",
                       rc, a->video.live.pipeline.phase,
                       (unsigned long long)a->video.live.pipeline.frames);
                return 2;
            }
            if (a->current_core < 4 && rc == 1 && (a->frames % 60u) == 0u) {
                printf("RESIDENT_GAME_PROGRESS frames=%llu phase=%u\n",
                       (unsigned long long)a->frames,
                       a->video.live.pipeline.phase);
                log_frame_stats(FRAME0, "game_frame0");
                log_frame_stats(FRAME1, "game_frame1");
            }
        } else if (in_game) {
            in_game = 0;
            notify_supervisor(state_fd, 'M');
        }
#ifdef AX7020_CPS_TV11
        if(in_game && a->current_core==5 && (sms.backend.cps||sms.backend.psx)){usleep(80);continue;}
#endif
        if(in_game && a->current_core==4)snes_pace(a);else (void)wait_tick(a);
    }
#ifdef AX7020_MENU_MEMORY
    menu_memory_flush();
#endif
    puts("RESIDENT_MENU_EXIT");
    input13_close(&a->input);
    return 0;
}

static int stop_dma(volatile uint8_t *regs, uint32_t control_offset,
                    uint32_t status_offset)
{
    uint32_t control = *(volatile uint32_t *)(regs + control_offset);
    unsigned i;
    *(volatile uint32_t *)(regs + control_offset) = control & ~1u;
    for (i = 0; i < 2000u; ++i) {
        if (*(volatile uint32_t *)(regs + status_offset) & 1u)
            return 0;
        usleep(1000);
    }
    return -1;
}

static int reset_dma(volatile uint8_t *regs, uint32_t control_offset)
{
    unsigned i;
    uint32_t control;
    *(volatile uint32_t *)(regs + control_offset) = 4u;
    for (i = 0; i < 200u; ++i) {
        control = *(volatile uint32_t *)(regs + control_offset);
        if (!(control & 4u))
            return 0;
        usleep(1000);
    }
    return -1;
}

static int supervisor_reset_pl(void)
{
    int fd, rc = -1;
    volatile uint8_t *slcr, *dma, *cap_dma, *cap_map;
    uint32_t old;
    fd = open("/dev/mem", O_RDWR | O_SYNC | O_CLOEXEC);
    if (fd < 0)
        return -1;
    slcr = map_region(fd, 0xf8000000u, 0x1000u);
    dma = map_region(fd, 0x43000000u, 0x1000u);
    cap_dma = map_region(fd, 0x43010000u, 0x1000u);
    cap_map = map_region(fd, 0x43c30000u, 0x1000u);
    if (slcr == MAP_FAILED || dma == MAP_FAILED || cap_dma == MAP_FAILED ||
        cap_map == MAP_FAILED)
        goto out;
    (void)stop_dma(dma, 0x00u, 0x04u);
    (void)stop_dma(cap_dma, 0x30u, 0x34u);
    (void)reset_dma(dma, 0x00u);
    (void)reset_dma(cap_dma, 0x30u);
    {
        unsigned attempt;
        for (attempt = 0; attempt < 8u; ++attempt) {
            uint32_t clock_status;
            old = *(volatile uint32_t *)(slcr + 0x240u);
            if (old & 15u)
                goto out;
            *(volatile uint32_t *)(slcr + 0x08u) = 0xdf0du;
            *(volatile uint32_t *)(slcr + 0x240u) = old | 15u;
            usleep(100000);
            *(volatile uint32_t *)(slcr + 0x240u) = old;
            *(volatile uint32_t *)(slcr + 0x04u) = 0x767bu;
            usleep(300000);
            clock_status = *(volatile uint32_t *)(cap_map + 0x0cu);
            if ((clock_status & 3u) == 3u) {
                rc = 0;
                break;
            }
        }
    }
    /* A PL reset can leave the VDMA error latches asserted again. Clear both
     * engines after the final reset pulse so the next child starts from a
     * halted, error-free bus state. */
    (void)reset_dma(dma, 0x00u);
    (void)reset_dma(cap_dma, 0x30u);
out:
    if (slcr != MAP_FAILED)
        (void)munmap((void *)slcr, 0x1000u);
    if (dma != MAP_FAILED)
        (void)munmap((void *)dma, 0x1000u);
    if (cap_dma != MAP_FAILED)
        (void)munmap((void *)cap_dma, 0x1000u);
    if (cap_map != MAP_FAILED)
        (void)munmap((void *)cap_map, 0x1000u);
    close(fd);
    return rc;
}

static int reap_child(pid_t pid, int *status)
{
    pid_t rc;
    do {
        rc = waitpid(pid, status, WNOHANG);
    } while (rc < 0 && errno == EINTR);
    return rc == pid;
}

static int supervisor_wait(pid_t pid, unsigned timeout_ms)
{
    uint64_t start = now_ms();
    int status;
    for (;;) {
        if (reap_child(pid, &status))
            return 1;
        if (now_ms() >= start + timeout_ms)
            return 0;
        usleep(5000);
    }
}

static int run_supervisor(const struct resident_options *opts)
{
    struct resident_guard guard;
    struct usb_pad_evdev pad;
    int status = 0;
    const char *lease_root="/run";
#ifdef AX7020_NEO_IMAGE
    if(aes.ram_test){
        struct stat st;
        // Maintenance shell only. Refuse a production runtime or lease.
        if(!lstat("/run/fc-pl-owner.lock",&st) || errno!=ENOENT ||
           stat("/run",&st) || (st.st_uid==geteuid() && !(st.st_mode&0022)))
            return 1;
        lease_root=AES_RAM_ROOT;
    }
#endif
    if (platform_process_lease_acquire(&g_owner, lease_root, 1)) {
        puts("RESIDENT_SUPERVISOR_LEASE_FAIL");
        return 1;
    }
    g_reset_gate = mmap(NULL, sizeof(*g_reset_gate), PROT_READ | PROT_WRITE,
                        MAP_SHARED | MAP_ANONYMOUS, -1, 0);
    if (g_reset_gate == MAP_FAILED) { g_reset_gate = NULL; return 1; }
    if(rx_share_init())return 1;
    g_supervisor_stop = 0;
    signal(SIGINT, on_supervisor_stop);
    signal(SIGTERM, on_supervisor_stop);
    signal(SIGPIPE, SIG_IGN);
    puts("RESIDENT_SUPERVISOR_START");
    fflush(stdout);
    while (!g_supervisor_stop) {
        int pipefd[2];
        pid_t pid;
        int in_game = 0, guide_down = 0, reset_allowed = 1, test_complete = 0;
        resident_reset_gate_init(g_reset_gate);
        if (pipe2(pipefd, O_CLOEXEC | O_NONBLOCK)) {
            perror("resident supervisor pipe");
            return 1;
        }
        pid = fork();
        if (pid < 0) {
            perror("resident supervisor fork");
            close(pipefd[0]);
            close(pipefd[1]);
            return 1;
        }
        if (pid == 0) {
            int rc;
            close(pipefd[0]);
            (void)prctl(PR_SET_PDEATHSIG, SIGTERM);
            if (platform_process_lease_adopt(&g_owner,1)) _exit(2);
            rc = run_child(pipefd[1], opts);
            _exit(rc);
        }
        g_child_pid = pid;
        close(pipefd[1]);
        usb_pad_evdev_init(&pad);
        /* NES return may wait for capture retirement; GB's bounded return
         * permits up to ten seconds. Do not kill a healthy return midway. */
        resident_guard_init(&guard, 15000u);
        printf("RESIDENT_SUPERVISOR_CHILD pid=%ld\n", (long)pid);
        fflush(stdout);
        for (;;) {
            char states[32];
            ssize_t n;
            unsigned i;
            uint32_t buttons = 0;
            uint64_t now;
            while ((n = read(pipefd[0], states, sizeof(states))) > 0) {
                for (i = 0; i < (unsigned)n; ++i) {
                    char state = states[i];
                    if (state == 'G')
                        in_game = 1;
                    else if (state == 'M' || state == 'A')
                        in_game = 0;
                    else if (state == 'X')
                        reset_allowed = 0;
                    else if (state == 'T')
                        test_complete = 1;
                    if (resident_guard_child_state(&guard, state,
                                                   now_ms())) {
                        puts("RESIDENT_GUIDE_RETURNED");
                        fflush(stdout);
                    }
                }
            }
            now = now_ms();
            if (usb_pad_evdev_poll_extended(&pad, now, &buttons) < 0) {
                usb_pad_evdev_close(&pad);
                usb_pad_evdev_init(&pad);
                buttons = 0;
            }
            {
                buttons |= rx_publish(now) & 256u;
                int down = !!(buttons & (1u << 8));
                if (down && !guide_down && in_game &&
                    resident_guard_guide(&guard, in_game, now)) {
                    puts("RESIDENT_GUIDE_REQUEST");
                    fflush(stdout);
                    (void)kill(pid, SIGUSR1);
                }
                guide_down = down;
            }
            if (resident_guard_tick(&guard, now) == 2) {
                puts("RESIDENT_GUIDE_TIMEOUT");
                fflush(stdout);
                (void)kill(pid, SIGTERM);
                if (!supervisor_wait(pid, 500u))
                    (void)kill(pid, SIGKILL);
                (void)supervisor_wait(pid, 1000u);
                break;
            }
            if (reap_child(pid, &status)) {
                /* The final success byte can arrive after the first read but
                 * before waitpid observes exit; drain the pipe once more. */
                while ((n=read(pipefd[0],states,sizeof(states)))>0)
                    for(i=0;i<(unsigned)n;++i) {
                        if(states[i]=='T')test_complete=1;
                        else if(states[i]=='X')reset_allowed=0;
                    }
                break;
            }
            if (g_supervisor_stop) {
                (void)kill(pid, SIGTERM);
                if (!supervisor_wait(pid, 1000u))
                    (void)kill(pid, SIGKILL);
                (void)supervisor_wait(pid, 1000u);
                status = 0;
                break;
            }
            usleep(2000);
        }
        rx_release();
        usb_pad_evdev_close(&pad);
        close(pipefd[0]);
        g_child_pid = 0;
        if (g_supervisor_stop)
            break;
        if(test_complete && WIFEXITED(status) && WEXITSTATUS(status)==0){
            puts("RESIDENT_TEST_SUPERVISOR_PASS");return 0;
        }
        printf("RESIDENT_CHILD_EXIT status=%d reconnect=%s\n",
               status, in_game ? "game" : "menu");
        fflush(stdout);
        if (!reset_allowed || !resident_reset_gate_allowed(g_reset_gate)) {
            puts("RESIDENT_SWITCH_QUARANTINED no_automatic_reset lease_held");
            fflush(stdout);
            while (!g_supervisor_stop) pause();
            return 2;
        }
        if (supervisor_reset_pl()) {
            puts("RESIDENT_SUPERVISOR_RESET_FAIL");
            fflush(stdout);
            return 2;
        } else
            puts("RESIDENT_SUPERVISOR_RESET_OK");
        fflush(stdout);
        usleep(300000);
    }
    puts("RESIDENT_SUPERVISOR_EXIT");
    return 0;
}

static int parse_options(int argc, char **argv, struct resident_options *opts)
{
    int i;
    memset(opts, 0, sizeof(*opts));
    opts->diag_frames = 120u;
    for (i = 1; i < argc; ++i) {
        if (!strcmp(argv[i], "--diag-game") && i + 1 < argc) {
            opts->diag_game = argv[++i];
        } else if (!strcmp(argv[i], "--auto-game") && i + 1 < argc) {
            opts->auto_game = argv[++i];
        } else if (!strcmp(argv[i], "--frames") && i + 1 < argc) {
            char *end = NULL;
            unsigned long n = strtoul(argv[++i], &end, 10);
            if (!end || *end || n < 1u || n > 100000u)
                return -1;
            opts->diag_frames = (unsigned)n;
        } else if (!strcmp(argv[i], "--test-nes") && i + 1 < argc) {
            opts->test_nes=argv[++i];
        } else if (!strcmp(argv[i], "--test-gb") && i + 1 < argc) {
            opts->test_gb=argv[++i];
#ifdef AX7020_GBC_IMAGE
        } else if (!strcmp(argv[i], "--test-gbc") && i + 1 < argc) {
            opts->test_gbc=argv[++i];
#endif
        } else if (!strcmp(argv[i], "--test-gba") && i + 1 < argc) {
            opts->test_gba=argv[++i];
        } else if (!strcmp(argv[i], "--second") && i+2<argc) {
            const char *id=argv[++i];
            if(!id[0] || id[1] || id[0]<'1' || id[0]=='6' || id[0]>'0'+(int)AX7020_CORE_COUNT)return -1;
            opts->second[id[0]-'1']=argv[++i];
        } else if (!strcmp(argv[i], "--test-sms") && i + 1 < argc) {
            opts->test_sms=argv[++i];
        } else if (!strcmp(argv[i], "--test-snes") && i + 1 < argc) {
            opts->test_snes=argv[++i];
        } else {
            return -1;
        }
    }
    const char *first[]={opts->test_nes,opts->test_gb,opts->test_gba,opts->test_snes,opts->test_sms,NULL,opts->test_gbc};
    int testing=0;
    for(unsigned i=0;i<AX7020_CORE_COUNT;i++){
        if(opts->second[i] && (!first[i] || !strcmp(first[i],opts->second[i])))return -1;
        testing|=first[i]!=NULL;
    }
    if(testing && (opts->diag_game||opts->auto_game))return -1;
    return (opts->diag_game || opts->auto_game || testing || argc==1) ? 0 : -1;
}

int main(int argc, char **argv)
{
    struct resident_options opts;
    setvbuf(stdout, NULL, _IOLBF, 0);
#ifdef AX7020_NEO_IMAGE
#ifdef NEO_DIAG_STAMP
    if(argc==2 && !strcmp(argv[1],"--neo-diag-held-ddr")){
        opts=(struct resident_options){.neo_ram_sms=2};
        return run_supervisor(&opts);
    }
#endif
    if(argc==2 && (!strcmp(argv[1],"--neo-ram-menu") || !strcmp(argv[1],"--neo-ram-pad"))){
        if(setenv("AX7020_GAME_ROOT",AES_RAM_ROOT,1))return 1;
        aes.ram_test=!strcmp(argv[1],"--neo-ram-pad")?2:1;
        opts=(struct resident_options){0};
        return run_supervisor(&opts);
    }
    if(argc==2 && !strcmp(argv[1],"--neo-ram-sms")){
        opts=(struct resident_options){.neo_ram_sms=1};
        return run_supervisor(&opts);
    }
    if(argc==4 && !strncmp(argv[1],"--check-kof",11)){
        char cart[32];
        if(snprintf(cart,sizeof cart,"%s-aes.neo",argv[1]+8)>=(int)sizeof cart ||
           !(aes.kof=kof_find(cart)))return 1;
        return aes_check(argv[2],argv[3]);
    }
    if(argc==4 && !strcmp(argv[1],"--check-neogeo"))
        return aes_check(argv[2],argv[3]);
#endif
    if (argc == 2 && !strcmp(argv[1], "--stage"))
        return stage_probe(&g_app);
    if (parse_options(argc, argv, &opts)) {
        puts("RESIDENT_USAGE: resident_menu [--diag-game NAME --frames N]");
        return 1;
    }
    if (opts.diag_game)
        return run_child(-1, &opts);
    return run_supervisor(&opts);
}
