// Host and cartridge ports share MCLK. INV clears only a new cartridge.
// HALT preserves the old one until the PS snapshots it and sends COMMIT.
module md_nv_host(
 input wire clk,reset,invalidate,held,req,wr,accept,commit,
 input wire [14:0] req_addr,input wire [7:0] req_data,input wire changed,
 output wire ready,output reg response,dirty,output wire cleared,
 output wire [14:0] addr,output wire [7:0] data,output wire write_enable
);
 reg [15:0] sweep;
 assign cleared=sweep[15];
 assign ready=held && !reset && !invalidate && !response;
 assign addr=invalidate ? sweep[14:0] : req_addr;
 assign data=invalidate ? 8'hff : req_data;
 assign write_enable=held && !reset && ((invalidate && !cleared) || (ready && req && wr));
 always @(posedge clk)begin
  if(reset || !invalidate)sweep<=0;
  else if(held && !cleared)sweep<=sweep+1'b1;
  if(reset || invalidate)begin dirty<=0;response<=0;end
  else begin
   if(ready && req)response<=1;
   else if(accept)response<=0;
   if(changed)dirty<=1;
   else if(commit && held)dirty<=0;
  end
 end
endmodule

// 32 KiB odd-byte SRAM. Writes are mutually exclusive while held.
module md_cart_ram(input wire clk,input wire [14:0] game_addr,host_addr,
 input wire [7:0] game_data,host_data,input wire game_we,host_we,
 output reg [7:0] game_q,host_q);
 (* ram_style="block" *) reg [7:0] mem [0:32767];
 always @(posedge clk)begin
   if(game_we)mem[game_addr]<=game_data;
   game_q<=mem[game_addr];
 end
 always @(posedge clk)begin
   if(host_we)mem[host_addr]<=host_data;
   host_q<=mem[host_addr];
 end
endmodule

// MCLK / 3356 ~ 16 kHz. Average each interval before decimation. Producer
// never waits on the network. One look-ahead location covers BRAM latency.
module md_pcm #(parameter DIV=3356)(
 input wire clk,reset,input wire signed [15:0] left,right,input wire pop,
 output reg [31:0] front,output wire [31:0] status);
 (* ram_style="block" *) reg [31:0] mem [0:2047];
 reg [11:0] div,count;
 reg [10:0] rd,wp;
 reg signed [27:0] acc_l,acc_r;
 reg overflow;
 reg [14:0] dropped;
 wire take=pop && count>1;
 wire push=div==DIV-1;
 wire [10:0] next_rd=rd+take;
 wire signed [27:0] sum_l=acc_l+left,sum_r=acc_r+right;
 // Production scale /4096 provides headroom. DIV=4 is for unit tests.
 wire [15:0] l=sum_l >>> (DIV==4 ? 2 : 12);
 wire [15:0] r=sum_r >>> (DIV==4 ? 2 : 12);
 assign status={overflow,dropped,4'b0,count};
 always @(posedge clk)begin
   front<=mem[next_rd];
   if(!reset && push && count!=2048)mem[wp]<={r,l};
 end
 always @(posedge clk)begin
  if(reset)begin
   div<=0;rd<=0;wp<=0;count<=0;acc_l<=0;acc_r<=0;overflow<=0;dropped<=0;
  end else begin
   rd<=next_rd;
   if(push)begin
    div<=0;acc_l<=0;acc_r<=0;
    if(count!=2048)begin wp<=wp+1'b1;if(!take)count<=count+1'b1;end
    else begin
     overflow<=1;if(!(&dropped))dropped<=dropped+1'b1;
     if(take)count<=count-1'b1;
    end
   end else begin
    div<=div+1'b1;acc_l<=sum_l;acc_r<=sum_r;
    if(take)count<=count-1'b1;
   end
  end
 end
endmodule
