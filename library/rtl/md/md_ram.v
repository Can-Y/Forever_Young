// Verilog-2001. Both ports use the same edge. Reads see the old word on
// cross-port collisions. Each writer sees its own data. B wins a double write.
module md17_ram #(parameter AW=8, DW=8)(
  input clock,input [AW-1:0] address_a,input [DW-1:0] data_a,input wren_a,
  output [DW-1:0] q_a,input [AW-1:0] address_b,input [DW-1:0] data_b,
  input wren_b,output [DW-1:0] q_b);
  (* ram_style="block" *) reg [DW-1:0] ram[0:(1<<AW)-1];
  reg [DW-1:0] a,b,pass_a,pass_b;
  reg use_a,use_b;
  integer i;
  initial for(i=0;i<(1<<AW);i=i+1)ram[i]=0;
  always @(posedge clock) begin
    a<=ram[address_a];
    if(wren_a && !(wren_b && address_a==address_b))ram[address_a]<=data_a;
  end
  always @(posedge clock) begin
    b<=ram[address_b];
    if(wren_b)ram[address_b]<=data_b;
  end
  always @(posedge clock) begin
    use_a<=wren_a; use_b<=wren_b;
    pass_a<=data_a; pass_b<=data_b;
  end
  assign q_a=use_a?pass_a:a;
  assign q_b=use_b?pass_b:b;
endmodule

module md17_obj_cache(
  input [3:0] byteena_a,input clock,input [31:0] data,
  input [6:0] rdaddress,wraddress,input wren,output [31:0] q);
  genvar i;
  generate for(i=0;i<4;i=i+1)begin: lanes
    md17_ram #(7,8) mem(.clock(clock),.address_a(rdaddress),.data_a(8'b0),
      .wren_a(1'b0),.q_a(q[8*i+:8]),.address_b(wraddress),
      .data_b(data[8*i+:8]),.wren_b(wren && byteena_a[i]),.q_b());
  end endgenerate
endmodule
