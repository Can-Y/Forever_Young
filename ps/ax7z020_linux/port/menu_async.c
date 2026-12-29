#include "../../common/core_count.h"
#include "menu_async.h"
#include "core_packages.h"
#include <pthread.h>
#include <stdatomic.h>
static pthread_t worker;
static atomic_int states[MENU_SLOT_MAX+1];
static uint64_t counts[MENU_SLOT_MAX+1];
static int started;
static int (*scan_one)(unsigned);
static uint64_t (*count_one)(unsigned);
#ifdef TV18_INDEX
#include <time.h>
#include <stdio.h>
static atomic_uint preferred;
static _Thread_local unsigned pending;
static _Thread_local uint64_t epoch;
static uint64_t idx_ms(void){
 struct timespec ts;
 clock_gettime(CLOCK_MONOTONIC,&ts);
 return (uint64_t)ts.tv_sec*1000+ts.tv_nsec/1000000;
}
void menu_async_prefer(unsigned slot){
 atomic_store_explicit(&preferred,slot,memory_order_relaxed);
}
/* Only the worker has a pending set. Clear a bit before entering a scan so
 * alternating selections cannot re-enter an active or completed slot.
 * At most MENU_SLOT_MAX frames; no concurrent mutation of any library. */
static void scan_pending(unsigned slot,int priority){
 if(!slot || slot>MENU_SLOT_MAX || !(pending&(1u<<slot)))return;
 pending&=~(1u<<slot);
 int rc=scan_one(slot);
 if(!rc)counts[slot]=count_one(slot);
 atomic_store_explicit(&states[slot],rc?-1:1,memory_order_release);
 printf("READY18 slot=%u priority=%d ms=%llu rc=%d\n",slot,priority,
        (unsigned long long)(idx_ms()-epoch),rc);
}
void menu_async_checkpoint(void){
 if(pending)scan_pending(atomic_load_explicit(&preferred,memory_order_relaxed),1);
}
#endif
static void *scan_worker(void *unused) {
 static const unsigned order[]={1,2,4,5,6,
#ifdef AX7020_GBC_IMAGE
 7,
#endif
 3};unsigned i,core;
#ifdef TV18_INDEX
 epoch=idx_ms();
 for(i=1;i<=package_count();i++)pending|=1u<<i;
 menu_async_checkpoint();
 /* Small libraries (including independent MD and PCE) precede cold CPS scans. */
 for(i=0;i<package_count();i++){
  core=i<AX7020_CORE_COUNT?order[i]:i+1;
  const struct core_package *pkg=package_get(core);
  if(pkg && pkg->cps)continue;
  menu_async_checkpoint();
  scan_pending(core,0);
 }
 for(core=1;core<=package_count();core++){
  menu_async_checkpoint();
  scan_pending(core,0);
 }
 (void)unused;
#else
 int rc;
 (void)unused;
 for(i=0;i<package_count();i++){
  core=i<AX7020_CORE_COUNT?order[i]:i+1;
  rc=scan_one(core);
  if(!rc)counts[core]=count_one(core);
  atomic_store_explicit(&states[core],rc?-1:1,memory_order_release);
 }
#endif
 return 0;
}
int menu_async_start(int (*scan)(unsigned),uint64_t (*count)(unsigned)) {
 unsigned i;
 if(started||!scan||!count)return -1;
 scan_one=scan;count_one=count;
 for(i=1;i<=package_count();i++){counts[i]=0;atomic_store(&states[i],0);}
 if(pthread_create(&worker,0,scan_worker,0))return -1;
 started=1;return 0;
}
int menu_async_state(unsigned core){
 if(!started||core<1||core>package_count())return -1;
 return atomic_load_explicit(&states[core],memory_order_acquire);
}
int menu_async_count(unsigned core,uint64_t *out){
 if(!out||menu_async_state(core)!=1)return -1;
 *out=counts[core];return 0;
}
int menu_async_join(void){
 int rc;if(!started)return -1;rc=pthread_join(worker,0);if(!rc)started=0;return rc;
}
