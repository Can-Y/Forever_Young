`timescale 1ns/1ps
// Passive single-clock AXI4 observer. Place on *each* relevant final master
// path or ensure this path contains all traffic whose retirement is claimed.
// No IDs: read responses must be in AR order, as on the candidate VDMA
// interface. AXI-compliant W bursts and AW/W ordering are assumed.
// stop_request and admission_closed must be stable and asserted by an
// independent upstream isolation mechanism; this block does not stop traffic.
// Reset only under a proven common fabric reset or after independent drain.
module neo_vdma_retire #(parameter integer DEPTH=16)(
 input wire clk,reset,stop_request,admission_closed,
 input wire awvalid,awready,wvalid,wready,wlast,bvalid,bready,input wire [1:0] bresp,
 input wire arvalid,arready,input wire [7:0] arlen,
 input wire rvalid,rready,rlast,input wire [1:0] rresp,
 output wire retired,output reg fault
);
 localparam integer PW=$clog2(DEPTH);
 reg [PW-1:0] head,tail;
 reg [PW:0] reads,aws,bursts;
 reg [8:0] beats[0:DEPTH-1];
 reg partial,quiet_q;
 wire ah=awvalid&&awready, wh=wvalid&&wready, bh=bvalid&&bready;
 wire arh=arvalid&&arready, rh=rvalid&&rready;
 wire pop=rh&&rlast;
 wire bad_r=rh&&(reads==0 || rresp!=0 || rlast!=(beats[head]==1));
 wire bad_b=bh&&(aws==0 || bursts==0 || bresp!=0);
 wire overflow=(ah && aws==DEPTH && !bh) ||
               (wh && wlast && bursts==DEPTH && !bh) ||
               (arh && reads==DEPTH && !pop);
 wire quiet=stop_request&&admission_closed&&!reset&&!fault&&
            aws==0&&bursts==0&&reads==0&&!partial&&
            !awvalid&&!wvalid&&!bvalid&&!arvalid&&!rvalid;
 assign retired=quiet&&quiet_q;
 always @(posedge clk) begin
  if(reset) begin head<=0;tail<=0;reads<=0;aws<=0;bursts<=0;partial<=0;quiet_q<=0;fault<=0; end
  else begin
   quiet_q<=quiet;
   if(DEPTH<2 || (DEPTH & (DEPTH-1))!=0 || bad_r || bad_b || overflow) fault<=1;
   else if(!fault) begin
    if(arh)begin beats[tail]<={1'b0,arlen}+9'd1;tail<=tail+1'b1;end
    if(rh && !rlast) beats[head]<=beats[head]-1'b1;
    if(pop)head<=head+1'b1;
    case({arh,pop}) 2'b10:reads<=reads+1'b1;2'b01:reads<=reads-1'b1;default:reads<=reads;endcase
    case({ah,bh}) 2'b10:aws<=aws+1'b1;2'b01:aws<=aws-1'b1;default:aws<=aws;endcase
    case({wh&&wlast,bh}) 2'b10:bursts<=bursts+1'b1;2'b01:bursts<=bursts-1'b1;default:bursts<=bursts;endcase
    if(wh)partial<=!wlast;
   end
  end
 end
endmodule
