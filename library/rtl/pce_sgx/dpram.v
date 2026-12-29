// SPDX-License-Identifier: GPL-2.0-or-later
// MiSTer-devel/TurboGrafx16_MiSTer adaptation. See NOTICE.md.
// Write-first on the writing port. A read on the other port sees old data.
// The reset sweep uses port B while the CPU is held in reset.
module pce_dpram #(parameter AW=13,DW=8,PALETTE=0,DISABLED=1)(
 input clock,input [AW-1:0] address_a,address_b,input [DW-1:0] data_a,data_b,
 input enable_a,enable_b,wren_a,wren_b,cs_a,cs_b,output [DW-1:0] q_a,q_b);
 reg [DW-1:0] mem[0:(1<<AW)-1];
 reg [DW-1:0] qa,qb;
 integer i;
 initial for(i=0;i<(1<<AW);i=i+1)
   mem[i]={DW{(PALETTE!=0 && (i==255 || i==511))}};
 always @(posedge clock) if(enable_a)begin
   if(wren_a)mem[address_a]<=data_a;
   qa<=wren_a ? data_a : mem[address_a];
 end
 always @(posedge clock) if(enable_b)begin
   if(wren_b)mem[address_b]<=data_b;
   qb<=wren_b ? data_b : mem[address_b];
 end
 assign q_a=cs_a ? qa : {DW{(DISABLED!=0)}};
 assign q_b=cs_b ? qb : {DW{(DISABLED!=0)}};
endmodule
