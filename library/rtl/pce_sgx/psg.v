// SPDX-License-Identifier: GPL-2.0-or-later
// MiSTer-devel/TurboGrafx16_MiSTer adaptation. See NOTICE.md.
module psg(input CLK,CLKEN,RESET_N,input [7:0] DI,input [3:0] A,input WE,DAC_LATCH,
 output reg [23:0] LDATA,RDATA);
 reg [2:0] channel;
 reg [7:0] main,lf_rate;
 reg [1:0] lf_mode;
 reg lf_reset;
 reg [11:0] modulate;
 wire [4:0] lfo_sample;
 wire [4:0] level[0:5],sample[0:5];
 wire [7:0] pan[0:5];
 always @(posedge CLK)begin
   if(!RESET_N)begin channel<=0;main<=0;lf_mode<=0;lf_rate<=0;lf_reset<=0;modulate<=0;end
   else begin
     if(WE)case(A)
       0:channel<=DI[2:0];
       1:main<=DI;
       8:lf_rate<=DI;
       9:begin lf_reset<=DI[7];lf_mode<=DI[1:0];end
     endcase
     case(lf_mode)
       1:modulate<={{7{lfo_sample[4]}},lfo_sample};
       2:modulate<={{5{lfo_sample[4]}},lfo_sample,2'b00};
       3:modulate<={{4{lfo_sample[4]}},lfo_sample[3:0],4'b0000};
       default:modulate<=0;
     endcase
   end
 end
 genvar i;
 generate for(i=0;i<6;i=i+1)begin: voice
   reg [11:0] freq,noise_count;
   reg [12:0] count;
   reg dda,on,noise,rewind,advance;
   reg [4:0] wave[0:31];
   reg [4:0] index,noise_rate,direct,wave_out,noise_out,out,volume;
   reg [7:0] balance,lf_count;
   reg [17:0] shift;
   wire [4:0] current=wave[index];
   wire [4:0] period=(~noise_rate)-1'b1;
   wire [11:0] noise_period=noise_rate==31 ? 12'd63 : {period,7'h7f};
   wire [11:0] divider=freq-1'b1+(i==0 ? modulate : 12'd0);
   if(i==1)assign lfo_sample=current ^ 5'h10;
   assign sample[i]=out;
   assign level[i]=volume;
   assign pan[i]=balance;
   always @(posedge CLK)begin
     advance<=0;rewind<=0;
     if(!RESET_N)begin
       freq<=0;dda<=0;on<=0;volume<=0;balance<=0;noise<=0;noise_rate<=0;direct<=0;
       index<=0;count<=0;shift<=0;noise_count<=0;lf_count<=0;out<=0;wave_out<=0;noise_out<=0;
     end else begin
       if(WE && channel==i)case(A)
         2:freq[7:0]<=DI;
         3:freq[11:8]<=DI[3:0];
         4:begin on<=DI[7];dda<=DI[6];volume<=DI[4:0];rewind<=dda && !DI[6];end
         5:balance<=DI;
         6:begin
           if(!dda)wave[index]<=DI[4:0];
           if(on)direct<=DI[4:0];
           advance<=!dda && !on;
         end
         7:if(i>=4)begin noise<=DI[7];noise_rate<=DI[4:0];end
       endcase
       if(rewind)index<=0;
       if(advance)index<=index+1'b1;
       if(i==1 && lf_mode!=0)begin
         wave_out<=current;
         if(lf_reset)begin index<=0;count<={divider,1'b1};lf_count<=lf_rate-1'b1;end
         else if(CLKEN)begin
           lf_count<=lf_count-1'b1;
           if(!lf_count)begin
             lf_count<=lf_rate-1'b1;count<=count-1'b1;
             if(!count)begin count<={divider,1'b1};index<=index+1'b1;end
           end
         end
       end else if(!on)count<={divider,1'b1};
       else if(!dda)begin
         wave_out<=current;
         if(CLKEN)begin
           count<=count-1'b1;
           if(!count)begin count<={divider,1'b1};index<=index+1'b1;end
         end
       end
       if(!noise)noise_count<=noise_period;
       else begin
         noise_out<={5{shift[0]}};
         if(CLKEN)begin
           noise_count<=noise_count-1'b1;
           if(!noise_count)begin
             noise_count<=noise_period;
             shift<=!shift ? 18'd1 : {shift[0]^shift[1]^shift[11]^shift[12]^shift[17],shift[17:1]};
           end
         end
       end
       out<=!on ? 5'd16 : dda ? direct : noise ? noise_out : wave_out;
     end
   end
 end endgenerate
 // Single synchronous volume ROM, left and right accumulate on separate cycles.
 reg [2:0] state,ch;
 reg [23:0] left,right;
 reg [11:0] addr;
 wire [23:0] val;
 wire [6:0] atten_l=7'd93-level[ch]-{pan[ch][7:4],1'b1}-{main[7:4],1'b1};
 wire [6:0] atten_r=7'd93-level[ch]-{pan[ch][3:0],1'b1}-{main[3:0],1'b1};
 pce_volume table_rom(CLK,addr,val);
 always @(posedge CLK)begin
   if(!RESET_N)begin state<=0;LDATA<=0;RDATA<=0;ch<=0;end
   else case(state)
     0:begin left<=0;right<=0;ch<=0;addr<=12'hfff;if(DAC_LATCH)state<=1;end
     1:begin addr<={sample[ch],atten_l};state<=2;end
     2:state<=3;
     3:begin left<=left+val;addr<={sample[ch],atten_r};state<=4;end
     4:state<=5;
     5:begin right<=right+val;
       if(ch==5)state<=6;else begin ch<=ch+1'b1;state<=1;end
     end
     6:begin LDATA<=left;RDATA<=right;state<=0;end
     default:state<=0;
   endcase
 end
endmodule
