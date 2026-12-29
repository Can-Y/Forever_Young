// The mapper supplies the enabled write strobe and banked byte address.
// Keep all CRAM traffic local to the core clock domain.
module gb_cart_ram(
 input wire clk, reset, cpu_ce, download, download_write,
 input wire [24:0] download_addr, input wire [15:0] download_data,
 input wire [7:0] ram_size, input wire [16:0] ram_addr,
 input wire ram_wr, input wire [7:0] cpu_data,
 output wire [7:0] ram_data, output reg plain_ram
);
 // Every download contains at least 16384 ordered halfwords. Clear both
 // lanes on those writes, including when switching games without reboot.
 (* ram_style="block" *) reg [7:0] even [0:16383];
 (* ram_style="block" *) reg [7:0] odd  [0:16383];
 reg [7:0] lo, hi;
 reg lane;
 wire clear_word = reset && download && download_write && download_addr < 32768;
 wire [14:0] addr = ram_size == 1 ? {4'b0,ram_addr[10:0]} : ram_addr[14:0];
 wire [13:0] index_word = clear_word ? download_addr[14:1] : addr[14:1];
 wire store = !reset && cpu_ce && ram_wr;
 wire [7:0] data = clear_word ? 8'hff : cpu_data;
 always @(posedge clk) begin
   if (clear_word || (store && !addr[0])) even[index_word] <= data;
   if (clear_word || (store &&  addr[0])) odd[index_word] <= data;
   lo <= even[index_word];
   hi <= odd[index_word];
   lane <= addr[0];
   // The upstream single-bank path supplies address and write enable
   // but leaves the mapper read bus undriven for plain ROM + RAM.
   if (clear_word && download_addr == 25'h146)
     plain_ram <= download_data[15:8] == 8'h08;
 end
 assign ram_data = lane ? hi : lo;
endmodule
