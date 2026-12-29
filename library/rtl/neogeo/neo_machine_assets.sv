// One local stream, 32768 LO words followed by 65536 transformed FIX words.
// Even byte goes to D[7:0]. Publication requires a separate verification pulse.
module neo_machine_assets(
 input wire clk,reset,begin_load,write,finish,verified,
 input wire [16:0] index,input wire [15:0] data,
 input wire [15:0] lo_addr,output wire [7:0] lo_data,
 output wire fix_begin,fix_write,fix_finish,output wire [15:0] fix_addr,
 input wire fix_ready,output wire published,output reg fault
);
 reg [16:0] count;
 reg loading,complete;
 reg [15:0] lo[0:32767];reg [15:0] q;reg lane;
 wire accept=loading && !reset && !fault && write && !begin_load && !finish &&
             index==count && count<17'h18000;
 assign fix_begin=!reset && begin_load && !write && !finish && !loading && !complete && !fault;
 assign fix_write=accept && index>=17'h08000;
 assign fix_addr=index[15:0]-16'h8000;
 assign fix_finish=!reset && loading && !fault && finish && verified && !write && !begin_load && count==17'h18000;
 assign published=complete && fix_ready && !fault && !reset;
 assign lo_data=lane ? q[15:8] : q[7:0];
 always @(posedge clk)begin
  q<=lo[lo_addr[15:1]];lane<=lo_addr[0];
  if(accept && index<17'h08000)lo[index[14:0]]<=data;
  if(reset)begin count<=0;loading<=0;complete<=0;fault<=0;end
  else if(!fault)begin
   if(fix_begin)loading<=1;
   else if(accept)count<=count+1'b1;
   else if(fix_finish)begin loading<=0;complete<=1;end
   else if(begin_load || write || finish)fault<=1;
  end
 end
endmodule
