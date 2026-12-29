// One AXI beat per miss. A stopped machine may abandon its internal
// toggle request, but never an AR or R transaction visible to the fabric.
module md_cart(
 input wire clk,reset,run,invalidate,
 input wire [31:0] base, input wire [23:0] mask,
 input wire [24:1] addr, input wire req,we,
 output reg ack,output reg [15:0] data,
 output wire idle, output reg fault,
 output reg [31:0] araddr,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready
);
 localparam IDLE=0, LOOKUP=1, AR=2, READ=3;
 reg [1:0] state;
 reg [255:0] valid;
 reg [76:0] cache[0:255];
 reg [76:0] line;
 reg [23:1] word_addr;
 reg token;
 wire [7:0] index=word_addr[10:3];
 wire [12:0] tag=word_addr[23:11];
 wire [23:1] next_addr=addr[23:1] & mask[23:1];
 function automatic [15:0] big_endian(input [63:0] beat,input [1:0] off);
   reg [15:0] pair;
   begin
     pair=beat[off*16+:16];
     big_endian={pair[7:0],pair[15:8]};
   end
 endfunction
 assign idle=state==IDLE;
 assign arvalid=state==AR;
 assign rready=state==READ;
 always @(posedge clk) begin
   if(reset) begin
     state<=IDLE; ack<=0; valid<=0; fault<=0; data<=0; araddr<=0;
   end else case(state)
     IDLE: begin
       if(invalidate) valid<=0;
       if(!run) ack<=0;
       else if(!fault && !invalidate && req!=ack) begin
         // Physical cartridges ignore writes. Never write the PS ROM window.
         if(we) ack<=req;
         else begin
           token<=req;
           word_addr<=next_addr;
           line<=cache[next_addr[10:3]];
           araddr<=base+{8'b0,next_addr[23:3],3'b000};
           state<=LOOKUP;
         end
       end
     end
     LOOKUP: if(!run) state<=IDLE;
       else if(valid[index] && line[76:64]==tag) begin
         data<=big_endian(line[63:0],word_addr[2:1]);
         ack<=token; state<=IDLE;
       end else state<=AR;
     AR: if(arready) state<=READ;
     READ: if(rvalid) begin
       if(rresp!=0 || !rlast) fault<=1;
       if(rlast) begin
         if(!fault && rresp==0 && run) begin
           cache[index]<={tag,rdata};
           valid[index]<=1;
           data<=big_endian(rdata,word_addr[2:1]); ack<=token;
         end
         state<=IDLE;
       end
     end
   endcase
 end
endmodule
