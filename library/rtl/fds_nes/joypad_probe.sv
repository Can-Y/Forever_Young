// Passive trace of serial values observed by the NES CPU during controller polls.
module joypad_probe(input wire clk,reset,strobe,read_clock,serial,output reg [9:0] trace);
 reg previous_read,previous_strobe;reg [3:0] count;reg [7:0] sampled;
 always @(posedge clk) begin
  if(reset)begin trace<=0;previous_read<=0;previous_strobe<=0;count<=0;sampled<=0;end
  else begin
   previous_read<=read_clock;previous_strobe<=strobe;
   if(strobe && !previous_strobe)begin count<=0;sampled<=0;trace[9]<=~trace[9];end
   else if(!strobe && read_clock && !previous_read && count<8)begin
    sampled[count]<=serial;count<=count+1'b1;
    if(count==7)begin trace[7:0]<={serial,sampled[6:0]};trace[8]<=~trace[8];end
   end
  end
 end
endmodule
