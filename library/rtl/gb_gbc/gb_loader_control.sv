`timescale 1ns/1ps
// Core-clock command endpoint; commands must cross from PS through an ordered
// mailbox. Capture safety inputs must be synchronized in this clock domain.
// Timeout locks this endpoint in quiesce; it never resets an undrained core.
module gb_loader_control #(parameter TIMEOUT=2000000)(
 input wire clk,reset,
 input wire cmd_valid,output wire cmd_ready,input wire [7:0] cmd_op,
 input wire [24:0] cmd_addr,input wire [15:0] cmd_data,
 output reg rsp_valid,input wire rsp_ready,output reg [7:0] rsp_code,
 output reg core_reset,quiesce,download,boot_wr,cart_wr,
 output reg [24:0] download_addr,output reg [15:0] download_data,
 input wire cart_commit,cart_wait,cart_ready,core_idle,video_drained,capture_ready,
 output reg fault,output reg rom_cfg_valid,output reg [24:0] rom_cfg_size,
 input wire rom_cfg_ready,rom_cfg_ok
);
 localparam BEGIN_OP=1,WORD_OP=2,END_OP=3,START_OP=4,QUIESCE_OP=5,BOOT_OP=6;
 localparam IDLE=0,WAIT_COMMIT=1,WAIT_READY=2,WAIT_END=3,WAIT_DRAIN=4,WAIT_CFG=5;
 localparam integer TW=(TIMEOUT<2)?1:$clog2(TIMEOUT+1);
 reg [2:0] state;reg [TW-1:0] timer;reg [24:0] count,image_size;reg image_ready;
 assign cmd_ready=(state==IDLE)&&!rsp_valid&&!fault;
 task reply(input [7:0] code);begin rsp_code<=code;rsp_valid<=1;state<=IDLE;timer<=0;end endtask
 always @(posedge clk)begin
  if(reset)begin state<=IDLE;timer<=0;count<=0;image_size<=0;image_ready<=0;rom_cfg_valid<=0;rom_cfg_size<=0;rsp_valid<=0;rsp_code<=0;
   core_reset<=1;quiesce<=0;download<=0;boot_wr<=0;cart_wr<=0;download_addr<=0;download_data<=0;fault<=0;end
  else begin
   boot_wr<=0;cart_wr<=0;
   if(rsp_valid&&rsp_ready)rsp_valid<=0;
   if(state!=IDLE)begin
    if(timer==TIMEOUT-1)begin fault<=1;download<=0;rom_cfg_valid<=0;quiesce<=1;image_ready<=0;reply(8'h80);end
    else timer<=timer+1'b1;
   end
   if(!(state!=IDLE && timer==TIMEOUT-1)) case(state)
    IDLE:if(cmd_valid&&cmd_ready)case(cmd_op)
`ifdef AX7020_GB_CART_RAM
     8'd7, // BEGIN with local RAM. Legacy bitstreams reject this opcode.
`endif
     BEGIN_OP:if(!core_reset||quiesce||download || (cmd_addr!=0 && (cmd_addr<25'd32768 || cmd_addr>25'd2097152 || (cmd_addr & (cmd_addr-1))!=0)))reply(1);else begin count<=0;image_size<=(cmd_addr==0 ? 25'd32768 : cmd_addr);rom_cfg_size<=(cmd_addr==0 ? 25'd32768 : cmd_addr);rom_cfg_valid<=1;image_ready<=0;state<=WAIT_CFG;timer<=0;end
     WORD_OP:if(!core_reset||!download||count>=image_size||cmd_addr!=count)reply(1);
      else begin download_addr<=cmd_addr;download_data<=cmd_data;cart_wr<=1;state<=WAIT_COMMIT;timer<=0;end
     END_OP:if(!core_reset||!download||count!=image_size)reply(1);
      else begin download<=0;state<=WAIT_END;timer<=0;end
     START_OP:if(!core_reset||download||!image_ready||!capture_ready||!rom_cfg_ok)reply(1);
      else begin core_reset<=0;reply(0);end
     QUIESCE_OP:if(core_reset)reply(0);else begin quiesce<=1;state<=WAIT_DRAIN;timer<=0;end
     BOOT_OP:if(!core_reset||download||cmd_addr>25'hffe||cmd_addr[0])reply(1);
      else begin download_addr<=cmd_addr;download_data<=cmd_data;boot_wr<=1;reply(0);end
     default:reply(1);
    endcase
    WAIT_CFG:if(rom_cfg_ready)begin rom_cfg_valid<=0;download<=1;reply(0);end
    WAIT_COMMIT:if(cart_commit)begin state<=WAIT_READY;timer<=0;end
    WAIT_READY:if(!cart_wait)begin count<=count+2;reply(0);end
    WAIT_END:if(cart_ready)begin image_ready<=1;reply(0);end
    WAIT_DRAIN:if(core_idle && video_drained)begin core_reset<=1;quiesce<=0;image_ready<=0;reply(0);end
    default:begin fault<=1;quiesce<=1;reply(8'h80);end
   endcase
  end
 end
endmodule
