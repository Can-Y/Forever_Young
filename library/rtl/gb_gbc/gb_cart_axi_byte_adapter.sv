// One outstanding byte command -> single-beat AXI4 64-bit transactions.
// Command acceptance is cmd_valid && cmd_ready. B/R responses are held until
// response_ready. Reset requires the caller to have drained in-flight AXI.
module gb_cart_axi_byte_adapter(
 input wire clk,reset,output wire quiescent,
 input wire cmd_valid,output wire cmd_ready,input wire cmd_write,
 input wire [31:0] cmd_addr,input wire [7:0] cmd_data,
 output wire response_valid,input wire response_ready,
 output reg [7:0] response_data,output reg response_error,
 output reg [31:0] awaddr,output wire [7:0] awlen,output wire [2:0] awsize,
 output wire [1:0] awburst,output wire awvalid,input wire awready,
 output reg [63:0] wdata,output reg [7:0] wstrb,output wire wlast,output wire wvalid,input wire wready,
 input wire [1:0] bresp,input wire bvalid,output wire bready,
 output reg [31:0] araddr,output wire [7:0] arlen,output wire [2:0] arsize,
 output wire [1:0] arburst,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,input wire rvalid,output wire rready
);
 localparam IDLE=3'd0, WRITE_SEND=3'd1, WRITE_RESP=3'd2,
            READ_SEND=3'd3, READ_RESP=3'd4, RESULT=3'd5;
 reg [2:0] state=IDLE;
 reg aw_done,w_done,read_seen,read_fault;
 reg [2:0] lane;
 reg [7:0] first_read;
 assign cmd_ready=state==IDLE;
 assign quiescent=(state==IDLE) && !cmd_valid;
 assign awvalid=(state==WRITE_SEND) && !aw_done;
 assign wvalid=(state==WRITE_SEND) && !w_done;
 assign bready=state==WRITE_RESP;
 assign arvalid=state==READ_SEND;
 assign rready=state==READ_RESP;
 assign response_valid=state==RESULT;
 assign awlen=0;assign arlen=0;assign awsize=3;assign arsize=3;
 assign awburst=2'b01;assign arburst=2'b01;assign wlast=1'b1;
 always @(posedge clk) begin
   if(reset) begin
     state<=IDLE;aw_done<=0;w_done<=0;read_seen<=0;read_fault<=0;
     response_data<=0;response_error<=0;
   end else case(state)
     IDLE: if(cmd_valid) begin
       awaddr<={cmd_addr[31:3],3'b000};araddr<={cmd_addr[31:3],3'b000};
       lane<=cmd_addr[2:0];wstrb<=8'b1<<cmd_addr[2:0];
       wdata<={56'd0,cmd_data} << (8*cmd_addr[2:0]);
       aw_done<=0;w_done<=0;read_seen<=0;read_fault<=0;
       response_error<=0;state<=cmd_write ? WRITE_SEND : READ_SEND;
     end
     WRITE_SEND: begin
       if(awvalid && awready) aw_done<=1;
       if(wvalid && wready) w_done<=1;
       if((aw_done || awready) && (w_done || wready)) state<=WRITE_RESP;
     end
     WRITE_RESP: if(bvalid) begin response_data<=0;response_error<=bresp!=0;state<=RESULT;end
     READ_SEND: if(arready) state<=READ_RESP;
     READ_RESP: if(rvalid) begin
       if(!read_seen) begin first_read<=rdata >> (8*lane);read_seen<=1;end
       if(rresp!=0 || !rlast) read_fault<=1;
       if(rlast) begin
         response_data<=read_seen ? first_read : (rdata >> (8*lane));
         response_error<=read_fault || (rresp!=0);
         state<=RESULT;
       end
     end
     RESULT: if(response_ready) state<=IDLE;
     default: state<=IDLE;
   endcase
 end
endmodule
