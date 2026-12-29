`timescale 1ns/1ps
// Experimental mailbox + BSRAM host transaction facade. Host owns reserved
// DDR only while host_active. Actual cache maintenance and durable file I/O
// occur outside this module. Both clocks and all status inputs synchronous.
module snes_mailbox_save_control #(parameter REQUIRE_META=0)(
 input wire clk,reset,input wire cmd_valid,output wire cmd_ready,input wire [15:0] cmd_seq,input wire [7:0] cmd_opcode,input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output wire rsp_valid,input wire rsp_ready,output wire [15:0] rsp_seq,output wire [7:0] rsp_code,output wire [31:0] rsp_data,
 output wire pause_req,input wire core_stopped,memory_idle,core_fault,
 output wire [31:0] rom_base,wram_base,output wire cache_invalidate,output wire fault,output wire plain_lorom,output wire plain_hirom,
 output reg save_start,restore_start,finish_valid,finish_ok,coherent_done,
 input wire bs_command_ready,bs_freeze,bs_host_active,bs_host_restore,bs_finish_ready,bs_initialized,bs_dirty,bs_fault,bs_restore_failed
);
 localparam [7:0] OK=0,BAD_PARAM=2,BAD_STATE=3,FAULT=4,IO_FAILED=5;
 localparam IDLE=0,WAIT_HOST=1,WAIT_FINISH=2,OBSERVE=3,RESPONSE=4;
 reg [2:0] state;reg [15:0] seq_hold;reg [7:0] code_hold;reg [31:0] data_hold;reg finish_success;
 wire pv,pr,ev,er;wire [15:0] es;wire [7:0] ec;wire [31:0] ed;
 wire is_local=cmd_opcode==8'h09 || cmd_opcode==8'h20 || cmd_opcode==8'h21 || cmd_opcode==8'h22 || (cmd_opcode==8'h01 && cmd_addr==1) || ((bs_freeze || bs_host_active || bs_fault || !bs_initialized) && cmd_opcode==8'h0a) || ((bs_freeze || bs_host_active || bs_fault) && (cmd_opcode==8'h02 || cmd_opcode==8'h03));
 assign pv=cmd_valid && state==IDLE && !is_local;
 assign cmd_ready=state==IDLE && (is_local ? !ev : pr);
 assign rsp_valid=(state==RESPONSE) || (state==IDLE && ev);
 assign rsp_seq=state==RESPONSE ? seq_hold : es;assign rsp_code=state==RESPONSE ? code_hold : ec;assign rsp_data=state==RESPONSE ? data_hold : ed;
 assign er=(state==IDLE) && rsp_ready;
 snes_mailbox_control #(.REQUIRE_META(REQUIRE_META)) base(.clk(clk),.reset(reset),.cmd_valid(pv),.cmd_ready(pr),.cmd_seq(cmd_seq),.cmd_opcode(cmd_opcode),.cmd_addr(cmd_addr),.cmd_data(cmd_data),.cmd_strb(cmd_strb),.rsp_valid(ev),.rsp_ready(er),.rsp_seq(es),.rsp_code(ec),.rsp_data(ed),.pause_req(pause_req),.core_stopped(core_stopped),.memory_idle(memory_idle),.core_fault(core_fault || bs_fault),.rom_base(rom_base),.wram_base(wram_base),.cache_invalidate(cache_invalidate),.fault(fault),.plain_hirom(plain_hirom),.plain_lorom(plain_lorom));
 always @(posedge clk)begin
  if(reset)begin state<=IDLE;seq_hold<=0;code_hold<=0;data_hold<=0;finish_success<=0;save_start<=0;restore_start<=0;finish_valid<=0;finish_ok<=0;coherent_done<=0;end
  else begin
   save_start<=0;restore_start<=0;finish_valid<=0;finish_ok<=0;coherent_done<=0;
   case(state)
    IDLE:if(cmd_valid && cmd_ready && is_local)begin
     seq_hold<=cmd_seq;code_hold<=OK;data_hold<=0;state<=RESPONSE;
     if(cmd_strb!=4'hf)code_hold<=BAD_PARAM;
     else case(cmd_opcode)
      8'h01:data_hold<=32'hf; // previous capabilities + host save protocol
      8'h09:data_hold<={25'b0,bs_fault,bs_restore_failed,bs_host_restore,bs_host_active,bs_dirty,bs_initialized,bs_freeze};
      8'h20,8'h21:begin
       if(cmd_addr!=0 || cmd_data!=0)code_hold<=BAD_PARAM;
       else if(bs_fault || fault || core_fault)code_hold<=FAULT;
       else if(!pause_req || !core_stopped || !memory_idle || bs_host_active || bs_freeze || !bs_command_ready || (cmd_opcode==8'h20 && !bs_initialized))code_hold<=BAD_STATE;
       else begin save_start<=cmd_opcode==8'h20;restore_start<=cmd_opcode==8'h21;state<=WAIT_HOST;end
      end
      8'h22:begin
       if(cmd_addr!=0 || (cmd_data!=0 && cmd_data!=3))code_hold<=BAD_PARAM;
       else if(!pause_req || !core_stopped || !memory_idle || !bs_host_active || !bs_finish_ready)code_hold<=BAD_STATE;
       else begin finish_valid<=1;finish_ok<=cmd_data[0];coherent_done<=cmd_data[1];finish_success<=cmd_data==3;state<=WAIT_FINISH;end
      end
      default:code_hold<=BAD_STATE;
     endcase
    end
    WAIT_HOST:if(bs_fault || fault || core_fault)begin code_hold<=FAULT;state<=RESPONSE;end
              else if(bs_host_active)begin data_hold<=32'h12000000;state<=RESPONSE;end
    WAIT_FINISH:state<=OBSERVE;
    OBSERVE:if(bs_fault || fault || core_fault)begin code_hold<=FAULT;state<=RESPONSE;end
            else if(!bs_host_active)begin code_hold<=(!finish_success || bs_dirty)?IO_FAILED:OK;state<=RESPONSE;end
            else if(bs_restore_failed)begin code_hold<=IO_FAILED;state<=RESPONSE;end
    RESPONSE:if(rsp_ready)state<=IDLE;
    default:begin code_hold<=FAULT;state<=RESPONSE;end
   endcase
  end
 end
endmodule
