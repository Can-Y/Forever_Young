#ifndef SNES_IDENTITY_CANDIDATE_H
#define SNES_IDENTITY_CANDIDATE_H
#include <stdint.h>
/* Isolated candidate only. safe() must return 1 and a nonzero generation
 * exclusively while PCAP completion, bus decode, reset/clock and retained
 * ownership are independently proved. It must remain valid during every
 * ordered transaction, including the access itself. Callers provide bus
 * fault handling; software callbacks cannot recover an unhandled AXI abort.
 * A matching identity is not an authenticity or quiescence proof. */
typedef struct {
 void *ctx;
 int (*safe)(void *,uint32_t *generation);
 int (*read)(void *,uint32_t offset,uint32_t *value);
 int (*write)(void *,uint32_t offset,uint32_t value);
} snes_identity_io;
typedef struct {
 snes_identity_io io;uint32_t generation,core,abi;
 unsigned phase,elapsed,budget,heartbeat;
} snes_identity_probe;
/* Only cold start or externally proved recovery may initialize a probe. */
int snes_identity_init(snes_identity_probe *,const snes_identity_io *,unsigned budget);
/* Returns 0 complete, 1 pending, -1 sticky fault. A caller must continue to
 * enforce the same generation/independent proofs after this transaction. */
int snes_identity_step(snes_identity_probe *);
#endif
