`timescale 1ns/1ps
// Register same-domain bridge status before the PS-clock synchronizers.
// The added cycle does not replace the read-retirement or reset proof.
module snes_mm2s_status_registered(
 input wire clk,reset,raw_ready,raw_active,raw_fault,
 output reg ready,active,fault
);
 always @(posedge clk) begin
  if(reset)begin ready<=0;active<=0;fault<=0;end
  else begin
   if(raw_fault)fault<=1;
   active<=raw_active;
   ready<=raw_ready && !raw_fault && !fault;
  end
 end
endmodule
