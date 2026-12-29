`timescale 1ns/1ps
// Upstream SMS clears all 16 KiB before releasing system reset. Normal SMS
// maps both halves to 8 KiB; System E may address all 16 KiB. q is the
// write-first, one-clock registered value supplied by the existing XPM shim.
module sms_wram_startup(
 input wire clk,reset,systeme,input wire [13:0] addr,input wire [7:0] wr_data,input wire wr_en,
 output wire [7:0] rd_data,output reg ready
);
 reg [13:0] clear_addr;
 wire [13:0] ram_addr=ready ? (systeme ? addr : {1'b0,addr[12:0]}) : clear_addr;
 sms_spram #(.widthad_a(14)) ram(.clock(clk),.address(ram_addr),.data(ready?wr_data:8'b0),.wren(!ready || wr_en),.q(rd_data));
 always @(posedge clk)begin
  if(reset)begin ready<=0;clear_addr<=0;end
  else if(!ready)begin if(clear_addr==14'h3fff)ready<=1;else clear_addr<=clear_addr+1'b1;end
 end
endmodule
