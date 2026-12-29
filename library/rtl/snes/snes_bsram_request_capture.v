`timescale 1ns/1ps
// Same-source-clock candidate. Request inputs must remain stable while the
// core clock is stopped. Use core_enable only through a glitch-free clock
// controller; reset only after the controller/DDR are drained.
module snes_bsram_request_capture(
 input wire clk,reset,initialized,input wire req,write_in,input wire [19:0] address,input wire [7:0] wdata,
 output reg core_enable,output reg fault,output wire busy,
 output wire cart_valid,input wire cart_ready,output reg cart_write,output reg [19:0] cart_addr,output reg [7:0] cart_wdata,
 input wire cart_rsp_valid,output wire cart_rsp_ready,input wire [7:0] cart_rdata,input wire cart_error,
 output reg [7:0] read_q
);
 reg pending,accepted,seen;
 assign busy=pending || !core_enable;
 assign cart_valid=pending && !accepted && !fault;
 // The response is sampled on the falling edge and consumed by the producer
 // on the following rising edge; keep ready asserted across both edges.
 assign cart_rsp_ready=1'b1;
 always @(posedge clk)begin
  if(reset || !pending)accepted<=0;
  else if(cart_valid && cart_ready)accepted<=1;
 end
 always @(negedge clk)begin
  if(reset)begin pending<=0;seen<=0;core_enable<=1;fault<=0;cart_write<=0;cart_addr<=0;cart_wdata<=0;read_q<=0;end
  else begin
   if(!req)seen<=0;
   if(!fault)begin
    if(pending && cart_rsp_valid && accepted)begin
     pending<=0;
     if(cart_error)begin core_enable<=0;fault<=1;end
     else begin if(!cart_write)read_q<=cart_rdata;core_enable<=1;end
    end else if(!pending && req && !seen)begin
     seen<=1;core_enable<=0;
     if(!initialized)fault<=1;
     else begin pending<=1;cart_write<=write_in;cart_addr<=address;cart_wdata<=wdata;end
    end
   end
  end
 end
endmodule
