`timescale 1ns/1ps
// Experimental endpoint for dfx_async_mailbox; not an established RM ABI.
// clk and all status inputs are synchronous. core_stopped is an actual clock
// supervisor acknowledgement, not a reflection of pause_req. memory_idle must
// account for captured and outstanding requests and all AXI responses.
// Only configure within a trusted PS-reserved DDR range, never after RUN.
module snes_mailbox_control #(parameter [31:0] DDR_LIMIT=32'h20000000, parameter REQUIRE_META=0)(
 input wire clk,reset,input wire cmd_valid,output wire cmd_ready,input wire [15:0] cmd_seq,input wire [7:0] cmd_opcode,
 input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output reg rsp_valid,input wire rsp_ready,output reg [15:0] rsp_seq,output reg [7:0] rsp_code,output reg [31:0] rsp_data,
 output reg pause_req,input wire core_stopped,memory_idle,core_fault,
 output reg [31:0] rom_base,wram_base,output reg cache_invalidate,output reg fault,output reg plain_lorom,output reg plain_hirom
);
 localparam [7:0] OK=0,UNSUPPORTED=1,BAD_PARAM=2,BAD_STATE=3,FAULT=4;
 localparam [31:0] ROM_SIZE=32'h00800000,WRAM_SIZE=32'h00020000,BS_BASE=32'h12000000,BS_END=32'h12040000;
 reg rbase_set,wbase_set,rsize_set,wsize_set,wait_pause,meta_ok;reg [15:0] wait_seq;
 wire [32:0] rom_end={1'b0,cmd_data}+{1'b0,ROM_SIZE};
 wire [32:0] wram_end={1'b0,cmd_data}+{1'b0,WRAM_SIZE};
 wire rom_bounds=cmd_data[2:0]==0 && rom_end<={1'b0,DDR_LIMIT} && !(cmd_data<BS_END && rom_end>{1'b0,BS_BASE}) && (!wbase_set || !(cmd_data < wram_base+WRAM_SIZE && rom_end>{1'b0,wram_base}));
 wire wram_bounds=cmd_data[2:0]==0 && wram_end<={1'b0,DDR_LIMIT} && !(cmd_data<BS_END && wram_end>{1'b0,BS_BASE}) && (!rbase_set || !(cmd_data < rom_base+ROM_SIZE && wram_end>{1'b0,rom_base}));
 assign cmd_ready=!reset && !rsp_valid && !wait_pause;
 always @(posedge clk)begin
  if(reset)begin rsp_valid<=0;rsp_seq<=0;rsp_code<=0;rsp_data<=0;pause_req<=1;rom_base<=0;wram_base<=0;cache_invalidate<=0;fault<=0;rbase_set<=0;wbase_set<=0;rsize_set<=0;wsize_set<=0;wait_pause<=0;wait_seq<=0;plain_hirom<=0;meta_ok<=0;plain_lorom<=0;end
  else begin
   cache_invalidate<=0;
   if(core_fault)begin fault<=1;pause_req<=1;end
   if(rsp_valid && rsp_ready)rsp_valid<=0;
   if(wait_pause && (fault || core_fault || (core_stopped && memory_idle)))begin
    wait_pause<=0;rsp_valid<=1;rsp_seq<=wait_seq;rsp_code<=(fault || core_fault)?FAULT:OK;rsp_data<=0;
   end
   if(cmd_valid && cmd_ready)begin
    rsp_seq<=cmd_seq;rsp_code<=OK;rsp_data<=0;rsp_valid<=1;
    if(cmd_strb!=4'hf)rsp_code<=BAD_PARAM;
    else case(cmd_opcode)
     8'h01:case(cmd_addr)
      0:rsp_data<=32'h00010000; // endpoint revision, not physical ABI version
      1:rsp_data<=32'h00000007; // windows, run/pause, fault status
      2:rsp_data<=ROM_SIZE;3:rsp_data<=WRAM_SIZE;
      4:rsp_data<=rom_base;5:rsp_data<=wram_base;
      6:rsp_data<={28'b0,fault,core_stopped,memory_idle,pause_req};
      default:rsp_code<=BAD_PARAM;
     endcase
     8'h02:if(fault || core_fault)rsp_code<=FAULT;
       else if(!pause_req || !core_stopped || !memory_idle)rsp_code<=BAD_STATE;
       else if(cmd_addr==0 && rom_bounds)begin rom_base<=cmd_data;rbase_set<=1;cache_invalidate<=1;meta_ok<=0;end
       else if(cmd_addr==1 && wram_bounds)begin wram_base<=cmd_data;wbase_set<=1;meta_ok<=0;end
       else rsp_code<=BAD_PARAM;
     8'h03:if(fault || core_fault)rsp_code<=FAULT;
       else if(!pause_req || !core_stopped || !memory_idle)rsp_code<=BAD_STATE;
       else if(cmd_addr==0 && cmd_data==ROM_SIZE)begin rsize_set<=1;meta_ok<=0;end
       else if(cmd_addr==1 && cmd_data==WRAM_SIZE)begin wsize_set<=1;meta_ok<=0;end
       else rsp_code<=BAD_PARAM;
     // Experimental host-validated profile: address 0 = NTSC; data 0 =
     // plain LoROM, 1 = plain HiROM, 0x40 = CX4 LoROM.
     8'h30:if(fault || core_fault)rsp_code<=FAULT;
       else if(!pause_req || !core_stopped || !memory_idle)rsp_code<=BAD_STATE;
       else begin
        meta_ok<=0;
        if(cmd_addr==0 && (cmd_data==0 || cmd_data==32'h40 || (REQUIRE_META && cmd_data==1)) &&
           rbase_set && wbase_set && rsize_set && wsize_set)begin
         meta_ok<=1;
         plain_lorom<=cmd_data==0;
         plain_hirom<=cmd_data==1;
        end else rsp_code<=BAD_PARAM;
       end
     8'h31:if(fault || core_fault)rsp_code<=FAULT;
       else if(!pause_req || !core_stopped || !memory_idle)rsp_code<=BAD_STATE;
       else if(cmd_addr!=0 || cmd_data!=0)rsp_code<=BAD_PARAM;
       else meta_ok<=0;
     8'h0a:if(fault || core_fault)rsp_code<=FAULT;
       else if(!pause_req || !core_stopped || !memory_idle || !rbase_set || !wbase_set || !rsize_set || !wsize_set || (REQUIRE_META && !meta_ok))rsp_code<=BAD_STATE;
       else pause_req<=0;
     8'h0b:if(fault || core_fault)rsp_code<=FAULT;
       else if(pause_req && core_stopped && memory_idle)rsp_code<=OK;
       else begin pause_req<=1;wait_pause<=1;wait_seq<=cmd_seq;rsp_valid<=0;end
     default:rsp_code<=UNSUPPORTED;
    endcase
   end
  end
 end
endmodule
