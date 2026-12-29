// Interface-only simulation. Vendor clocks are checked in implementation.
`timescale 1ns/1ps
module BUFIO(input wire I,output wire O);assign O=I;endmodule
module BUFR #(parameter BUFR_DIVIDE="5",SIM_DEVICE="7SERIES")
  (input wire I,CE,CLR,output wire O);assign O=I&CE&~CLR;endmodule
module mmcme2_drp #(parameter DIV_F=2)(
    input wire SCLK,SEN,RST,REF_CLK,CLKFBOUT_I,
    input wire [35:0] S1_CLKOUT0,S1_CLKFBOUT, input wire [13:0] S1_DIVCLK,
    input wire [39:0] S1_LOCK,input wire [9:0] S1_DIGITAL_FILT,
    output reg SRDY,LOCKED_O, output wire PXL_CLK,CLKFBOUT_O
);
    assign PXL_CLK=REF_CLK;
    assign CLKFBOUT_O=1'b0;
    integer pulses;
    reg [3:0] wait_for_lock;
    always @(posedge SCLK)begin
        if(RST) begin
            SRDY<=0;LOCKED_O<=0;pulses<=0;wait_for_lock<=0;
        end else begin
            if(SEN)pulses<=pulses+1;
            wait_for_lock<={wait_for_lock[2:0],SEN};
            SRDY<=wait_for_lock[3];
            LOCKED_O<=!SEN && !wait_for_lock[0];
        end
    end
endmodule
module tb_clock;
    reg clk=0,nreset=0;
    always #5 clk=~clk;
    reg [4:0] aw=0,ar=0;
    reg av=0,wv=0,br=0,rv=0,rr=0;
    reg [31:0] wd=0;
    reg [3:0] st=0;
    wire awr,wr,bv,rdy,rvalid,px,ss,lck;
    wire [1:0] bresp,rresp;
    wire [31:0] q;
    tv24_axi_dynclk d(clk,px,ss,lck,clk,nreset,aw,3'b0,av,awr,
      wd,st,wv,wr,bresp,bv,br,ar,3'b0,rv,rdy,q,rresp,rvalid,rr);
    task addr;
      input [4:0] a;
      begin aw=a;av=1;@(negedge clk);av=0;end
    endtask
    task payload;
      input [31:0] v;input [3:0] we;
      begin wd=v;st=we;wv=1;@(negedge clk);wv=0;end
    endtask
    task write;
      input [4:0] a;input [31:0] v;input [3:0] we;input rev;
      begin
        if(rev)begin payload(v,we);repeat(2)@(negedge clk);addr(a);end
        else begin addr(a);repeat(2)@(negedge clk);payload(v,we);end
        repeat(4)@(negedge clk);
        if({bv,awr,wr,bresp}!==5'b10000)begin $display("FAIL write response");$finish;end
        br=1;@(negedge clk);br=0;
      end
    endtask
    task check;
      input [4:0] a;input [31:0] v;
      begin
        ar=a;rv=1;@(negedge clk);rv=0;ar=0;
        repeat(3)@(negedge clk);
        if({rvalid,rdy,rresp,q}!=={4'b1000,v})begin $display("FAIL read %h %h want %h",a,q,v);$finish;end
        rr=1;@(negedge clk);rr=0;
      end
    endtask
    initial begin
        repeat(4)@(negedge clk);nreset=1;check(4,0);
        write(8,32'h12345678,15,0);write(8,32'hffff0000,5,1);check(8,32'h12ff5600);
        write(12,32'h87654321,15,1);write(16,32'h00070005,15,0);
        write(20,32'h1111,15,1);write(24,32'h76543210,15,0);write(28,32'h03ab0088,15,1);
        write(0,1,1,0);repeat(10)@(negedge clk);check(4,1);
        if(d.Inst_mmcme2_drp.S1_CLKOUT0!==36'h512ff5600 ||
           d.Inst_mmcme2_drp.S1_CLKFBOUT!==36'h787654321 ||
           d.Inst_mmcme2_drp.S1_DIVCLK!==14'h1111 ||
           d.Inst_mmcme2_drp.S1_LOCK!==40'h8876543210 ||
           d.Inst_mmcme2_drp.S1_DIGITAL_FILT!==10'h3ab ||
           d.Inst_mmcme2_drp.pulses!==1)begin $display("FAIL DRP");$finish;end
        write(4,0,15,1);check(4,1);write(0,0,1,1);check(4,0);
        write(0,1,1,0);repeat(8)@(negedge clk);check(4,1);
        if(d.Inst_mmcme2_drp.pulses!==2)begin $display("FAIL pulse");$finish;end
        $display("PASS AXI/DRP");$finish;
    end
endmodule

