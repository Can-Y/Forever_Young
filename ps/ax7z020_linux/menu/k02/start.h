#pragma once
/* R5c returns 0x401 after a mounted-disc HALT and 1 after fresh PL
 * admission. CONFIG can succeed on retired hardware, so never mask off
 * the CD bit in the initial check. Always wait for START's response
 * before giving the capture engine its first descriptor. */
static inline int k02_cold(unsigned status,unsigned drain){
    return status==1 && drain==0xc000;
}
static inline int k02_start_then_arm(unsigned configured,
    int (*issue)(unsigned,unsigned,unsigned,unsigned *),int (*arm)(void *),void *ctx){
    if(configured!=0x40b || issue(5,0,0,NULL))return -1;
    return arm(ctx);
}

