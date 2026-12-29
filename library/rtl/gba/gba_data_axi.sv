`timescale 1ns/1ps
// Experimental single-clock GBA bus_out (32-bit word addressed) to AXI4.
// One request at a time; reset only after transactions drain. Caller must
// prevent requests after quiesce, keep base/window stable and recover on fault.
module gba_data_axi(
 input wire clk,reset,quiesce,request,rnw,input wire [25:0] word_addr,
 input wire [31:0] data_in,base,window_bytes,output reg done,output reg [31:0] data_out,output wire idle,output reg fault,
 output reg [31:0] araddr,output wire [7:0] arlen,output wire [2:0] arsize,output wire [1:0] arburst,
 output wire arvalid,input wire arready,input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 output reg [31:0] awaddr,output wire [7:0] awlen,output wire [2:0] awsize,output wire [1:0] awburst,output wire awvalid,input wire awready,
 output reg [63:0] wdata,output reg [7:0] wstrb,output wire wlast,wvalid,input wire wready,
 input wire [1:0] bresp,input wire bvalid,output wire bready
);
 localparam IDLE=0,READ_AR=1,READ_R=2,READ_DRAIN=3,WRITE_SEND=4,WRITE_B=5,HOLD=6,ERROR=7;
 reg [2:0] state;reg select_high,aw_pending,w_pending;
 wire [31:0] offset={4'b0,word_addr[25:1],3'b0};
 wire [32:0] calculated_addr={1'b0,base}+{1'b0,offset};
 wire overlap=request && state!=IDLE;
 assign arlen=0;assign arsize=3;assign arburst=1;assign arvalid=state==READ_AR;
 assign rready=state==READ_R || state==READ_DRAIN;
 assign awlen=0;assign awsize=3;assign awburst=1;assign awvalid=(state==WRITE_SEND)&&aw_pending;
 assign wlast=1;assign wvalid=(state==WRITE_SEND)&&w_pending;assign bready=state==WRITE_B;
 assign idle=state==IDLE && !fault && !request;
 always @(posedge clk) begin
  if(reset)begin state<=IDLE;done<=0;data_out<=0;fault<=0;select_high<=0;aw_pending<=0;w_pending<=0;araddr<=0;awaddr<=0;wdata<=0;wstrb<=0;end
  else begin
   done<=0;
   if(overlap || (state==IDLE && (rvalid||bvalid))) fault<=1;
   case(state)
    IDLE: if(request) begin
      if(fault || quiesce || base[2:0]!=0 || window_bytes[2:0]!=0 || window_bytes<8 ||
         offset>window_bytes-8 || calculated_addr[32] || rvalid || bvalid) begin fault<=1;state<=ERROR;end
      else if(rnw) begin araddr<=calculated_addr[31:0];select_high<=word_addr[0];state<=READ_AR;end
      else begin awaddr<=calculated_addr[31:0];wdata<={data_in,data_in};wstrb<=word_addr[0]?8'hf0:8'h0f;
           aw_pending<=1;w_pending<=1;state<=WRITE_SEND;end
    end
    READ_AR: if(arvalid && arready)state<=READ_R;
    READ_R: if(rvalid && rready) begin
      if(!rlast)begin fault<=1;state<=READ_DRAIN;end
      else if(rresp!=0 || fault || overlap)begin fault<=1;state<=ERROR;end
      else begin data_out<=select_high?rdata[63:32]:rdata[31:0];done<=1;state<=HOLD;end
    end
    READ_DRAIN: if(rvalid && rready && rlast)state<=ERROR;
    WRITE_SEND: begin
      if(awvalid && awready)aw_pending<=0;
      if(wvalid && wready)w_pending<=0;
      if((!aw_pending || awready) && (!w_pending || wready))state<=WRITE_B;
    end
    WRITE_B: if(bvalid && bready)begin
      if(bresp!=0 || fault || overlap)begin fault<=1;state<=ERROR;end
      else begin done<=1;state<=HOLD;end
    end
    HOLD: if(fault || overlap)state<=ERROR;else state<=IDLE;
    default:begin fault<=1;state<=ERROR;end
   endcase
  end
 end
endmodule
