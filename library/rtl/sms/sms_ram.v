// TV11 SMS local memories. One cycle for UNREGISTERED, two for REGISTERED.
// Each port bypasses its own writes. In the common-clock OLD_DATA case a
// concurrent read on the opposite port gets the pre-write value. The original
// independent-clock contract does not support cross-port address collisions.
module sms_dpram #(
 parameter integer widthad_a=8, width_a=8,
 parameter init_file=" ", mixed_port_rdwr="DONT_CARE",
 parameter outdata_reg_a="UNREGISTERED", outdata_reg_b="UNREGISTERED"
)(
 input clock_a, clock_b, wren_a, wren_b,
 input [widthad_a-1:0] address_a, address_b,
 input [width_a-1:0] data_a, data_b,
 output [width_a-1:0] q_a, q_b
);
 reg [width_a-1:0] mem [0:(1<<widthad_a)-1];
 reg [width_a-1:0] ra=0, rb=0, qa=0, qb=0, da=0, db=0;
 reg wa=0, wb=0;
 generate if(widthad_a==15 && width_a==8) begin : image
   initial $readmemh("sms_zero15.mem",mem);
 end else begin : generic_init
   integer i;
   initial for(i=0;i<(1<<widthad_a);i=i+1) mem[i]=0;
 end endgenerate
 wire [width_a-1:0] read_a=wa ? da : ra;
 wire [width_a-1:0] read_b=wb ? db : rb;
 always @(posedge clock_a) begin
   if (wren_a) mem[address_a]<=data_a;
   ra<=mem[address_a];
   wa<=wren_a;
   da<=data_a;
   qa<=read_a;
 end
 always @(posedge clock_b) begin
   if (wren_b) mem[address_b]<=data_b;
   rb<=mem[address_b];
   wb<=wren_b;
   db<=data_b;
   qb<=read_b;
 end
 assign q_a=(outdata_reg_a=="UNREGISTERED") ? read_a : qa;
 assign q_b=(outdata_reg_b=="UNREGISTERED") ? read_b : qb;
endmodule

module sms_spram #(
 parameter integer widthad_a=8, width_a=8,
 parameter init_file="none", outdata_reg_a="UNREGISTERED"
)(
 input clock, wren, input [widthad_a-1:0] address,
 input [width_a-1:0] data, output [width_a-1:0] q
);
 reg [width_a-1:0] mem [0:(1<<widthad_a)-1];
 reg [width_a-1:0] r=0, r2=0;
 generate if(widthad_a==14 && width_a==8) begin : image
   initial $readmemh("sms_zero14.mem",mem);
 end else begin : generic_init
   integer i;
   initial for(i=0;i<(1<<widthad_a);i=i+1) mem[i]=0;
 end endgenerate
 always @(posedge clock) begin
   if (wren) mem[address]<=data;
   r<=wren ? data : mem[address];
   r2<=r;
 end
 assign q=(outdata_reg_a=="UNREGISTERED") ? r : r2;
endmodule

module sms_sprom #(
 parameter integer widthad_a=14, width_a=8,
 parameter init_file="", outdata_reg_a="UNREGISTERED"
)(
 input clock, input [widthad_a-1:0] address,
 output [width_a-1:0] q
);
 reg [width_a-1:0] mem [0:(1<<widthad_a)-1];
 reg [width_a-1:0] r=0, r2=0;
 initial $readmemh("sms_mboot.mem",mem);
 always @(posedge clock) begin
   r<=mem[address];
   r2<=r;
 end
 assign q=(outdata_reg_a=="UNREGISTERED") ? r : r2;
endmodule
