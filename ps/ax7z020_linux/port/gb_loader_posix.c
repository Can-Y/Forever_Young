#define _POSIX_C_SOURCE 200809L
#include "gb_loader_posix.h"
#include <strings.h>
#include <errno.h>
#include <fcntl.h>
#include <stddef.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

#include "rom_source.h"
#ifdef AX7020_CORE_PACKAGES
#include "core_packages.h"
#endif
int gb_loader_posix_load(const char *directory,const char *name,uint8_t *scratch,
 uint32_t capacity,const struct gb_stage_mbc1_ops *ops,gb_stage_progress progress,void *context) {
 int fd,rc=-1;uint32_t size;
 if(!scratch||!ops||!ops->begin||!ops->copy_rom||
    !ops->word||!ops->finish||!ops->start)return -1;
 fd=rom_open(directory,name,32768,capacity<2097152?capacity:2097152,&size);
 if(fd<0)return -1;
 if(rom_read_at(fd,size,0,scratch,size))goto out;
 /* No SD file remains open while hardware staging begins. */
 if(close(fd)) {fd=-1;goto out;}
 fd=-1;
#ifdef AX7020_GBC_IMAGE
 const char *ext=strrchr(name,'.');
 const char *leaf=strrchr(directory,'/');
 int color=!strcmp(leaf ? leaf+1 : directory,"GBC");
#ifdef AX7020_CORE_PACKAGES
 const struct core_package *pkg=package_get(package_active());
 if(pkg)color=pkg->backend==7;
#endif
 if(color) {
  if(!ext || strcasecmp(ext,".gbc"))return -2;
  return gbc_stage_image(scratch,size,ops,progress,context);
 }
#endif
 rc=gb_stage_mbc1_image_progress(scratch,size,ops,progress,context);
out:
 {int saved=errno;if(fd>=0)(void)close(fd);errno=saved;}
 return rc;
}
