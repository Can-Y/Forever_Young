// SPDX-License-Identifier: GPL-2.0-or-later
// MiSTer-devel/TurboGrafx16_MiSTer adaptation. See NOTICE.md.
module HUC6280(
 input CLK,RST_N,WAIT_N,output [20:0] A,input [7:0] DI,output [7:0] DO,
 output reg WR_N,RD_N,input RDY,NMI_N,IRQ1_N,IRQ2_N,
 output CE,CEK_N,CE7_N,CER_N,PRE_RD,PRE_WR,HSM,
 output reg [7:0] O,input [7:0] K,input VDCNUM,output [23:0] AUD_LDATA,AUD_RDATA);
 reg [4:0] cpu_count;
 reg [2:0] io_count;
 reg cpu_ce,early,io_ce,ready,old_video;
 reg [7:0] data_in,io_buf;
 reg [2:0] mask,mask_next;
 reg [9:0] prescale;
 reg [6:0] value,latch;
 reg timer_en,reload,irq,ack;
 wire we_n,mcycle;
 wire vdc=A[20:10]==11'h7f8;
 wire vce=A[20:10]==11'h7f9;
 wire sound=A[20:10]==11'h7fa;
 wire timer=A[20:10]==11'h7fb;
 wire pad=A[20:10]==11'h7fc;
 wire intr=A[20:10]==11'h7fd;
 wire io_sel=sound|timer|pad|intr;
 assign CE=cpu_ce & ready;
 assign CE7_N=~vdc;
 assign CEK_N=~vce;
 assign CER_N=A[20:15]!=6'h3e;
 assign PRE_RD=we_n & mcycle & RST_N;
 assign PRE_WR=~we_n & mcycle & RST_N;
 HUC6280_CPU core(.CLK(CLK),.RST_N(RST_N),.CE(cpu_ce),.A_OUT(A),
   .DI(data_in),.DO(DO),.WE_N(we_n),.RDY(ready),.IRQ1_N(IRQ1_N|mask[1]),
   .IRQ2_N(IRQ2_N|mask[0]),.IRQT_N(~irq|mask[2]),.NMI_N(NMI_N),
   .MCYCLE(mcycle),.CS(HSM),.VDCNUM(VDCNUM));
 psg sound_unit(.CLK(CLK),.CLKEN(io_ce),.RESET_N(RST_N),.A(A[3:0]),
   .DI(DO),.WE(~we_n & CE & sound),.DAC_LATCH(1'b1),.LDATA(AUD_LDATA),.RDATA(AUD_RDATA));
 // WAIT_N stretches the final CPU phase only. Peripheral time keeps running.
 always @(posedge CLK or negedge RST_N) begin
   if(!RST_N)begin
     cpu_count<=0;cpu_ce<=0;early<=0;io_count<=0;io_ce<=0;
     WR_N<=1;RD_N<=1;ready<=1;old_video<=0;
     O<=0;mask_next<=0;mask<=0;ack<=0;io_buf<=8'hff;
     value<=0;prescale<=1023;latch<=0;timer_en<=0;reload<=0;irq<=0;
   end else begin
     cpu_ce<=0;
     if((cpu_count==5 && HSM)||(cpu_count==23 && !HSM))begin
       if(WAIT_N)begin cpu_count<=0;cpu_ce<=1;end
     end else cpu_count<=cpu_count+1'b1;
     early<=cpu_count==1;
     io_ce<=io_count==5;
     io_count<=io_count==5 ? 0 : io_count+1'b1;
     if(early)begin
       if(mcycle)begin WR_N<=we_n;RD_N<=~we_n;end
       old_video<=vdc|vce;
       if((vdc|vce) && !old_video)ready<=0;
     end else if(cpu_ce)begin
       if(ready)begin WR_N<=1;RD_N<=1;end
       ready<=RDY;
     end
     if(CE && pad && !we_n)O<=DO;
     if(CE && io_sel)io_buf<=we_n ? data_in : DO;
     ack<=0;
     if(cpu_ce)mask<=mask_next;
     if(intr && early && !we_n)begin
       if(A[1:0]==2)mask_next<=DO[2:0];
       if(A[1:0]==3)ack<=1;
     end
     if(timer && early && !we_n)begin
       if(!A[0])latch<=DO[6:0];
       else begin
         timer_en<=DO[0];
         if(!timer_en && DO[0])begin value<=latch;prescale<=1023;end
       end
     end
     if(ack)irq<=0;
     if(io_ce)begin
       reload<=0;
       if(timer_en)begin
         prescale<=prescale-1'b1;
         if(!prescale)begin
           value<=value-1'b1;
           if(!value)begin reload<=1;irq<=1;end
         end
       end
       if(reload)value<=latch;
     end
   end
 end
 always @(posedge CLK)begin
   if(!io_sel)data_in<=DI;
   else if(sound)data_in<=0;
   else if(pad)data_in<=K;
   else if(timer)data_in<={io_buf[7],value};
   else case(A[1:0])
     2:data_in<={io_buf[7:3],mask};
     3:data_in<={io_buf[7:3],irq,~IRQ1_N,~IRQ2_N};
     default:data_in<=io_buf;
   endcase
 end
endmodule
