`timescale 1ns/1ps
// Two same-clock, single-outstanding read clients sharing an AXI4 R channel.
// Sources must hold ARVALID/address until ARREADY and RREADY may backpressure.
// A complete response, including malformed extra beats, remains owned until
// RLAST. Stop producers before waiting for busy=0; reset only after draining.
module sms_read_arbiter(
 input wire clk,rst,
 input wire a_arvalid,output wire a_arready,input wire [31:0] a_araddr,
 output wire a_rvalid,input wire a_rready,output wire [63:0] a_rdata,output wire [1:0] a_rresp,output wire a_rlast,
 input wire b_arvalid,output wire b_arready,input wire [31:0] b_araddr,
 output wire b_rvalid,input wire b_rready,output wire [63:0] b_rdata,output wire [1:0] b_rresp,output wire b_rlast,
 output wire m_arvalid,input wire m_arready,output reg [31:0] m_araddr,
 input wire m_rvalid,output wire m_rready,input wire [63:0] m_rdata,input wire [1:0] m_rresp,input wire m_rlast,
 output wire busy
);
 localparam [1:0] IDLE=0,ADDR=1,RESPONSE=2;
 reg [1:0] state=IDLE;reg owner=0,prefer_b=0;
 assign busy = rst || state!=IDLE || a_arvalid || b_arvalid;
 assign m_arvalid = state==ADDR;
 assign a_arready = state==ADDR && !owner && m_arready;
 assign b_arready = state==ADDR && owner && m_arready;
 assign a_rvalid = state==RESPONSE && !owner && m_rvalid;
 assign b_rvalid = state==RESPONSE && owner && m_rvalid;
 assign m_rready = state==RESPONSE && (owner ? b_rready : a_rready);
 assign a_rdata=m_rdata;assign b_rdata=m_rdata;
 assign a_rresp=m_rresp;assign b_rresp=m_rresp;
 assign a_rlast=m_rlast;assign b_rlast=m_rlast;
 always @(posedge clk) begin
  if(rst) begin state<=IDLE;owner<=0;prefer_b<=0;m_araddr<=0;end
  else case(state)
   IDLE: if(a_arvalid || b_arvalid) begin
    if(b_arvalid && (!a_arvalid || prefer_b)) begin owner<=1;m_araddr<=b_araddr;end
    else begin owner<=0;m_araddr<=a_araddr;end
    state<=ADDR;
   end
   ADDR: if(m_arready) state<=RESPONSE;
   RESPONSE: if(m_rvalid && m_rready && m_rlast) begin prefer_b<=!owner;state<=IDLE;end
   default: state<=IDLE;
  endcase
 end
endmodule
