// Same-clock adapter for a level-held SMS BIOS read. Static fabric must keep
// clk running; core_freeze controls the emulated core's clock enable, not the
// AXI/cache clock. The caller holds core_req until commit, then drops it.
// A cache fault remains frozen until the supervisor resets the core, drops the
// request and pulses fault_clear. This module does not itself drive BUFGCE.
module sms_bios_bridge #(parameter ADDR_WIDTH=18)(
  input wire clk,rst,input wire core_req,input wire [ADDR_WIDTH-1:0] core_addr,
  input wire core_commit,output wire core_freeze,output wire core_valid,output wire bridge_busy,
  output reg [7:0] core_data,output wire core_fault,input wire fault_clear,
  output wire cache_valid,output reg [ADDR_WIDTH-1:0] cache_addr,input wire cache_ready,
  input wire cache_resp_valid,output wire cache_resp_ready,
  input wire [7:0] cache_resp_data,input wire cache_resp_error
);
  localparam [2:0] IDLE=0,SEND=1,WAIT_DATA=2,READY=3,WAIT_DROP=4,FAULT=5;
  reg [2:0] state=IDLE;
  assign core_freeze = rst || (state==IDLE ? core_req :
                       (state==SEND || state==WAIT_DATA || state==FAULT));
  assign core_valid = state==READY;
  assign bridge_busy = rst || state!=IDLE || core_req;
  assign core_fault = state==FAULT;
  assign cache_valid = state==SEND;
  assign cache_resp_ready = state==WAIT_DATA;
  always @(posedge clk) begin
    if(rst) begin state<=IDLE;cache_addr<=0;core_data<=0;end
    else case(state)
      IDLE: if(core_req) begin cache_addr<=core_addr;state<=SEND;end
      SEND: if(cache_ready) state<=WAIT_DATA;
      WAIT_DATA: if(cache_resp_valid) begin
        if(cache_resp_error) state<=FAULT;
        else begin core_data<=cache_resp_data;state<=READY;end
      end
      READY: if(core_commit) state<=WAIT_DROP;
      WAIT_DROP: if(!core_req) state<=IDLE;
      FAULT: if(fault_clear && !core_req) state<=IDLE;
      default: state<=FAULT;
    endcase
  end
endmodule
