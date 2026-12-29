#include "fpga_version.h"
#include <stdio.h>

int fpga_timestamp_format(uint32_t v, char *out, size_t capacity)
{
    static const unsigned char month_days[12]={31,28,31,30,31,30,31,31,30,31,30,31};
    unsigned day=(v>>27)&31u, month=(v>>23)&15u, year=(v>>17)&63u;
    unsigned hour=(v>>12)&31u, minute=(v>>6)&63u, second=v&63u;
    if (!out || capacity < 20u || day < 1u || day > 31u || month < 1u ||
        month > 12u || hour > 23u || minute > 59u || second > 59u) return -1;
    if (day > (unsigned)month_days[month-1u] + (unsigned)(month==2u && (year%4u)==0u)) return -1;
    return snprintf(out,capacity,"%04u-%02u-%02u %02u:%02u:%02u",
                    2000u+year,month,day,hour,minute,second)==19 ? 0 : -1;
}
