#pragma once
#include <stdint.h>
struct cps_profile {
    unsigned kind,bytes,dips;
    uint8_t digest[32],initial[128];
};
const struct cps_profile *cps_profile_find(unsigned kind, unsigned bytes,const uint8_t digest[32]);
int cps_portrait(const struct cps_profile *p);
int cps_profile_file(unsigned kind,int dir,const char *name);
