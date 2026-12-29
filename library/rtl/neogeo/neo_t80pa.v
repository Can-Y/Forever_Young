// T80pa v2.4, Sorgelig / Daniel Wallner. See NOTICE.txt for original
// copyright, redistribution conditions and disclaimer. Mode=0, IOWait=1.
// This port keeps both enables in the board clock domain, with no gated clocks.
module neo_t80pa(
 input wire reset_n,clk,cen_p,cen_n,wait_n,int_n,nmi_n,busrq_n,
 output wire m1_n,output reg mreq_n,iorq_n,rd_n,wr_n,
 output wire rfsh_n,halt_n,busak_n,
 input wire out0,output wire [15:0] a,input wire [7:0] di,output wire [7:0] dout,
 input wire r800_mode,output wire [211:0] state_out,
 input wire dirset,input wire [211:0] dir
);
 reg phase;
 reg [1:0] int_delay;
 reg [7:0] latched_data;
 reg sampled_wait;
 wire [2:0] mc,ts;
 wire int_cycle_n,io,no_read,writing;
 wire advance=cen_p && !phase;

 neo_t80_core core(
  .reset_n(reset_n),.clk_n(clk),.cen(advance),.wait_n(sampled_wait),
  .int_n(int_n),.nmi_n(nmi_n),.busrq_n(busrq_n),.busak_n(busak_n),
  .m1_n(m1_n),.iorq(io),.noread(no_read),.write(writing),
  .rfsh_n(rfsh_n),.halt_n(halt_n),.intcycle_n(int_cycle_n),
  .a(a),.dinst(di),.di(latched_data),.dout(dout),.mc(mc),.ts(ts),
  .out0(out0),.r800_mode(r800_mode),.state_out(state_out),.dirset(dirset),.dir(dir)
 );

 always @(posedge clk) begin
   if(!reset_n) begin
     wr_n<=1; rd_n<=1; iorq_n<=1; mreq_n<=1;
     latched_data<=0; phase<=0; int_delay<=2'b11;
     // WAIT is sampled on the first negative enable, as on the original bus.
   end else if(advance) begin
     phase<=1;
     if(sampled_wait || ts!=2) begin
       if(mc==1) begin
         if(ts==2) begin iorq_n<=1; mreq_n<=1; rd_n<=1; end
       end else if(ts==1 && io) begin
         wr_n<=!writing; rd_n<=writing; iorq_n<=0;
       end
     end
   end else if(cen_n && phase) begin
     phase<=0;
     sampled_wait<=wait_n;
     if(ts==3 && busak_n) latched_data<=di;
     if(mc==1) begin
       if(ts==1) begin
         int_delay<={int_delay[0],int_cycle_n};
         rd_n<=!int_cycle_n; mreq_n<=!int_cycle_n; iorq_n<=int_delay[1];
       end
       if(ts==3) begin int_delay<=2'b11; rd_n<=1; mreq_n<=0; end
       if(ts==4) mreq_n<=1;
     end else begin
       if(!no_read && !io && ts==1) begin rd_n<=writing; mreq_n<=0; end
       if(ts==2) wr_n<=!writing;
       if(ts==3) begin wr_n<=1; rd_n<=1; iorq_n<=1; mreq_n<=1; end
     end
   end
 end
endmodule
