`timescale 1ns/1ps
// Experimental single-outstanding 64-bit AXI bridge for ROM and WRAM.
// Upstream requests must be captured at a defined core bus phase and held
// until accepted; response must be consumed before the core advances. This
// module does not generate or prove SNES-wide pause/clock enables.
// Each base must be 8-byte aligned; caller provisions aligned DDR ranges
// including the entire final 8-byte beat. No access is issued after overflow.
// Independent domains need external CDC. Reset only after AXI is drained.
module snes_ddr_bridge(
 output wire [63:0] rom_line,input wire clk,reset,input wire [31:0] rom_base,wram_base,input wire cache_invalidate,
 input wire rom_valid,output wire rom_ready,input wire rom_write,rom_word,
 input wire [23:0] rom_addr,input wire [15:0] rom_wdata,
 output wire rom_rsp_valid,input wire rom_rsp_ready,output wire [15:0] rom_rdata,output wire rom_error,
 input wire wram_valid,output wire wram_ready,input wire wram_write,input wire [16:0] wram_addr,input wire [7:0] wram_wdata,
 output wire wram_rsp_valid,input wire wram_rsp_ready,output wire [7:0] wram_rdata,output wire wram_error,output wire idle,
 output reg [31:0] awaddr,output wire [7:0] awlen,output wire [2:0] awsize,output wire [1:0] awburst,output wire awvalid,input wire awready,
 output reg [63:0] wdata,output reg [7:0] wstrb,output wire wlast,wvalid,input wire wready,
 input wire [1:0] bresp,input wire bvalid,output wire bready,
 output reg [31:0] araddr,output wire [7:0] arlen,output wire [2:0] arsize,output wire [1:0] arburst,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready
);
 localparam IDLE=0,WRITE_SEND=1,WRITE_RESP=2,READ_SEND=3,READ_RESP=4,RESULT=5;
 reg [2:0] state;reg owner,prefer_wram,aw_done,w_done,read_seen,read_fault,byte_odd;
 reg [2:0] lane;reg [15:0] data_result,first_read;reg error_result;
 reg cache_valid, invalidate_pending;reg [31:0] cache_tag;reg [63:0] cache_data;
 assign rom_line=cache_data;
 wire select_rom=rom_valid && (!wram_valid || !prefer_wram);
 wire select_wram=wram_valid && (!rom_valid || prefer_wram);
 wire [31:0] offset_rom={8'b0,rom_addr[23:1],1'b0};
 wire [31:0] offset_wram={15'b0,wram_addr};
 wire [32:0] sum_rom={1'b0,rom_base}+{1'b0,offset_rom};
 wire [32:0] sum_wram={1'b0,wram_base}+{1'b0,offset_wram};
 wire [15:0] read_half=(rdata >> (lane*8));
 wire [15:0] hit_half=(cache_data >> (sum_rom[2:0]*8));
 assign rom_ready=state==IDLE && select_rom;
 assign wram_ready=state==IDLE && select_wram;
 assign idle=state==IDLE && !rom_valid && !wram_valid;
 assign rom_rsp_valid=state==RESULT && !owner;
 assign wram_rsp_valid=state==RESULT && owner;
 assign rom_rdata=data_result;assign wram_rdata=data_result[7:0];
 assign rom_error=error_result;assign wram_error=error_result;
 assign awlen=0;assign arlen=0;assign awsize=3;assign arsize=3;assign awburst=2'b01;assign arburst=2'b01;assign wlast=1;
 assign awvalid=state==WRITE_SEND && !aw_done;assign wvalid=state==WRITE_SEND && !w_done;
 assign bready=state==WRITE_RESP;assign arvalid=state==READ_SEND;assign rready=state==READ_RESP;
 always @(posedge clk) begin
  if(reset) begin state<=IDLE;owner<=0;prefer_wram<=0;aw_done<=0;w_done<=0;read_seen<=0;read_fault<=0;byte_odd<=0;lane<=0;data_result<=0;first_read<=0;error_result<=0;awaddr<=0;araddr<=0;wdata<=0;wstrb<=0;cache_valid<=0;invalidate_pending<=0;cache_tag<=0;cache_data<=0;end
  else begin
   if(cache_invalidate) begin cache_valid<=0;invalidate_pending<=1;end
   case(state)
   IDLE: if(rom_ready || wram_ready) begin
    owner<=wram_ready;aw_done<=0;w_done<=0;read_seen<=0;read_fault<=0;error_result<=0;invalidate_pending<=cache_invalidate;
    if(rom_ready) begin
     lane<=sum_rom[2:0];byte_odd<=!rom_word && rom_addr[0];
     awaddr<={sum_rom[31:3],3'b0};araddr<={sum_rom[31:3],3'b0};
     if(rom_word) begin wstrb<=8'b11<<sum_rom[2:0];wdata<={48'b0,rom_wdata}<<(8*sum_rom[2:0]);end
     else begin wstrb<=8'b1<<(sum_rom[2:0]+rom_addr[0]);wdata<={56'b0,rom_wdata[7:0]}<<(8*(sum_rom[2:0]+rom_addr[0]));end
     if(rom_base[2:0]!=0 || sum_rom[32]) begin error_result<=1;data_result<=0;state<=RESULT;end
     else if(rom_write) begin cache_valid<=0;state<=WRITE_SEND;end
     else if(cache_valid && !cache_invalidate && cache_tag=={sum_rom[31:3],3'b0}) begin
      data_result<=(!rom_word && rom_addr[0]) ? {hit_half[15:8],hit_half[15:8]} : hit_half;
      state<=RESULT;
     end else state<=READ_SEND;
    end else begin
     lane<=sum_wram[2:0];byte_odd<=0;
     awaddr<={sum_wram[31:3],3'b0};araddr<={sum_wram[31:3],3'b0};
     wstrb<=8'b1<<sum_wram[2:0];wdata<={56'b0,wram_wdata}<<(8*sum_wram[2:0]);
     if(wram_base[2:0]!=0 || sum_wram[32]) begin error_result<=1;data_result<=0;state<=RESULT;end
     else if(wram_write) begin cache_valid<=0;state<=WRITE_SEND;end else state<=READ_SEND;
    end
   end
   WRITE_SEND: begin
    if(awvalid && awready) aw_done<=1;
    if(wvalid && wready) w_done<=1;
    if((aw_done || awready) && (w_done || wready)) state<=WRITE_RESP;
   end
   WRITE_RESP: if(bvalid) begin data_result<=0;error_result<=bresp!=0;state<=RESULT;end
   READ_SEND: if(arready) state<=READ_RESP;
   READ_RESP: if(rvalid) begin
    if(!read_seen) begin first_read<=read_half;read_seen<=1;end
    if(rresp!=0 || !rlast) read_fault<=1;
    if(rlast) begin
     if(byte_odd) data_result<=read_seen ? {first_read[15:8],first_read[15:8]} : {read_half[15:8],read_half[15:8]};
     else data_result<=read_seen ? first_read : read_half;
     if(!owner && !read_seen && !read_fault && rresp==0 && !invalidate_pending && !cache_invalidate) begin
      cache_valid<=1;cache_tag<=araddr;cache_data<=rdata;
     end
     error_result<=read_fault || (rresp!=0);state<=RESULT;
    end
   end
   RESULT: if((!owner && rom_rsp_ready) || (owner && wram_rsp_ready)) begin prefer_wram<=!owner;state<=IDLE;end
   default:begin error_result<=1;state<=RESULT;end
   endcase
  end
 end
endmodule
