#ifndef DFX_CMD_DRIVER_H
#define DFX_CMD_DRIVER_H
/* Experimental single-owner, nonblocking mailbox frontend driver.
 * A subsequent read must observe completion of prior writes, including a
 * rejected write; implement ordering/barriers in the platform transport.
 * AXI aborts must be handled by the platform. No shell integration implied. */
typedef int (*dfx_cmd_read_fn)(void *,unsigned,unsigned *);
typedef int (*dfx_cmd_write_fn)(void *,unsigned,unsigned);
enum dfx_cmd_state { DFX_CMD_IDLE=0, DFX_CMD_WAIT=1, DFX_CMD_DONE=2, DFX_CMD_QUARANTINED=3 };
enum dfx_cmd_result_code { DFX_CMD_OK=0, DFX_CMD_COMPLETE=1, DFX_CMD_TIMEOUT=2,
 DFX_CMD_INVALID=-1, DFX_CMD_IO=-2, DFX_CMD_NOT_READY=-3, DFX_CMD_FAULT=-4, DFX_CMD_UNCERTAIN=-5 };
struct dfx_cmd_result { unsigned sequence,code,data; };
struct dfx_cmd_device { void *context;dfx_cmd_read_fn read;dfx_cmd_write_fn write;enum dfx_cmd_state state;struct dfx_cmd_result result; };
/* Only at cold start or after system recovery proves no stale target/AXI work. */
void dfx_cmd_init(struct dfx_cmd_device *,void *,dfx_cmd_read_fn,dfx_cmd_write_fn);
int dfx_cmd_start(struct dfx_cmd_device *,unsigned opcode,unsigned addr,unsigned data,unsigned strb);
/* Poll leaves timed-out operations in flight; a late completion remains valid. */
int dfx_cmd_poll(struct dfx_cmd_device *,struct dfx_cmd_result *);
int dfx_cmd_consume(struct dfx_cmd_device *);
int dfx_cmd_clear_timeout(struct dfx_cmd_device *);
#endif
