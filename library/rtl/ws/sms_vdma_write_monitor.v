`timescale 1ns/1ps
// Passive, same-clock AW/W/B monitor. idle must only authorize release after
// the VDMA owner proves no further writes can be issued. Reset only after
// writes retire; reset during transactions requires full system recovery.
module sms_vdma_write_monitor(
 input wire clk,reset,awvalid,awready,wvalid,wready,wlast,bvalid,bready,
 input wire [1:0] bresp,output wire idle,output reg fault
);
 reg [7:0] addresses,bursts;reg partial;
 wire aw=awvalid&&awready,w=wvalid&&wready,e=w&&wlast,b=bvalid&&bready;
 wire bad=b&&((addresses==0&&!aw)||(bursts==0&&!e)||bresp!=0);
 wire overflow=(aw&&addresses==8'hff&&!b)||(e&&bursts==8'hff&&!b);
 assign idle=!fault&&addresses==0&&bursts==0&&!partial&&!awvalid&&!wvalid&&!bvalid;
 always @(posedge clk)begin
  if(reset)begin addresses<=0;bursts<=0;partial<=0;fault<=0;end
  else begin
   if(bad||overflow)fault<=1;
   else begin case({aw,b})2'b10:addresses<=addresses+1'b1;2'b01:addresses<=addresses-1'b1;default:addresses<=addresses;endcase
    case({e,b})2'b10:bursts<=bursts+1'b1;2'b01:bursts<=bursts-1'b1;default:bursts<=bursts;endcase end
   if(w)partial<=!wlast;
  end
 end
endmodule
