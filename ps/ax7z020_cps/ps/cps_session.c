#include "cps_session.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int cps_high_ddr_ok(const char *iomem_path)
{
    if (!iomem_path) return -1;
    FILE *fp = fopen(iomem_path, "r");
    if (!fp) return -1;
    char line[256];
    int seen_ram = 0, bad = 0;
    const unsigned long long win_lo = CPS2_BASE;
    const unsigned long long win_hi = (unsigned long long)CPS2_BASE + CPS2_CAPACITY - 1ULL;
    while (fgets(line, sizeof line, fp)) {
        size_t len = strlen(line);
        if (len && line[len-1] != '\n' && !feof(fp)) { bad = 1; break; }
        if (!strstr(line, " : System RAM")) continue;
        char *end = NULL;
        unsigned long long lo = strtoull(line, &end, 16);
        if (end == line || *end != '-') { bad = 1; break; }
        char *start2 = end + 1;
        unsigned long long hi = strtoull(start2, &end, 16);
        if (end == start2 || hi < lo || strncmp(end, " : System RAM", 13) != 0) { bad = 1; break; }
        if (end[13] != '\n' && end[13] != '\r' && end[13] != '\0') { bad = 1; break; }
        if (lo <= win_hi && hi >= win_lo) { bad = 1; break; }
        seen_ram = 1;
    }
    if (ferror(fp)) bad = 1;
    fclose(fp);
    return (!bad && seen_ram) ? 0 : -1;
}

static int command(cps_session *s, uint8_t op, uint32_t addr, uint32_t data)
{
    uint32_t result;
    return s ? sms_mailbox_command(s->client,op,addr,data,15,&result) : -1;
}

int cps_status(cps_session *s, uint32_t *status)
{
    return s ? sms_mailbox_command(s->client,1,0,0,15,status) : -1;
}

static uint32_t region(const uint8_t *p)
{
    return ((uint32_t)p[0] | ((uint32_t)p[1]<<8))<<10;
}

int cps_stage_at(cps_session *s, uint32_t id, const uint8_t *image, uint32_t bytes, uint32_t dips, uint32_t base, uint32_t cap)
{
    if (!s || !s->client || s->client->quarantined || !s->client->io.read32 ||
        !image || !s->window || !s->exclusive_and_drained || !s->flush ||
        (id!=CPS1_ID && id!=CPS15_ID && id!=CPS2_ID)) return -1;
    if (!((base==CPS_BASE && cap==CPS_CAPACITY) ||
          (id==CPS2_ID && base==CPS2_BASE && cap==CPS2_CAPACITY))) return -1;
    if (bytes<72 || bytes>s->capacity || bytes>cap || (bytes&7)) return -1;
    uint32_t audio=region(image), pcm=region(image+2), gfx=region(image+4);
    uint32_t end=region(image+6);
    if (id==CPS1_ID) {
        if (end!=(65535u<<10)) return -1;
        end=bytes-64;
    } else if (end+8256!=bytes) return -1;
    if (!audio || audio>4194304 || pcm<=audio || pcm-audio>524288 ||
        gfx<=pcm || gfx-pcm>(id==CPS1_ID?262144u:8388608u) ||
        end<=gfx || end-gfx>(id==CPS2_ID?33554432u:8388608u)) return -1;

    sms_mailbox_client *c=s->client;
    uint32_t actual, abi, st;
    if (c->io.read32(c->io.ctx,c->base,&actual)<0 || actual!=id ||
        c->io.read32(c->io.ctx,c->base+4,&abi)<0 || abi!=0x43500001 ||
        cps_status(s,&st) || (st&0x7f)!=1 || s->exclusive_and_drained(s->ctx)!=1)
        return -1;
    memmove(s->window,image,bytes);
    if (s->flush(s->ctx,s->window,bytes) || s->exclusive_and_drained(s->ctx)!=1 ||
        command(s,3,base,bytes) || command(s,9,0,dips) || command(s,4,0,0))
        return -1;
    return 0;
}

int cps_stage(cps_session *s, uint32_t id, const uint8_t *image, uint32_t bytes, uint32_t dips)
{
    return cps_stage_at(s,id,image,bytes,dips,cps_rom_base(id),cps_rom_capacity(id));
}

int cps15_seed(cps_session *s, const uint8_t eeprom[128])
{
    uint32_t id,st;
    if (!s || !s->client || !s->client->io.read32 || !eeprom ||
        !s->exclusive_and_drained || s->exclusive_and_drained(s->ctx)!=1 ||
        s->client->io.read32(s->client->io.ctx,s->client->base,&id)<0 ||
        (id!=CPS15_ID && id!=CPS2_ID) || cps_status(s,&st) || st!=11) return -1;
    for (unsigned i=0;i<128;i++)
        if (command(s,32,i,eeprom[i])) return -1;
    return s->exclusive_and_drained(s->ctx)==1 ? 0 : -1;
}

int cps15_monitor_read(cps_session *s, uint32_t *counts, uint32_t *crc)
{
    if (!s || !s->client || !counts || !crc) return -1;
    if (sms_mailbox_command(s->client,33,0,0,0,counts)) return -1;
    return sms_mailbox_command(s->client,34,0,0,0,crc);
}

int cps_start(cps_session *s)
{
    uint32_t st;
    if (!s || !s->exclusive_and_drained || s->exclusive_and_drained(s->ctx)!=1 ||
        cps_status(s,&st) || (st&0x7f)!=11) return -1;
    return command(s,5,0,0);
}

int cps_input(cps_session *s, unsigned player, uint32_t snapshot)
{
    return player<4 ? command(s,(uint8_t)(16+player),0,snapshot&0x1eff) : -1;
}

int cps_stop(cps_session *s, int (*service_capture)(void *), void *ctx)
{
    uint32_t result;
    return s ? sms_mailbox_command_serviced(s->client,2,0,0,15,&result,service_capture,ctx) : -1;
}

/* Three 1 MiB slots in the platform's reserved video window. Call only while
   owning capture. The SMS frame_done and retire checks still apply. */
int cps_prepare_frame(const sms_vdma_io *io, unsigned slot)
{
    if (!io || !io->read32 || !io->write32 || slot>=3 || (io->base&3) ||
        io->base>UINT32_MAX-0xac) return -1;
    uint32_t st=io->read32(io->ctx,io->base+0x34);
    if ((st&0xff1)!=1 || (io->read32(io->ctx,io->base+0x30)&4)) return -1;
    io->write32(io->ctx,io->base+0x34,0x7000);
    io->write32(io->ctx,io->base+0x30,0x11011);
    io->write32(io->ctx,io->base+0xac,0x0e800000+slot*0x100000);
    io->write32(io->ctx,io->base+0xa8,1920);
    io->write32(io->ctx,io->base+0xa4,1920);
    io->write32(io->ctx,io->base+0xa0,480);
    return 1;
}
