// Experimental single-outstanding bundled-data CDC mailbox.
// Both resets MUST be asserted together, only after external traffic drains;
// independent mid-transaction reset is not supported. See README for timing
// constraints, timeout quarantine and reset sequencing.
module gb_mm2s_async_mailbox #(parameter integer TIMEOUT_CYCLES=100000)(
 input wire s_clk,s_reset,input wire s_cmd_valid,output wire s_cmd_ready,
 input wire [7:0] s_cmd_opcode,input wire [31:0] s_cmd_addr,s_cmd_data,input wire [3:0] s_cmd_strb,
 output reg s_rsp_valid,input wire s_rsp_ready,output reg [15:0] s_rsp_seq,
 output reg [7:0] s_rsp_code,output reg [31:0] s_rsp_data,
 output reg s_timeout,input wire s_timeout_clear,output wire s_busy,output reg s_fault,output wire s_dst_up,
 input wire d_clk,d_reset,output reg d_cmd_valid,input wire d_cmd_ready,
 output reg [15:0] d_cmd_seq,output reg [7:0] d_cmd_opcode,
 output reg [31:0] d_cmd_addr,d_cmd_data,output reg [3:0] d_cmd_strb,
 input wire d_rsp_valid,output wire d_rsp_ready,input wire [15:0] d_rsp_seq,
 input wire [7:0] d_rsp_code,input wire [31:0] d_rsp_data
);
 localparam integer TW=(TIMEOUT_CYCLES<=2)?1:$clog2(TIMEOUT_CYCLES+1);
`ifndef SYNTHESIS
 initial if(TIMEOUT_CYCLES<0) $fatal(1,"TIMEOUT_CYCLES must be nonnegative");
`endif
 localparam [1:0] D_IDLE=0,D_COMMAND=1,D_RESPONSE=2;
 reg [1:0] dst_state;
 reg [TW-1:0] timer;
 reg req_toggle,ack_seen,pending; reg [15:0] next_seq,request_seq;
 reg [7:0] request_opcode; reg [31:0] request_addr,request_data;reg [3:0] request_strb;
 reg ack_toggle,req_seen;reg [15:0] response_seq;reg [7:0] response_code;reg [31:0] response_data;
 // Capture the held bundled response in the source domain before comparing
 // its sequence. The destination must hold it until the next response.
 reg response_capture_pending;reg [15:0] captured_seq;
 reg [7:0] captured_code;reg [31:0] captured_data;
 (* ASYNC_REG="TRUE" *) reg [1:0] req_sync,ack_sync,d_up_sync;
 assign s_dst_up=d_up_sync[1];
 assign s_busy=pending;
 assign s_cmd_ready=!s_reset && d_up_sync[1] && !pending && !s_timeout && !s_fault;
 assign d_rsp_ready=!d_reset && (dst_state==D_RESPONSE);
 always @(posedge s_clk) begin
  if(s_reset) begin
   req_toggle<=0;ack_seen<=0;pending<=0;next_seq<=0;request_seq<=0;
   request_opcode<=0;request_addr<=0;request_data<=0;request_strb<=0;
   ack_sync<=0;d_up_sync<=0;s_rsp_valid<=0;s_rsp_seq<=0;s_rsp_code<=0;s_rsp_data<=0;
   s_timeout<=0;s_fault<=0;timer<=0;response_capture_pending<=0;
   captured_seq<=0;captured_code<=0;captured_data<=0;
  end else begin
   ack_sync<={ack_sync[0],ack_toggle};d_up_sync<={d_up_sync[0],!d_reset};
   if(s_timeout_clear && !pending) s_timeout<=0;
   if(s_cmd_valid && s_cmd_ready) begin
    request_seq<=next_seq;next_seq<=next_seq+1'b1;request_opcode<=s_cmd_opcode;
    request_addr<=s_cmd_addr;request_data<=s_cmd_data;request_strb<=s_cmd_strb;
    req_toggle<=~req_toggle;pending<=1;timer<=0;
   end
   if(pending && !s_rsp_valid && ack_sync[1]!=ack_seen) begin
    ack_seen<=ack_sync[1];response_capture_pending<=1;
    captured_seq<=response_seq;captured_code<=response_code;captured_data<=response_data;
   end else if(pending && !s_rsp_valid && response_capture_pending) begin
    response_capture_pending<=0;s_rsp_valid<=1;s_rsp_seq<=request_seq;s_rsp_data<=captured_data;
    s_rsp_code<=(captured_seq==request_seq) ? captured_code : 8'hfe;
    if(captured_seq!=request_seq) s_fault<=1;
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
