// Single-outstanding cart transaction adapter. The caller issues req_start
// once at a safe CPU phase and holds the CPU until cpu_hold is low. A command
// is transferred only on cmd_valid && cmd_ready; its completion is consumed
// only on response_valid && response_ready. result_take must coincide with the
// first resumed CPU enable. On an error cpu_hold stays asserted until the
// supervisor consumes the error and performs a controlled recovery. The caller
// must ensure reset/DFX occurs only after the AXI adapter drains.
module gb_cart_transaction_bridge(
 input wire clk,reset,output wire quiescent,
 input wire req_start,req_write,input wire [31:0] req_addr,input wire [7:0] req_data,
 output wire cpu_hold,output wire result_valid,output reg [7:0] result_data,
 output reg result_error,input wire result_take,
 output wire cmd_valid,input wire cmd_ready,output reg cmd_write,
 output reg [31:0] cmd_addr,output reg [7:0] cmd_data,
 input wire response_valid,output wire response_ready,
 input wire [7:0] response_data,input wire response_error
);
 localparam IDLE=2'd0, SEND=2'd1, WAIT_RESPONSE=2'd2, RESULT=2'd3;
 reg [1:0] state=IDLE;
 reg start_q=0;
 wire start_edge=req_start && !start_q;
 assign cpu_hold = (state==SEND) || (state==WAIT_RESPONSE) || ((state==RESULT) && result_error) || ((state==IDLE) && start_edge);
 assign quiescent = (state==IDLE) && !req_start;
 assign cmd_valid = state==SEND;
 assign response_ready = (state==WAIT_RESPONSE) || ((state==SEND) && cmd_ready);
 assign result_valid = state==RESULT;
 always @(posedge clk) begin
   if(reset) begin state<=IDLE;start_q<=0;result_data<=0;result_error<=0;end
   else begin
     start_q<=req_start;
     case(state)
       IDLE: if(start_edge) begin
         cmd_write<=req_write;cmd_addr<=req_addr;cmd_data<=req_data;state<=SEND;
       end
       SEND: if(cmd_ready) begin
         if(response_valid) begin result_data<=response_data;result_error<=response_error;state<=RESULT;end
         else state<=WAIT_RESPONSE;
       end
       WAIT_RESPONSE: if(response_valid) begin result_data<=response_data;result_error<=response_error;state<=RESULT;end
       RESULT: if(result_take) state<=IDLE;
       default: state<=IDLE;
     endcase
   end
 end
endmodule
