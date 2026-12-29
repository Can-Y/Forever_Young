`timescale 1ns/1ps
// Experimental same-clock BSRAM control. Data lives in reserved PS DDR.
// Host must isolate this region, complete cache maintenance and validate the
// full image/durable file transaction before reporting success. Reset only
// after outstanding requests and AXI are drained with the core held reset.
module snes_bsram_ddr_control #(
 parameter [31:0] BSRAM_BASE=32'h12000000
)(
 input wire clk,reset,
 input wire cart_valid,cart_write,input wire [19:0] cart_addr,input wire [7:0] cart_wdata,
 output wire cart_ready,output wire cart_rsp_valid,input wire cart_rsp_ready,output reg [7:0] cart_rdata,output reg cart_error,
 output wire mem_valid,input wire mem_ready,output reg mem_write,output reg [17:0] mem_addr,output reg [7:0] mem_wdata,
 input wire mem_rsp_valid,output wire mem_rsp_ready,input wire [7:0] mem_rdata,input wire mem_error,
 input wire save_start,restore_start,recover_start,output wire command_ready,
 output wire freeze_req,input wire core_quiesced,memory_quiet,
 output wire host_active,output wire host_restore,host_recover,output wire [31:0] host_base,
 input wire finish_valid,finish_ok,coherent_done,output wire finish_ready,
 output reg initialized,dirty,fault,restore_failed,output wire config_valid
);
 localparam M_IDLE=0,M_ISSUE=1,M_WAIT=2,M_RESP=3;
 localparam H_IDLE=0,H_FREEZE=1,H_SAVE=2,H_RESTORE=3,H_RECOVER=4;
 reg [1:0] mstate;reg [2:0] hstate,next_host;reg tainted,coherence_seen_low;
 wire command_any=save_start || restore_start || recover_start;
 wire command_one=(save_start && !restore_start && !recover_start) ||
                  (!save_start && restore_start && !recover_start) ||
                  (!save_start && !restore_start && recover_start);
 assign config_valid=(BSRAM_BASE[17:0]==0) && (BSRAM_BASE<=32'hfffc0000);
 assign host_base=BSRAM_BASE;
 assign cart_ready=config_valid && initialized && !fault && hstate==H_IDLE && !command_any && mstate==M_IDLE;
 assign cart_rsp_valid=mstate==M_RESP;
 assign mem_valid=mstate==M_ISSUE;
 assign mem_rsp_ready=mstate==M_WAIT;
 assign command_ready=config_valid && hstate==H_IDLE && !fault;
 assign freeze_req=hstate!=H_IDLE || fault || !config_valid;
 assign host_active=(hstate==H_SAVE || hstate==H_RESTORE || hstate==H_RECOVER);
 assign host_restore=hstate==H_RESTORE;
 assign host_recover=hstate==H_RECOVER;
 assign finish_ready=host_active && memory_quiet && mstate==M_IDLE;
 always @(posedge clk)begin
  if(reset)begin
   mstate<=M_IDLE;hstate<=H_IDLE;next_host<=H_IDLE;tainted<=0;coherence_seen_low<=0;
   initialized<=0;dirty<=1;fault<=0;restore_failed<=0;
   mem_write<=0;mem_addr<=0;mem_wdata<=0;cart_rdata<=0;cart_error<=0;
  end else begin
   if(cart_valid && cart_ready)begin
    mem_write<=cart_write;mem_addr<=cart_addr[17:0];mem_wdata<=cart_wdata;cart_error<=0;
    if(cart_write)dirty<=1;
    if(cart_addr[19:18]!=0)begin cart_error<=1;cart_rdata<=0;mstate<=M_RESP;end
    else mstate<=M_ISSUE;
   end
   if(mstate==M_ISSUE && mem_ready)mstate<=M_WAIT;
   if(mstate==M_WAIT && mem_rsp_valid)begin
    cart_rdata<=mem_rdata;cart_error<=mem_error;mstate<=M_RESP;
    if(mem_error)begin fault<=1;dirty<=1;end
   end
   if(mstate==M_RESP && cart_rsp_ready)mstate<=M_IDLE;
   if(command_ready && command_one && (initialized || !save_start))begin
    next_host<=save_start ? H_SAVE : restore_start ? H_RESTORE : H_RECOVER;
    hstate<=H_FREEZE;tainted<=0;coherence_seen_low<=0;restore_failed<=0;
   end
   if(hstate==H_FREEZE && core_quiesced && memory_quiet && mstate==M_IDLE && !cart_valid)hstate<=next_host;
   if(host_active && (!core_quiesced || cart_valid))begin tainted<=1;dirty<=1;end
   if(host_active && !coherent_done)coherence_seen_low<=1;
   if(finish_valid && finish_ready)begin
    if(hstate==H_SAVE)begin
     if(finish_ok && coherent_done && coherence_seen_low && !tainted && core_quiesced && !cart_valid)dirty<=0;
     hstate<=H_IDLE;
    end else if(hstate==H_RESTORE || hstate==H_RECOVER)begin
     if(finish_ok && coherent_done && coherence_seen_low && !tainted && core_quiesced && !cart_valid)begin
      initialized<=1;dirty<=hstate==H_RECOVER;restore_failed<=0;hstate<=H_IDLE;
     end else begin initialized<=0;dirty<=1;restore_failed<=1;tainted<=0;coherence_seen_low<=0;end
    end
   end
  end
 end
endmodule
