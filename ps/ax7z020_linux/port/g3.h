#pragma once
#include <linux/input.h>
static inline unsigned g3_key(unsigned vid,unsigned pid,unsigned code){
    if(vid!=0x0079||pid!=0x181c)return code;
    switch(code){
        case BTN_EAST:return BTN_SOUTH;
        case BTN_SOUTH:return BTN_EAST;
        case KEY_HOMEPAGE:return BTN_MODE;
        default:return code;
    }
}
