#ifndef SMS_MAILBOX_CLIENT_H
#define SMS_MAILBOX_CLIENT_H
#include <stdint.h>
/* Read/write must return a negative value for a failed bus operation. A
 * timeout or ambiguous bus result quarantines the client until a coordinated
 * full reset; no subsequent command may be sent from this instance. */
typedef struct {void *ctx;int (*read32)(void *,uint32_t,uint32_t *);int (*write32)(void *,uint32_t,uint32_t);} sms_mailbox_io;
typedef struct {sms_mailbox_io io;uint32_t base,limit;uint16_t last_seq;int have_seq,quarantined;} sms_mailbox_client;
int sms_mailbox_init(sms_mailbox_client *,const sms_mailbox_io *,uint32_t base,uint32_t poll_limit);
int sms_mailbox_command(sms_mailbox_client *,uint8_t op,uint32_t addr,uint32_t data,uint8_t strobe,uint32_t *result);
/* Service must be nonblocking: called while waiting for a mailbox response;
 * negative result or timeout quarantines the client. It must not recursively
 * submit mailbox commands. */
int sms_mailbox_command_serviced(sms_mailbox_client *,uint8_t op,uint32_t addr,uint32_t data,uint8_t strobe,uint32_t *result,int (*service)(void *),void *service_ctx);
#endif
