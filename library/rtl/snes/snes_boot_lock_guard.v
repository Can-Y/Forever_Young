`timescale 1ns/1ps
// Always-running PS-clock boot lock supervisor. It holds core initialization
// reset until MMCM lock is stable, then NEVER reasserts that reset on lock
// loss. Loss is sticky and requires PS-coordinated full-system recovery.
// Independent static AXI/video guards must stop new work and drain what they
// can; this module alone cannot prove safety or recovery.
module snes_boot_lock_guard(input wire clk,reset,locked,
 (* X_INTERFACE_INFO="xilinx.com:signal:reset:1.0 boot_reset RST",
    X_INTERFACE_PARAMETER="XIL_INTERFACENAME boot_reset, POLARITY ACTIVE_HIGH" *)
 output wire boot_reset,output reg fault);
 (* ASYNC_REG="TRUE" *) reg [1:0] lock_sync=0;
 reg boot_done=0;reg [3:0] stable=0;
 always @(posedge clk or posedge reset)begin
  if(reset)begin lock_sync<=0;boot_done<=0;stable<=0;fault<=0;end
  else begin
   lock_sync<={lock_sync[0],locked};
   if(!boot_done)begin
    if(!lock_sync[1])stable<=0;
    else if(stable==4'hf)boot_done<=1;
    else stable<=stable+1'b1;
   end else if(!lock_sync[1])fault<=1;
  end
 end
 assign boot_reset=reset || !boot_done;
endmodule
