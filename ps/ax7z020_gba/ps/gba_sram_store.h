#ifndef GBA_SRAM_STORE_H
#define GBA_SRAM_STORE_H
#include <stddef.h>
#include <stdint.h>

/* Callbacks own cache-line rounding, persistence, mailbox uncertainty and
 * static AXI/VDMA drain. Hold exclusive pause/load ownership for the entire
 * operation, including callbacks; prevent core resume or DDR reuse. Return 0
 * only when each stated action is complete.
 * replace_atomic must leave the previous save recoverable on reported failure
 * and return 0 only after file sync/close and installation report success.
 * This does not promise FAT directory updates survive power loss. */
typedef struct {
 void *ctx;
 int (*paused_and_drained)(void *ctx);
 int (*stopped_for_load)(void *ctx);
 int (*invalidate)(void *ctx, const void *address, size_t bytes);
 int (*clean)(void *ctx, const void *address, size_t bytes);
 int (*replace_atomic)(void *ctx, const uint8_t *bytes, size_t size);
 /* read_exact: 0 exact file, 1 absent (initialise 0xff), other = error. */
 int (*read_exact)(void *ctx, uint8_t *bytes, size_t size);
 /* paused_and_drained must also verify the reported SRAM length and that
  * range/error flags are clear before any snapshot is accepted. */
 /* commit: 0 acknowledged, 1 definite rejection, other = unknown outcome.
  * On unknown outcome caller MUST reconcile the mailbox; do not retry blindly. */
 int (*commit)(void *ctx);
} gba_sram_ops;

enum { GBA_SRAM_OK=0, GBA_SRAM_BAD_ARGUMENT=-1, GBA_SRAM_NOT_SAFE=-2,
       GBA_SRAM_IO_ERROR=-3, GBA_SRAM_COMMIT_REJECTED=-4, GBA_SRAM_COMMIT_UNKNOWN=-5 };

/* DDR SRAM image is one little-endian 32-bit word per cartridge byte.
 * scratch must be at least size bytes, words at least size uint32_t elements;
 * these buffers must not overlap. */
int gba_sram_save(const gba_sram_ops *ops, const uint32_t *words,
                  uint8_t *scratch, size_t size);
int gba_sram_restore(const gba_sram_ops *ops, uint32_t *words,
                     uint8_t *scratch, size_t size);
#endif
