// Read-only BIOS cache for a 256 KiB image in PS DDR; not yet board integrated.
// Single-beat 64-bit AXI reads. The caller must stop request production before
// reset/DFX, wait for busy=0, and flush PS writes before invalidating. No cache
// lines are dirty and no writeback is supported. base must be 8-byte aligned.
module sms_bios_cache #(parameter ADDR_WIDTH=18)(
  input wire clk,rst,input wire [31:0] base,
  input wire req_valid,output wire req_ready,input wire [ADDR_WIDTH-1:0] req_addr,
  output reg resp_valid, input wire resp_ready, output reg [7:0] resp_data,output reg resp_error,
  input wire invalidate,output wire invalidate_ready,output wire busy,
  output reg arvalid,input wire arready,output reg [31:0] araddr,
  input wire rvalid,output wire rready,input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast
);
  localparam [2:0] IDLE=0,SEND=1,RECV=2,DRAIN=3,REPLY=4;
  reg [2:0] state=IDLE;
  reg [15:0] valid=0;
  reg [28:0] tags[0:15];
  reg [63:0] lines[0:15];
  reg [3:0] saved_index;
  reg [2:0] saved_offset;
  reg [28:0] saved_tag;
  wire [32:0] req_phys={1'b0,base}+{{(33-ADDR_WIDTH){1'b0}},req_addr};
  wire [3:0] req_index=req_phys[6:3];
  wire [28:0] req_tag=req_phys[31:3];
  assign req_ready=(state==IDLE) && !invalidate && !rst;
  assign invalidate_ready=(state==IDLE) && !rst;
  assign busy=(state!=IDLE);
  assign rready=(state==RECV || state==DRAIN);
  always @(posedge clk) begin
    if(rst) begin state<=IDLE;valid<=0;arvalid<=0;resp_valid<=0;resp_error<=0;resp_data<=0;end
    else case(state)
      IDLE: begin
        if(invalidate) valid<=0;
        else if(req_valid && req_ready) begin
          if(base[2:0]!=0 || req_phys[32]) begin
            resp_error<=1;resp_data<=0;resp_valid<=1;state<=REPLY;
          end else if(valid[req_index] && tags[req_index]==req_tag) begin
            resp_data<=lines[req_index][8*req_phys[2:0]+:8];
            resp_error<=0;resp_valid<=1;state<=REPLY;
          end else begin
            saved_index<=req_index;saved_offset<=req_phys[2:0];saved_tag<=req_tag;
            araddr<={req_phys[31:3],3'b000};arvalid<=1;state<=SEND;
          end
        end
      end
      SEND: if(arvalid && arready) begin arvalid<=0;state<=RECV;end
      RECV: if(rvalid && rready) begin
        if(!rlast) begin state<=DRAIN;end
        else begin
          resp_error<=(rresp!=0);resp_data<=rdata[8*saved_offset+:8];resp_valid<=1;
          if(rresp==0) begin lines[saved_index]<=rdata;tags[saved_index]<=saved_tag;valid[saved_index]<=1;end
          state<=REPLY;
        end
      end
      DRAIN: if(rvalid && rready && rlast) begin resp_error<=1;resp_data<=0;resp_valid<=1;state<=REPLY;end
      REPLY: if(resp_valid && resp_ready) begin resp_valid<=0;state<=IDLE;end
      default: state<=IDLE;
    endcase
  end
endmodule
