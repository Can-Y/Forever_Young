#ifndef RESIDENT_LEGACY_H
#define RESIDENT_LEGACY_H
#include <stdint.h>
struct input13;
int resident_nes_init(int fd, struct input13 *input, void *fb, uint32_t stride);
void resident_nes_close(void);
int resident_nes_load(const char *name);
int resident_nes_save(void);
int resident_nes_stop(void);
int resident_nes_tick(uint64_t now);
int resident_gb_init(int fd);
void resident_gb_close(void);
int resident_gb_load(unsigned core,const char *name);
int resident_gb_save(void);
int resident_gb_stop(void);
int resident_gb_stalled(void);
int resident_gb_tick(uint64_t now);
#endif
