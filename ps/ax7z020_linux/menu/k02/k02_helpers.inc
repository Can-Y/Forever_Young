#include <sys/ioctl.h>
#include <linux/input.h>
#include "triggers.h"
static int psx_op(unsigned op,unsigned addr,unsigned data,unsigned *out){
    unsigned x;
    int rc=sms_mailbox_command(&sms.mb,op,addr,data,15,&x);
    if(rc)printf("PSX_CMD_FAIL op=%u rc=%d\n",op,rc);
    if(out)*out=x;
    return rc;
}

/* A 2352-byte mailbox transfer lasts longer than NTSC blanking. Service
 * the capture state machine between groups, after the response has been
 * consumed. Keep exclusive ownership; no second mailbox client is used. */
static int cd_frame_ready;
static unsigned cd_groups,cd_rearms;
static int psx_media_op(unsigned op,unsigned addr,unsigned data,unsigned *out){
    if(psx_op(op,addr,data,out))return -1;
    if(op==41)cd_groups=0;
    if(op==42 && ++cd_groups%32==0 && !cd_frame_ready){
        int rc=sms_video_tick(&sms.video);
        if(rc<0)return -1;
        if(rc){cd_frame_ready=1;cd_rearms++;}
    }
    return 0;
}

static uint32_t k02_buttons(unsigned keys){
    return ((keys>>7)&1)|((keys>>5)&2)|((keys>>3)&4)|((keys>>1)&8)|
                 ((keys&8)<<1)|((keys&4)<<3)|((keys&3)<<6)|((keys&0x1800)>>3)|
                 ((keys&0x600)<<1);
}
