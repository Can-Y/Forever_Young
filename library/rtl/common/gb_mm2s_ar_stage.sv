`timescale 1ns/1ps
// One-entry registered AXI AR stage. Must only be reset after accepted reads
// and any buffered address have been drained or the path isolated.
module gb_mm2s_ar_stage #(parameter [31:0] BASE0=32'h0e800000,BASE1=32'h0e840000,
 parameter integer BYTES=172032)(
 input wire clk,reset,
 input wire [31:0] s_addr,input wire [7:0] s_len,input wire [2:0] s_size,
 input wire [1:0] s_burst,input wire [3:0] s_cache,input wire [2:0] s_prot,
 input wire s_valid,output wire s_ready,
 output reg [31:0] m_addr,output reg [7:0] m_len,output reg [2:0] m_size,
 output reg [1:0] m_burst,output reg [3:0] m_cache,output reg [2:0] m_prot,
 output reg m_valid,input wire m_ready,output reg m_hit0,m_hit1
);
 wire [32:0] s_last={1'b0,s_addr}+(({25'b0,s_len}+1)<<s_size);
 wire hit0=s_last[32] || ({1'b0,s_addr}<({1'b0,BASE0}+BYTES) && s_last>{1'b0,BASE0});
 wire hit1=s_last[32] || ({1'b0,s_addr}<({1'b0,BASE1}+BYTES) && s_last>{1'b0,BASE1});
 assign s_ready=!m_valid && !reset;
 always @(posedge clk) begin
  if(reset) m_valid<=0;
  else if(!m_valid && s_valid) begin
   m_addr<=s_addr;m_len<=s_len;m_size<=s_size;m_burst<=s_burst;
   m_cache<=s_cache;m_prot<=s_prot;m_hit0<=hit0;m_hit1<=hit1;m_valid<=1;
  end else if(m_valid && m_ready) m_valid<=0;
 end
endmodule
