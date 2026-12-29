`timescale 1ns/1ps
// Experimental single-clock bridge for MiSTer GBA's SDRAM ROM read port.
// Requests are one-clock pulses in 32-bit-word units with no ready signal.
// Caller must ensure at most one request is pending and stop new requests
// before quiesce. AXI and the GBA port must use this same clock; add an
// independently verified CDC bridge for different domains. Reset only after
// the master has drained or platform recovery has safely stopped AXI.
// On fault, do not use read_done: the upstream core must be held/recovered.
module gba_rom_axi(
 input wire clk,reset,quiesce,request,input wire [24:0] word_addr,input wire [31:0] rom_base,window_bytes,
 output reg read_done,output reg [31:0] read_data,second_data,output wire idle,output reg fault,
 output reg [31:0] araddr,output wire [7:0] arlen,output wire [2:0] arsize,
 output wire [1:0] arburst,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready
);
 localparam IDLE=3'd0, SEND_AR=3'd1, WAIT_R=3'd2, DRAIN_R=3'd3, HOLD_SECOND=3'd4, ERROR=3'd5;
 reg [2:0] state;reg select_high;
 wire [31:0] offset={5'b0,word_addr[24:1],3'b0};
 wire [32:0] calculated_addr={1'b0,rom_base}+{1'b0,offset};
 wire overlapping=request && state!=IDLE;
 assign arlen=0;assign arsize=3;assign arburst=1;
 assign arvalid=state==SEND_AR;assign rready=state==WAIT_R || state==DRAIN_R;
 assign idle=state==IDLE && !fault && !request;
 always @(posedge clk) begin
  if(reset) begin state<=IDLE;select_high<=0;araddr<=0;read_done<=0;read_data<=0;second_data<=0;fault<=0;end
  else begin
   read_done<=0;
   if(overlapping || (state==IDLE && rvalid)) fault<=1;
   case(state)
    IDLE: if(request) begin
      if(fault || quiesce || rom_base[2:0]!=0 || window_bytes[2:0]!=0 || window_bytes<8 ||
         offset>window_bytes-8 || calculated_addr[32]) begin fault<=1;state<=ERROR;end
      else begin araddr<=calculated_addr[31:0];select_high<=word_addr[0];state<=SEND_AR;end
    end
    SEND_AR: if(arvalid && arready) state<=WAIT_R;
    WAIT_R: if(rvalid && rready) begin
      if(!rlast) begin fault<=1;state<=DRAIN_R;end
      else if(rresp!=0 || fault || overlapping) begin fault<=1;state<=ERROR;end
      else begin
       read_data<=select_high?rdata[63:32]:rdata[31:0];
       second_data<=select_high?rdata[31:0]:rdata[63:32];
       read_done<=1;state<=HOLD_SECOND;
      end
    end
    DRAIN_R: if(rvalid && rready && rlast) state<=ERROR;
    HOLD_SECOND: if(fault || overlapping) state<=ERROR;else state<=IDLE;
    default: begin fault<=1;state<=ERROR;end
   endcase
  end
 end
endmodule
