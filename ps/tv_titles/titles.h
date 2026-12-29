#pragma once
#include <stdint.h>
struct title_row { const char *id,*file,*en,*zh; };
/* Immutable after boot. No SD operations during painting or input. */
void title_table_open(const char *root);
const char *title_for(unsigned slot,const char *file,int chinese);
const uint8_t *title_glyph(unsigned code);
