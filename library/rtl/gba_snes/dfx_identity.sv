`timescale 1ns/1ps
// Experimental isolated identity sideband. The static logic controls its own
// isolation independently; only this sideband reaches the isolated RM. Neither
// status traffic nor a matching ID proves image authenticity or AXI idleness.
// Configuration, reset/clock coordination, PCAP completion, epoch ownership
// and fail-safe power-on are external responsibilities, not implemented here.
module dfx_identity_rm #(parameter [31:0] CORE_ID=0,ABI_ID=0,parameter integer HB_DIV=8)(
 input wire clk,reset,input wire request,output reg ack,
 (* DONT_TOUCH="TRUE" *) output reg [31:0] core_id,abi_id,output reg heartbeat
);
 (* ASYNC_REG="TRUE" *) reg [1:0] req_sync;
 reg [31:0] heartbeat_count;
 always @(posedge clk) begin
  if(reset)begin req_sync<=0;ack<=0;core_id<=0;abi_id<=0;heartbeat<=0;heartbeat_count<=0;end
  else begin
   if(heartbeat_count>=HB_DIV-1)begin heartbeat_count<=0;heartbeat<=!heartbeat;end
   else heartbeat_count<=heartbeat_count+1'b1;
   req_sync<={req_sync[0],request};
   if(!req_sync[1])ack<=0;
   else begin core_id<=CORE_ID;abi_id<=ABI_ID;ack<=1;end
  end
 end
endmodule

module dfx_identity_static #(parameter integer TIMEOUT=1000,HB_TIMEOUT=1000)(
 input wire clk,reset,input wire isolated,configured,verify_request,invalidate,
 input wire [31:0] expected_id,expected_abi,
 input wire rm_ack,input wire [31:0] rm_id,rm_abi,input wire rm_heartbeat,
 output reg rm_request,output wire hold_isolation,output reg verified,fault,
 output reg [31:0] seen_id,seen_abi
);
 localparam IDLE=0,WAIT_LOW=1,WAIT_HIGH=2,SETTLE=3,VERIFIED=4,FAILED=5;
 reg [2:0] state;reg [31:0] timeout_count;reg [1:0] settle_count;
 reg [31:0] expected_id_latched,expected_abi_latched;
 (* ASYNC_REG="TRUE" *) reg [1:0] ack_sync;
 (* ASYNC_REG="TRUE" *) reg [1:0] heartbeat_sync;
 reg heartbeat_last;reg [31:0] heartbeat_timeout;
 (* ASYNC_REG="TRUE" *) reg [31:0] id_meta,id_sync,abi_meta,abi_sync;
 assign hold_isolation=!verified || fault || verify_request || invalidate;
 always @(posedge clk) begin
  if(reset)begin
   state<=IDLE;rm_request<=0;verified<=0;fault<=0;seen_id<=0;seen_abi<=0;
   ack_sync<=0;heartbeat_sync<=0;heartbeat_last<=0;heartbeat_timeout<=0;id_meta<=0;id_sync<=0;abi_meta<=0;abi_sync<=0;
   timeout_count<=0;settle_count<=0;expected_id_latched<=0;expected_abi_latched<=0;
  end else begin
   ack_sync<={ack_sync[0],rm_ack};heartbeat_sync<={heartbeat_sync[0],rm_heartbeat};id_meta<=rm_id;id_sync<=id_meta;abi_meta<=rm_abi;abi_sync<=abi_meta;
   case(state)
    IDLE: if(invalidate)begin
       verified<=0;rm_request<=0;
       if(!isolated || verify_request)begin fault<=1;state<=FAILED;end
      end
     else if(verified && !configured)begin verified<=0;fault<=1;state<=FAILED;end
     else if(verify_request)begin
      verified<=0;rm_request<=0;timeout_count<=0;settle_count<=0;
      expected_id_latched<=expected_id;expected_abi_latched<=expected_abi;
      if(!isolated || !configured || TIMEOUT<1 || HB_TIMEOUT<1)begin fault<=1;state<=FAILED;end
      else state<=WAIT_LOW;
     end
    WAIT_LOW,WAIT_HIGH,SETTLE: begin
     if(!verify_request || invalidate || !isolated || !configured || timeout_count>=TIMEOUT-1)begin
      fault<=1;verified<=0;rm_request<=0;state<=FAILED;
     end else begin
      timeout_count<=timeout_count+1'b1;
      case(state)
       // Fill the ack synchronizer before considering a low to be fresh;
       // reset coordination and a fully retired previous request remain required.
       WAIT_LOW: if(settle_count!=2)settle_count<=settle_count+1'b1;
                 else if(!ack_sync[1])begin rm_request<=1;state<=WAIT_HIGH;end
       WAIT_HIGH: if(ack_sync[1])begin settle_count<=0;state<=SETTLE;end
       SETTLE: if(!ack_sync[1])begin fault<=1;rm_request<=0;state<=FAILED;end
               else if(settle_count!=2)settle_count<=settle_count+1'b1;
               else begin
                seen_id<=id_sync;seen_abi<=abi_sync;
                if(id_sync==expected_id_latched && abi_sync==expected_abi_latched)begin verified<=1;state<=VERIFIED;end
                else begin fault<=1;rm_request<=0;state<=FAILED;end
               end
       default: begin fault<=1;state<=FAILED;end
      endcase
     end
    end
    VERIFIED: if(invalidate || (verify_request && (!isolated || !configured)))begin fault<=1;verified<=0;rm_request<=0;state<=FAILED;end
              else if(!verify_request)begin rm_request<=0;state<=IDLE;end
    default: begin fault<=1;verified<=0;rm_request<=0;state<=FAILED;end
   endcase
   // Detect a missing heartbeat while verified, including normal gameplay.
   // The chosen divisor/timeout must be proven against actual clock ranges.
   heartbeat_last<=heartbeat_sync[1];
   if(!verified || heartbeat_sync[1]!=heartbeat_last)heartbeat_timeout<=0;
   else if(heartbeat_timeout>=HB_TIMEOUT-1)begin
    fault<=1;verified<=0;rm_request<=0;state<=FAILED;
   end else heartbeat_timeout<=heartbeat_timeout+1'b1;
  end
 end
endmodule
