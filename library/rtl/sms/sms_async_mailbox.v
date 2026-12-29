// Experimental single-outstanding bundled-data CDC mailbox.
// Both resets MUST be asserted together, only after external traffic drains;
// independent mid-transaction reset is not supported. See README for timing
// constraints, timeout quarantine and reset sequencing.
module dfx_async_mailbox #(parameter integer TIMEOUT_CYCLES=100000)(
 input wire s_clk,s_reset,input wire s_cmd_valid,output wire s_cmd_ready,
 input wire [7:0] s_cmd_opcode,input wire [31:0] s_cmd_addr,s_cmd_data,input wire [3:0] s_cmd_strb,
 output reg s_rsp_valid,input wire s_rsp_ready,output reg [15:0] s_rsp_seq,
 output reg [7:0] s_rsp_code,output reg [31:0] s_rsp_data,
 output reg s_timeout,input wire s_timeout_clear,output wire s_busy,output reg s_fault,
 input wire d_clk,d_reset,output reg d_cmd_valid,input wire d_cmd_ready,
 output reg [15:0] d_cmd_seq,output reg [7:0] d_cmd_opcode,
 output reg [31:0] d_cmd_addr,d_cmd_data,output reg [3:0] d_cmd_strb,
 input wire d_rsp_valid,output wire d_rsp_ready,input wire [15:0] d_rsp_seq,
 input wire [7:0] d_rsp_code,input wire [31:0] d_rsp_data
);
 function integer sms_log2;
   input integer count;
   begin
     sms_log2=0;
     count=count-1;
     while (count>0) begin count=count>>1; sms_log2=sms_log2+1; end
   end
 endfunction
 localparam integer TW=(TIMEOUT_CYCLES<=2)?1:sms_log2(TIMEOUT_CYCLES+1);
`ifndef SYNTHESIS
 initial if(TIMEOUT_CYCLES<0) begin $display("TIMEOUT_CYCLES must be nonnegative"); $finish; end
`endif
 localparam [1:0] D_IDLE=0,D_COMMAND=1,D_RESPONSE=2;
 reg [1:0] dst_state;
 reg [TW-1:0] timer;
 reg req_toggle,ack_seen,pending; reg [15:0] next_seq,request_seq;
 reg [7:0] request_opcode; reg [31:0] request_addr,request_data;reg [3:0] request_strb;
 reg ack_toggle,req_seen;reg [15:0] response_seq;reg [7:0] response_code;reg [31:0] response_data;
 // Capture the held response bundle in the source domain before comparing
 // sequence numbers. The response is held until a subsequent transaction;
 // explicit datapath-only bounds are required for this bundled-data crossing.
 reg response_captured;
 reg [15:0] response_seq_capture;
 reg [7:0] response_code_capture;
 reg [31:0] response_data_capture;
 (* ASYNC_REG="TRUE" *) reg [1:0] req_sync,ack_sync,d_up_sync;
 assign s_busy=pending;
 assign s_cmd_ready=!s_reset && d_up_sync[1] && !pending && !s_timeout && !s_fault;
 assign d_rsp_ready=!d_reset && (dst_state==D_RESPONSE);
 always @(posedge s_clk) begin
  if(s_reset) begin
   req_toggle<=0;ack_seen<=0;pending<=0;next_seq<=0;request_seq<=0;
   request_opcode<=0;request_addr<=0;request_data<=0;request_strb<=0;
   ack_sync<=0;d_up_sync<=0;s_rsp_valid<=0;s_rsp_seq<=0;s_rsp_code<=0;s_rsp_data<=0;
   s_timeout<=0;s_fault<=0;timer<=0;response_captured<=0;
   response_seq_capture<=0;response_code_capture<=0;response_data_capture<=0;
  end else begin
   ack_sync<={ack_sync[0],ack_toggle};d_up_sync<={d_up_sync[0],!d_reset};
   if(s_timeout_clear && !pending) s_timeout<=0;
   if(s_cmd_valid && s_cmd_ready) begin
    request_seq<=next_seq;next_seq<=next_seq+1'b1;request_opcode<=s_cmd_opcode;
    request_addr<=s_cmd_addr;request_data<=s_cmd_data;request_strb<=s_cmd_strb;
    req_toggle<=~req_toggle;pending<=1;timer<=0;
   end
   if(pending && !s_rsp_valid && !response_captured && ack_sync[1]!=ack_seen) begin
    ack_seen<=ack_sync[1];response_seq_capture<=response_seq;
    response_code_capture<=response_code;response_data_capture<=response_data;
    response_captured<=1;
   end else if(pending && !s_rsp_valid && response_captured) begin
    response_captured<=0;s_rsp_valid<=1;s_rsp_seq<=request_seq;s_rsp_data<=response_data_capture;
    s_rsp_code<=(response_seq_capture==request_seq) ? response_code_capture : 8'hfe;
    if(response_seq_capture!=request_seq) s_fault<=1;
   end else if(TIMEOUT_CYCLES>0 && pending && !s_rsp_valid && !s_timeout) begin
    if(timer==TIMEOUT_CYCLES-1) s_timeout<=1;else timer<=timer+1'b1;
   end
   if(s_rsp_valid && s_rsp_ready) begin s_rsp_valid<=0;pending<=0;end
  end
 end
 always @(posedge d_clk) begin
  if(d_reset) begin
   req_sync<=0;req_seen<=0;ack_toggle<=0;dst_state<=D_IDLE;d_cmd_valid<=0;
   d_cmd_seq<=0;d_cmd_opcode<=0;d_cmd_addr<=0;d_cmd_data<=0;d_cmd_strb<=0;
   response_seq<=0;response_code<=0;response_data<=0;
  end else begin
   req_sync<={req_sync[0],req_toggle};
   case(dst_state)
    D_IDLE: if(req_sync[1]!=req_seen) begin
      req_seen<=req_sync[1];d_cmd_seq<=request_seq;d_cmd_opcode<=request_opcode;
      d_cmd_addr<=request_addr;d_cmd_data<=request_data;d_cmd_strb<=request_strb;
      d_cmd_valid<=1;dst_state<=D_COMMAND;
    end
    D_COMMAND: if(d_cmd_valid && d_cmd_ready) begin d_cmd_valid<=0;dst_state<=D_RESPONSE;end
    D_RESPONSE: if(d_rsp_valid && d_rsp_ready) begin
      response_seq<=d_rsp_seq;response_code<=d_rsp_code;response_data<=d_rsp_data;
      ack_toggle<=req_seen;dst_state<=D_IDLE;
    end
    default: begin d_cmd_valid<=0;dst_state<=D_IDLE;end
   endcase
  end
 end
endmodule
