#ifndef AX7020_CPS_SESSION_H
#define AX7020_CPS_SESSION_H
#include "../../ax7z020_sms/ps/sms_mailbox_client.h"
#include "../../ax7z020_sms/ps/sms_vdma_capture.h"

enum { CPS1_ID=0x43505331, CPS15_ID=0x43503135, CPS2_ID=0x43505332,
       CPS_BASE=0x08000000, CPS_CAPACITY=0x02000000,
       CPS2_BASE=0x30000000, CPS2_CAPACITY=0x04000000,
       CPS_FRAME_BYTES=640*480*3 };

static inline uint32_t cps_rom_base(uint32_t id)
{
    return id==CPS2_ID ? CPS2_BASE : CPS_BASE;
}

static inline uint32_t cps_rom_capacity(uint32_t id)
{
    return id==CPS2_ID ? CPS2_CAPACITY : CPS_CAPACITY;
}

int cps_high_ddr_ok(const char *iomem_path);

typedef struct {
    sms_mailbox_client *client;
    void *ctx;
    /* The platform must own the DDR reservation and prove global drain.
       A core-local halt by itself does not authorize a DDR overwrite. */
    int (*exclusive_and_drained)(void *ctx);
    int (*flush)(void *ctx, void *dst, uint32_t size);
    void *window;
    uint32_t capacity;
} cps_session;

int cps_stage_at(cps_session *s, uint32_t id, const uint8_t *image, uint32_t bytes, uint32_t dips, uint32_t base, uint32_t cap);
int cps_stage(cps_session *s, uint32_t id, const uint8_t *image, uint32_t bytes, uint32_t dips);
int cps15_seed(cps_session *s, const uint8_t eeprom[128]);
int cps15_monitor_read(cps_session *s, uint32_t *counts, uint32_t *crc);
int cps_start(cps_session *s);
int cps_input(cps_session *s, unsigned player, uint32_t snapshot);
int cps_status(cps_session *s, uint32_t *status);
int cps_stop(cps_session *s, int (*service_capture)(void *), void *ctx);
int cps_prepare_frame(const sms_vdma_io *io, unsigned slot);
#endif
