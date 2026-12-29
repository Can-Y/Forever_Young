#pragma once
#include "core_packages.h"
#include <stdint.h>
#include <stdio.h>
#define K02_CUE "Dino Crisis (USA) (Demo).cue"
#define K02_STAMP 0xe6357d1eu
#define K02_AUDIO_ID 13u
int k02_add(const char *root,struct core_package *pkg);
int k02_psx(void);
int k02_reserve_start(void);
int k02_disc(const char *name);
int k02_stage(uint8_t *base,int (*issue)(unsigned,unsigned,unsigned,unsigned *));
int k02_service(int (*issue)(unsigned,unsigned,unsigned,unsigned *));
unsigned k02_reads(void);
void k02_close(void);
void a9_begin_psx(int memfd,uint32_t stamp);


int k02_known(const char *name);

void k23_tick(const uint8_t *,uint64_t);
int k23_finish(const uint8_t *);
