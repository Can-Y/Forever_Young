#pragma once
#include <stddef.h>
#include <stdint.h>
typedef int (*md_command)(unsigned,unsigned,unsigned,unsigned *);
unsigned md_sram_size(const unsigned char *rom,size_t length);
int md_x24c01(const unsigned char *rom,size_t length);
int md_restore_profile(const char *directory,const unsigned char *rom,uint32_t bytes,
                       md_command command,int mapper);
int md_restore_cart(const char *directory,const unsigned char *rom,uint32_t bytes,md_command command);
int md_save_cart(md_command command);
const char *md_last_save(void);
int md_pcm_tick(uint64_t now,md_command command);
void md_pcm_open(void);
void md_pcm_close(void);
