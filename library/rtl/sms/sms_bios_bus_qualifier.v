`timescale 1ns/1ps
// Whether memory_bus.vhd passes irom_D_out to memory_D_out. The port's
// cache requester must use this in addition to irom's own BIOS selection.
module sms_bios_bus_qualifier(
  input wire [15:0] a, input wire sc3000_en, input wire [1:0] sc_cart_ram,
  input wire mapper_castle, sc_multicart_en, eeprom_bus_active,
  input wire nvram_e, nvram_ex, nvram_cme, dahjee_cart_access,
  output wire irom_selected
);
  wire low = a[15:14]==2'b10;
  wire high = a[15:14]==2'b11;
  wire ram32 = (sc3000_en && sc_cart_ram==2'b11) || mapper_castle;
  wire cart_ram = (((sc3000_en && sc_cart_ram!=0) || mapper_castle) && low) || (ram32 && high);
  wire multicart_open = sc_multicart_en && low && sc_cart_ram==0;
  wire nvram_cme_window = a[15:13]==3'b101 && nvram_cme;
  wire dahjee_window = dahjee_cart_access && a[15:13]==3'b001;
  assign irom_selected = !(eeprom_bus_active || cart_ram || multicart_open || high ||
                           nvram_cme_window || (low && nvram_e) || dahjee_window);
endmodule
