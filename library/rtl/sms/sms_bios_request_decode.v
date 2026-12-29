`timescale 1ns/1ps
// Experimental read qualification extracted from system.vhd's irom mux.
// This does not replace the original continuously read RAM and is not wired
// into the port. BIOSWEN must be excluded: it owns the RAM address port.
module sms_bios_request_decode(
  input wire bootloader_n, gg_bios_en, cart_memory_selected,
  input wire ext_bios_sel, ext_bios_loaded, bioswen,
  input wire [15:0] cpu_a, input wire mreq_n, rd_n,
  output wire ext_selected, output wire ext_read
);
  wire region0 = cpu_a[15:14] == 2'b00;
  wire region3 = cpu_a[15:14] == 2'b11;
  assign ext_selected = !bootloader_n && !gg_bios_en && !cart_memory_selected &&
                        ((region0 && ext_bios_sel && ext_bios_loaded) ||
                         (!region0 && !region3));
  assign ext_read = ext_selected && !mreq_n && !rd_n && !bioswen;
endmodule
