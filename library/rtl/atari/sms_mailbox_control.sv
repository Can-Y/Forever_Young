`timescale 1ns/1ps
// Core-clock command endpoint. Source side owns timeout and quarantine; this
// endpoint never releases the console when halt/drain is not acknowledged.
module sms_mailbox_control(
 input wire clk,reset,input wire cmd_valid,output wire cmd_ready,
 input wire [15:0] cmd_seq,input wire [7:0] cmd_opcode,
 input wire [31:0] cmd_addr,cmd_data,input wire [3:0] cmd_strb,
 output reg rsp_valid,input wire rsp_ready,output reg [15:0] rsp_seq,
 output reg [7:0] rsp_code,output reg [31:0] rsp_data,
 input wire halted,wram_ready,cache_fault,video_fault,fatal_fault,invalidate_ready,
 output reg halt_req,rom_loaded,capture_enable,invalidate,
 output reg [31:0] rom_base,output reg [23:0] rom_mask,output reg [1:0] cart_mode,
 output wire nv_valid,output reg nv_write,nv_resp_ready,nv_saved,
 output reg [14:0] nv_addr,output reg [7:0] nv_data,
 input wire nv_ready,nv_resp_valid,nv_dirty,input wire [7:0] nv_resp_data
);
 localparam IDLE=0,WAIT_HALT=1,WAIT_INV=2,NV_REQ=3,NV_RSP=4,RESPONSE=5;
 // SET_ROM data[25:24] selects SMS (0), Game Gear (1) or SG-1000 (2).
 // Only the low 24 bits participate in the mask and DDR range checks.
 wire [23:0] requested_mask=cmd_data[23:0];
 wire [31:0] mask32={8'b0,requested_mask};
 reg [2:0] state;reg [15:0] seq;reg [7:0] result;reg [31:0] payload;reg cache_clean,nv_valid_reg;
 assign nv_valid=nv_valid_reg && !fatal_fault;
 assign cmd_ready=state==IDLE && !reset;
 always @(posedge clk)begin
  if(reset)begin
   state<=IDLE;seq<=0;result<=0;payload<=0;rsp_valid<=0;rsp_seq<=0;rsp_code<=0;rsp_data<=0;
   halt_req<=1;rom_loaded<=0;capture_enable<=0;invalidate<=0;rom_base<=0;rom_mask<=0;cart_mode<=0;cache_clean<=0;
   nv_valid_reg<=0;nv_write<=0;nv_resp_ready<=0;nv_saved<=0;nv_addr<=0;nv_data<=0;
  end else begin
   nv_saved<=0;
   if(fatal_fault)begin halt_req<=1;capture_enable<=0;end
   case(state)
    IDLE:if(cmd_valid && cmd_ready)begin
     seq<=cmd_seq;result<=0;payload<=0;
     case(cmd_opcode)
      8'h01:begin payload<={25'b0,fatal_fault,video_fault,cache_fault,nv_dirty,wram_ready,rom_loaded,halted};state<=RESPONSE;end
      8'h02:begin halt_req<=1;capture_enable<=0;state<=WAIT_HALT;end
      8'h03:if(halted && !fatal_fault && cmd_strb==4'hf && cmd_addr[2:0]==0 &&
                cmd_data[31:26]==0 && cmd_addr==32'h08000000 &&
                ((cmd_data[25:24]==0 && requested_mask>=2047 && requested_mask<=32767) ||
                 (cmd_data[25:24]==1 && requested_mask==32767) ||
                 (cmd_data[25:24]==2 && (requested_mask==65535 || requested_mask==131071))) &&
                (mask32 & (mask32+1))==0 && ({1'b0,cmd_addr}+{1'b0,mask32})<=33'h0ffffffff)begin
        rom_base<=cmd_addr;rom_mask<=requested_mask;cart_mode<=cmd_data[25:24];
        rom_loaded<=0;cache_clean<=0;state<=RESPONSE;
       end
             else begin result<=1;state<=RESPONSE;end
      8'h04:if(halted && rom_mask!=0 && !fatal_fault && !cache_fault && !video_fault)begin invalidate<=1;state<=WAIT_INV;end
             else begin result<=1;state<=RESPONSE;end
      8'h05:if(halted && wram_ready && !fatal_fault && !cache_fault && !video_fault && !invalidate && cache_clean && rom_mask!=0)begin rom_loaded<=1;capture_enable<=1;halt_req<=0;state<=RESPONSE;end
             else begin result<=1;state<=RESPONSE;end
      8'h7e:begin payload<=32'h524f4d31;state<=RESPONSE;end
      default:begin result<=2;state<=RESPONSE;end
     endcase
    end
    WAIT_HALT:if(halted)state<=RESPONSE;
    WAIT_INV:if(!halted || fatal_fault || cache_fault || video_fault)begin
       invalidate<=0;cache_clean<=0;result<=1;state<=RESPONSE;
      end else if(invalidate_ready)begin invalidate<=0;cache_clean<=1;state<=RESPONSE;end
    NV_REQ:if(fatal_fault)begin nv_valid_reg<=0;result<=1;state<=RESPONSE;end
           else if(nv_valid && nv_ready)begin nv_valid_reg<=0;nv_resp_ready<=1;state<=NV_RSP;end
    NV_RSP:if(nv_resp_valid && nv_resp_ready)begin nv_resp_ready<=0;payload<={24'b0,nv_resp_data};if(fatal_fault)result<=1;state<=RESPONSE;end
    RESPONSE:if(!rsp_valid)begin rsp_valid<=1;rsp_seq<=seq;rsp_code<=result;rsp_data<=payload;end
             else if(rsp_ready)begin rsp_valid<=0;state<=IDLE;end
    default:begin halt_req<=1;capture_enable<=0;rom_loaded<=0;state<=IDLE;end
   endcase
  end
 end
endmodule
