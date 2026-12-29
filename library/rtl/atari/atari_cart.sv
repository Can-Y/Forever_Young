// ROM1 -> local cartridge. One outstanding 64-bit AXI read. On HALT
// finish any offered address and drain through RLAST before reporting idle.
module atari_cart(
 input wire clk,reset,enable, input wire [31:0] base,input wire [23:0] mask,
 output wire idle,loaded,output reg fault,
 output wire [31:0] araddr,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready,
 input wire [1:0] mode,input wire [15:0] a52,a78,input wire [7:0] w78,input wire we78,
 input wire [12:0] addr,input wire phi2,output wire [7:0] data
);
 localparam IDLE=0,ADDRESS=1,DATA=2,RUN=3;
 reg [1:0] state;
 reg [13:0] index;
 assign araddr=base+{15'b0,index,3'b0};
 assign arvalid=state==ADDRESS;
 assign rready=state==DATA;
 assign loaded=state==RUN && enable && !fault;
 assign idle=state==IDLE;
 always @(posedge clk) begin
   if(reset) begin state<=IDLE; fault<=0; index<=0; end
   else case(state)
     IDLE: if(enable && !fault) begin state<=ADDRESS; index<=0; end
     ADDRESS: if(arready) state<=DATA;
     DATA: if(rvalid) begin
       if(rresp!=0 || !rlast) fault<=1;
       if(rlast) begin
         if(fault || rresp!=0 || !enable) state<=IDLE;
         else if(index==mask[16:3]) state<=RUN;
         else begin index<=index+1'b1; state<=ADDRESS; end
       end
     end
     RUN: if(!enable) state<=IDLE;
   endcase
 end

 // F8/F6/F4 select on both reads and writes. Fixed 2 KiB mirrors twice.
 reg [2:0] bank;
 always @(posedge clk) begin
   if(!loaded) bank<=mask[14:12];
   else if(phi2 && addr[12]) case(mask[14:12])
     1: if(addr[11:1]==11'h7fc) bank<={2'b0,addr[0]};
     3: if(addr>=13'h1ff6 && addr<=13'h1ff9) bank<=(addr[2:0]-3'd6);
     7: if(addr>=13'h1ff4 && addr<=13'h1ffb) bank<=(addr[2:0]-3'd4);
     default: bank<=0;
   endcase
 end
 // The PS expands 5200 cartridges to the entire $4000..$bfff aperture.
 // 7800 fixed ROM is right-aligned. SuperGame maps 6, selected, 7.
 reg [2:0] page;
 always @(posedge clk)
   if(!loaded) page<=0;
   else if(we78 && a78[15:14]==2'b10) page<=w78[2:0];
 wire [2:0] bank78=a78[15:14]==2'b11 ? 3'd7 : a78[15:14]==2'b10 ? page : 3'd6;
 wire [16:0] offset=mode==1 ? {2'b0,~a52[14],a52[13:0]} :
                    mode==2 ? (mask[16] ? {bank78,a78[13:0]} : {1'b0,a78}) :
                    {2'b0,bank,addr[11:0]} & mask[16:0];
 reg [63:0] rom[0:16383];
 reg [63:0] q;
 reg [2:0] lane;
 always @(posedge clk) begin
   if(rready && rvalid) rom[index]<=rdata;
   q<=rom[offset[16:3]];
   lane<=offset[2:0];
 end
 assign data=q[8*lane+:8];
endmodule
