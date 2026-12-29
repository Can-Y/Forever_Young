// ROM_CLKEN is the first clock of a new HuC6280 bus cycle.
// WAIT_N may extend the last clock indefinitely. Keep the result until
// the next request, including adjacent reads of the same byte.
module pce_cart(
 input wire clk,reset,run,invalidate,
 input wire [31:0] base,input wire [23:0] mask,
 input wire [21:0] addr,input wire rd,ce,
 output wire ready,output reg [7:0] data,
 output wire idle,output reg fault,
 output reg [31:0] araddr,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready
);
 localparam IDLE=0,LOOKUP=1,AR=2,READ=3;
 reg [1:0] state;
 reg [511:0] valid;
 reg [73:0] cache[0:511];
 reg [73:0] line;
 reg [21:0] offset;
 wire [21:0] next_addr=addr & mask[21:0];
 wire [8:0] index=offset[11:3];
 assign idle=state==IDLE;
 assign ready=idle && !fault;
 assign arvalid=state==AR;
 assign rready=state==READ;
 always @(posedge clk) begin
   if(reset) begin
     valid<=0; state<=IDLE; fault<=0; data<=0; araddr<=0;
   end else case(state)
     IDLE: begin
       if(invalidate) valid<=0;
       else if(run && !fault && ce && rd) begin
         offset<=next_addr;
         line<=cache[next_addr[11:3]];
         araddr<=base+{10'b0,next_addr[21:3],3'b000};
         state<=LOOKUP;
       end
     end
     LOOKUP: if(!run) state<=IDLE;
       else if(valid[index] && line[73:64]==offset[21:12]) begin
         data<=line[offset[2:0]*8+:8]; state<=IDLE;
       end else state<=AR;
     // HALT cannot withdraw an exposed request. Drain through RLAST.
     AR: if(arready) state<=READ;
     READ: if(rvalid) begin
       if(rresp!=0 || !rlast) fault<=1;
       if(rlast) begin
         if(!fault && rresp==0 && run) begin
           cache[index]<={offset[21:12],rdata};
           valid[index]<=1;
           data<=rdata[offset[2:0]*8+:8];
         end
         state<=IDLE;
       end
     end
   endcase
 end
endmodule
