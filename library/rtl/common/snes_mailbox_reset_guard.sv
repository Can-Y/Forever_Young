`timescale 1ns/1ps
// Source-domain supervision only. A destination reset after boot quarantines
// new commands until the whole PS system is reset; it does not retire or
// recover an in-flight AXI/mailbox transaction.
module snes_mailbox_reset_guard(input wire clk,ctrl_reset,mem_reset,output wire ready,output reg fault);
 wire reset_any=ctrl_reset|mem_reset;
 (* ASYNC_REG="TRUE" *) reg [1:0] reset_sync=2'b11;
 reg booted=0;
 always @(posedge clk or posedge reset_any)
  if(reset_any)reset_sync<=2'b11;else reset_sync<={reset_sync[0],1'b0};
 always @(posedge clk)begin
  if(ctrl_reset)begin fault<=0;booted<=0;end
  else if(booted && reset_sync[1])fault<=1;
  else if(!reset_sync[1])booted<=1;
 end
 assign ready=booted&&!fault&&!reset_sync[1];
endmodule
