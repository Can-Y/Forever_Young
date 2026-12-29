`timescale 1ns/1ps
// Async assertion for each reset, followed by independent local release.
// A post-boot memory reset quarantines requests until a control reset.
module snes_mailbox_reset_guard #(parameter integer MEM_RESET_IS_SYNC=0)(input wire clk,ctrl_reset,mem_reset,output wire ready,output reg fault);
 (* ASYNC_REG="TRUE" *) reg [1:0] ctrl_reset_sync=2'b11;
 (* ASYNC_REG="TRUE" *) reg [1:0] mem_reset_sync=2'b11;
 reg booted=0;
 always @(posedge clk or posedge ctrl_reset)
  if(ctrl_reset)ctrl_reset_sync<=2'b11;else ctrl_reset_sync<={ctrl_reset_sync[0],1'b0};
 always @(posedge clk or posedge mem_reset)
  if(mem_reset)mem_reset_sync<=2'b11;else mem_reset_sync<={mem_reset_sync[0],1'b0};
 wire reset_active=ctrl_reset_sync[1] | (MEM_RESET_IS_SYNC ? mem_reset : mem_reset_sync[1]);
 always @(posedge clk)begin
  if(ctrl_reset)begin fault<=0;booted<=0;end
  else if(booted && reset_active)fault<=1;
  else if(!reset_active)booted<=1;
 end
 assign ready=booted&&!fault&&!reset_active;
endmodule
