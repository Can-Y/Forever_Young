/* The menu owns the framebuffer until the backend hands off to game video.
 * Never access MMIO, the input loop or the menu index from the worker. */
#include <pthread.h>
#include <stdatomic.h>
void tv_launch_frame(uint32_t *,unsigned,unsigned,unsigned,unsigned,unsigned,int,int);
static struct {
    pthread_t worker;
    atomic_uint progress,stop;
    unsigned core;
    uint64_t start;
    int active,threaded;
} launch;
static void launch_progress(unsigned step,unsigned pct)
{
    atomic_store(&launch.progress,step*256u+pct);
}
static void *launch_worker(void *unused)
{
    (void)unused;
    struct app *a=&g_app;
    unsigned prev=0;
    uint64_t changed=launch.start;
    while(!atomic_load(&launch.stop)){
        uint64_t now=now_ms();
        unsigned ms=(unsigned)(now-launch.start),v=atomic_load(&launch.progress);
        if(v!=prev){prev=v;changed=now;}
        tv_launch_frame(a->pixels,launch.core,ms/50,v>>8,v&255,ms/1000,now-changed>=10000,0);
        video_pack_rgb24(a->screen.base+548*a->screen.stride+528*3,a->screen.stride,
                         a->pixels+548*1920+528,1920,864,140);
        __sync_synchronize();
        usleep(40000);
    }
    return NULL;
}
void resident_launch_handoff(void)
{
    if(!launch.active)return;
    while(now_ms()-launch.start<260)usleep(10000);
    atomic_store(&launch.stop,1);
    if(launch.threaded)pthread_join(launch.worker,NULL);
    launch.active=0;
    printf("LAUNCH_HANDOFF core=%u ms=%llu\n",launch.core,(unsigned long long)(now_ms()-launch.start));
}
static int launch_game(void *ctx,unsigned core,const char *name)
{
    struct app *a=&g_app;
    const struct console_frontend_ops *ops=core_frontend_registry_ops(&a->registry_front);
    if(!name || core<1 || core>AX7020_CORE_COUNT || !a->pixels || !a->screen.base)return -1;
    launch.core=core;
    launch.start=now_ms();
    launch_progress(0,0);
    atomic_store(&launch.stop,0);
    tv_launch_frame(a->pixels,core,0,0,0,0,0,1);
    if(present(&a->screen,a->pixels,1920,1080,1920))return -1;
    a->runtime.drawn=0;
    launch.active=1;
    launch.threaded=pthread_create(&launch.worker,NULL,launch_worker,NULL)==0;
    printf("LAUNCH_START core=%u animation=%d name=%s\n",core,launch.threaded,name);
    int rc=ops->load(ctx,core,name);
    resident_launch_handoff();
#ifdef TV11_AUDIO9
    if(!rc){
        const struct core_package *pkg=package_get(package_active());
        if(core==5 && k02_psx())a9_begin_psx(a->memfd,pkg->stamp);
        else if(core==5 && package_is_ws(pkg))a9_begin_ws(a->memfd,pkg->stamp);
        else if(core==5 && pkg && package_ngp())a9_begin_ngp(package_ngp(),a->memfd,pkg->stamp);
        else if(core==1 && pkg && k06.attached)a9_begin_fds(a->memfd,pkg->stamp);
        else if(pkg && pkg->cps)a9_begin_cps(pkg->cps,a->memfd,pkg->stamp);
        else if(core==5 && package_lynx(pkg))a9_begin_lynx(a->memfd,pkg->stamp);
        else if(core==5 && pkg && pkg->atari)a9_begin_atari(a->memfd,pkg->stamp);
        else if(core==5 && pkg && pkg->external && pkg->linear &&
                !strcmp(pkg->id,"PCE") && !strcmp(pkg->extension,".pce"))
            a9_begin_pce(a->memfd,pkg->stamp);
        else if(core==5 && pkg && pkg->external && pkg->linear &&
                !strcmp(pkg->id,"SGX") && !strcmp(pkg->extension,".sgx"))
            a9_begin_sgx(a->memfd,pkg->stamp);
        else if(core==5 && pkg && pkg->external && pkg->linear &&
                !strcmp(pkg->id,"A2600") && !strcmp(pkg->extension,".a26"))
            a9_begin_a2600(a->memfd,pkg->stamp);
        else a9_begin(core,a->memfd,package_md_v8(),pkg && pkg->external);
    }
#endif
    if(rc==-1)menu_set_status("Game could not be loaded");
    return rc;
}
