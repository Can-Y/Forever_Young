`timescale 1ns/1ps
/* Isolated write-observation prototype. All inputs are assumed synchronous;
   it does not block the memory bus or prove AXI drain. Reset only when the
   core and every relevant interconnect transaction have actually drained. */
module gba_save_guard(
 input wire clk,reset,configure,core_stopped,input wire [1:0] kind_in,input wire [17:0] size_in,
 input wire commit,quiesced,bus_req,bus_rnw,input wire [25:0] word_addr,input wire [2:0] events,
 output reg configured,dirty,fault,output wire config_ok,commit_ok
);
 localparam [25:0] FLASH_BASE=26'd65536,EEPROM_BASE=26'd196608;
 reg [1:0] kind;reg [17:0] size;
 wire legal=(kind_in==0 && size_in==0) ||
            (kind_in==1 && (size_in==18'd32768 || size_in==18'd65536)) ||
            (kind_in==2 && (size_in==18'd512 || size_in==18'd8192)) ||
            (kind_in==3 && (size_in==18'd65536 || size_in==18'd131072));
 wire [25:0] base=(kind==2)?EEPROM_BASE:FLASH_BASE;
 wire [26:0] limit={1'b0,base}+{9'b0,size};
 wire [2:0] expected=(kind==1)?3'b001:(kind==2)?3'b010:(kind==3)?3'b100:3'b000;
 assign config_ok=configure && !reset && core_stopped && !dirty && !fault && events==0 && legal;
 assign commit_ok=commit && !reset && configured && quiesced && !fault && events==0;
 always @(posedge clk) begin
  if(reset)begin kind<=0;size<=0;configured<=0;dirty<=0;fault<=0;end
  else begin
   if(config_ok)begin kind<=kind_in;size<=size_in;configured<=1;end
   if(commit_ok)dirty<=0;
   if(events!=0)begin
    dirty<=1;
    if(!configured || events!=expected || !bus_req || bus_rnw || word_addr<base || {1'b0,word_addr}>=limit)fault<=1;
   end
  end
 end
endmodule
