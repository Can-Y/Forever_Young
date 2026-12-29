#include "video_capture_once.h"
int video_capture_once_start(const video_capture_io *io,unsigned address) {
    unsigned timeout;
    if(!io || !io->read || !io->write || !address || (address&63u) || !(io->read(io->ctx,0x34)&1u)) return -1;
    /* Reset reloads the one-frame counter after the previous finite transfer. */
    io->write(io->ctx,0x30,4u);
    for(timeout=0;timeout<1000000u;timeout++) if(!(io->read(io->ctx,0x30)&4u)) break;
    if(timeout==1000000u) return -1;
    io->write(io->ctx,0x34,0x7ff0u);
    io->write(io->ctx,0x28,0u);
    io->write(io->ctx,0x30,0x00011011u);
    io->write(io->ctx,0xac,address);
    io->write(io->ctx,0xa8,768u);
    io->write(io->ctx,0xa4,768u);
    io->write(io->ctx,0xa0,240u);
    return 0;
}
int video_capture_once_poll(const video_capture_io *io) {
    unsigned status;
    if(!io || !io->read) return -1;
    status=io->read(io->ctx,0x34);
    if(status&0x00000ff0u) return -1;
    return (status&0x1001u)==0x1001u ? 1 : 0;
}
