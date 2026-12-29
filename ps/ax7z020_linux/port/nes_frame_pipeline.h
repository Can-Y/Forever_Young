#ifndef NES_FRAME_PIPELINE_H
#define NES_FRAME_PIPELINE_H
#include <stdint.h>
/* A has a completed initial capture; B is free. The adapter must implement
 * acknowledged display fences and must never reuse a buffer before retire. */
struct nes_frame_ops {void *ctx;
 int (*start_display)(void *,uint32_t); /* 0 complete, 1 pending, <0 fault */
 int (*arm_capture)(void *,uint32_t);   /* 0 complete, <0 fault */
 int (*poll_capture)(void *);           /* 0 pending, 1 complete, <0 fault */
 int (*release_capture)(void *);        /* 0 complete, <0 fault */
 int (*swap)(void *,uint32_t,uint32_t);/* 0 complete, 1 pending, <0 fault */
 int (*stop_display)(void *,uint32_t,uint32_t); /* 0 complete, 1 pending, <0 fault */
};
struct nes_frame_pipeline {struct nes_frame_ops ops;uint32_t front,back;unsigned phase,stopping;uint64_t frames;};
int nes_frame_pipeline_init(struct nes_frame_pipeline *,const struct nes_frame_ops *,uint32_t,uint32_t);
/* 0 pending, 1 frame published or stopped, -1 quarantined. */
int nes_frame_pipeline_step(struct nes_frame_pipeline *);
void nes_frame_pipeline_stop(struct nes_frame_pipeline *);
/* Switch stop target before stopping begins. The supplied callback must drain
 * display without restarting menu DMA. Capture finishes before it is called. */
int nes_frame_pipeline_quiesce(struct nes_frame_pipeline *,int (*)(void *,uint32_t,uint32_t));
int nes_frame_pipeline_stopped(const struct nes_frame_pipeline *);
#endif
