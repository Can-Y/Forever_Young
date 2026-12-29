`timescale 1ns/1ps
// Serializes WRAM and BSRAM byte clients onto the shared DDR bridge port.
// Base/addr/data remain latched through response. Inputs obey valid/ready;
// reset only after all bridge/AXI activity is drained. No CDC is provided.
module snes_shared_byte_arbiter(
 input wire clk,reset,
 input wire a_valid,output wire a_ready,input wire a_write,input wire [31:0] a_base,input wire [16:0] a_addr,input wire [7:0] a_data,
 output wire a_rsp_valid,input wire a_rsp_ready,output wire [7:0] a_rdata,output wire a_error,
 input wire b_valid,output wire b_ready,input wire b_write,input wire [31:0] b_base,input wire [16:0] b_addr,input wire [7:0] b_data,
 output wire b_rsp_valid,input wire b_rsp_ready,output wire [7:0] b_rdata,output wire b_error,
 output wire out_valid,input wire out_ready,output reg out_write,output reg [31:0] out_base,output reg [16:0] out_addr,output reg [7:0] out_data,
 input wire out_rsp_valid,output wire out_rsp_ready,input wire [7:0] out_rdata,input wire out_error,output wire idle
);
 localparam IDLE=0,ISSUE=1,WAIT=2,RESP=3;
 reg [1:0] state;reg owner,prefer_b;reg [7:0] result;reg error_result;
 wire choose_a=a_valid && (!b_valid || !prefer_b);
 wire choose_b=b_valid && (!a_valid || prefer_b);
 assign a_ready=state==IDLE && choose_a;assign b_ready=state==IDLE && choose_b;
 assign out_valid=state==ISSUE;assign out_rsp_ready=state==WAIT;
 assign a_rsp_valid=state==RESP && !owner;assign b_rsp_valid=state==RESP && owner;
 assign a_rdata=result;assign b_rdata=result;assign a_error=error_result;assign b_error=error_result;
 assign idle=state==IDLE && !a_valid && !b_valid;
 always @(posedge clk)begin
  if(reset)begin state<=IDLE;owner<=0;prefer_b<=0;result<=0;error_result<=0;out_write<=0;out_base<=0;out_addr<=0;out_data<=0;end
  else case(state)
   IDLE:if(a_ready || b_ready)begin
    owner<=b_ready;
    if(b_ready)begin out_write<=b_write;out_base<=b_base;out_addr<=b_addr;out_data<=b_data;end
    else begin out_write<=a_write;out_base<=a_base;out_addr<=a_addr;out_data<=a_data;end
    state<=ISSUE;
   end
   ISSUE:if(out_ready)state<=WAIT;
   WAIT:if(out_rsp_valid)begin result<=out_rdata;error_result<=out_error;state<=RESP;end
   RESP:if((!owner && a_rsp_ready)||(owner && b_rsp_ready))begin prefer_b<=!owner;state<=IDLE;end
   default:state<=IDLE;
  endcase
 end
endmodule
