`timescale 1ns/1ps
// Candidate-local copy. Host mailbox commands are the software control plane
// used to identify and configure the core while the run controller holds it.
module gba_button_arbiter(
 input wire clk,reset,input wire control_hold,output wire control_idle,input wire [15:0] buttons_p1,
 input wire host_valid,output wire host_ready,input wire [7:0] host_opcode,input wire [31:0] host_addr,host_data,input wire [3:0] host_strb,
 output wire host_rsp_valid,input wire host_rsp_ready,output wire [15:0] host_rsp_seq,output wire [7:0] host_rsp_code,output wire [31:0] host_rsp_data,
 output wire core_valid,input wire core_ready,output wire [7:0] core_opcode,output wire [31:0] core_addr,core_data,output wire [3:0] core_strb,
 input wire core_rsp_valid,output wire core_rsp_ready,input wire [15:0] core_rsp_seq,input wire [7:0] core_rsp_code,input wire [31:0] core_rsp_data,
 output reg button_fault
);
 localparam [2:0] IDLE=0,BTN_SEND=1,BTN_WAIT=2,HOST_SEND=3,HOST_WAIT=4;
 reg [2:0] state;reg [9:0] applied,sent;reg applied_valid;
 reg [7:0] saved_opcode;reg [31:0] saved_addr,saved_data;reg [3:0] saved_strb;
 wire [9:0] mapped_buttons={buttons_p1[10],buttons_p1[11],buttons_p1[7:2],buttons_p1[0],buttons_p1[8]};
 wire button_dirty=!applied_valid || applied!=mapped_buttons;
 assign control_idle=(state==IDLE) && !core_rsp_valid;
 assign host_ready=!reset && state==IDLE;
 assign core_valid=!reset && (state==HOST_SEND || state==BTN_SEND);
 assign core_opcode=(state==BTN_SEND) ? 8'h13 : saved_opcode;
 assign core_addr=(state==BTN_SEND) ? 32'b0 : saved_addr;
 assign core_data=(state==BTN_SEND) ? {22'b0,sent} : saved_data;
 assign core_strb=(state==BTN_SEND) ? 4'hf : saved_strb;
 assign host_rsp_valid=!reset && state==HOST_WAIT && core_rsp_valid;
 assign host_rsp_seq=core_rsp_seq;assign host_rsp_code=core_rsp_code;assign host_rsp_data=core_rsp_data;
 assign core_rsp_ready=!reset && ((state==BTN_WAIT) || (state==HOST_WAIT && host_rsp_ready));
 always @(posedge clk) begin
  if(reset)begin state<=IDLE;applied<=0;sent<=0;applied_valid<=0;button_fault<=0;end
  else case(state)
   IDLE: if(host_valid && host_ready)begin
     saved_opcode<=host_opcode;saved_addr<=host_addr;saved_data<=host_data;saved_strb<=host_strb;
     if(host_opcode==8'h13)applied_valid<=0;
     state<=HOST_SEND;
    end else if(!control_hold && !host_valid && button_dirty && !button_fault)begin sent<=mapped_buttons;state<=BTN_SEND;end
   BTN_SEND: if(core_valid && core_ready)state<=BTN_WAIT;
   BTN_WAIT: if(core_rsp_valid && core_rsp_ready)begin
     if(core_rsp_code!=0)begin button_fault<=1;applied_valid<=0;end
     else begin applied<=sent;applied_valid<=1;end
     state<=IDLE;
    end
   HOST_SEND: if(core_valid && core_ready)state<=HOST_WAIT;
   HOST_WAIT: if(core_rsp_valid && core_rsp_ready)state<=IDLE;
   default:begin state<=IDLE;applied_valid<=0;button_fault<=1;end
  endcase
 end
endmodule
