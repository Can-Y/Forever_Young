#pragma once
#include <stdint.h>
#include <stddef.h>
void a9_begin(unsigned core,int memfd,int md8,int external);
void a9_begin_lynx(int memfd,uint32_t expected_stamp);
void a9_begin_sgx(int memfd,uint32_t expected_stamp);
void a9_begin_ws(int memfd,uint32_t expected_stamp);
void a9_begin_ngp(unsigned id,int memfd,uint32_t expected_stamp);
void a9_begin_pce(int memfd,uint32_t expected_stamp);
void a9_begin_a2600(int memfd,uint32_t expected_stamp);
void a9_begin_atari(int memfd,uint32_t expected_stamp);
void a9_begin_cps(unsigned kind,int memfd,uint32_t expected_stamp);
void a9_finish(void);
void a9_neo(const uint32_t *samples,size_t n);
int a9_md(int (*cmd)(unsigned,unsigned,unsigned,unsigned *));
int a9_boot_gba_needed(int memfd);
