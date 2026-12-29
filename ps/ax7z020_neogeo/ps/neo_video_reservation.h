#ifndef NEO_VIDEO_RESERVATION_H
#define NEO_VIDEO_RESERVATION_H
#include <stddef.h>
#include <stdint.h>
#include "neo_vdma_start.h"
struct neo_video_reservation_properties {
 const uint8_t *address_cells;size_t address_cells_len;
 const uint8_t *size_cells;size_t size_cells_len;
 int ranges_present;size_t ranges_len;
 int no_map_present;size_t no_map_len;
 const uint8_t *reg;size_t reg_len;
 const uint8_t *parent_status;size_t parent_status_len;int parent_status_present;
 const uint8_t *node_status;size_t node_status_len;int node_status_present;
};
/* Validate raw properties from the active reserved-memory node and its
 * video@e800000 child, then produce the candidate triple-frame layout.
 * This does not read device tree, reserve memory, acquire an owner lock,
 * establish cache policy or prove another device has stopped using the area.
 * The caller must verify all relevant ancestors and supply accurate presence
 * flags; missing status means enabled, while an existing status is checked.
 * The platform must obtain authentic property bytes and independently provide
 * those guarantees before allowing DMA; failure leaves *config unchanged. */
int neo_video_reservation_layout(const struct neo_video_reservation_properties *,struct neo_vdma_config *);
#endif
