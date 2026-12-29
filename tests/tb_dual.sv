module tb_dual;
reg clk=0,rst=1,strobe=0,c1=0,c2=0,op=0;
always #5 clk=!clk;
reg [31:0] b=0;
reg [7:0] ctl=8'h24;
wire [31:0] guarded;
wire [15:0] x,y,g1,g2;
wire [1:0] s1,s2;
wire n1,n2;
wire [8:0] nes2;
wire [11:0] m1,m2;
snes_abi32_guard #(12) g(clk,rst,b,ctl,guarded,);
snes_abi32_buttons map(guarded,x,y);
snes_pad_serial_candidate shift(clk,rst,x,y,strobe,c1,c2,s1,s2);
usb_joystick_guard #(12) up(clk,rst,9'd0,{1'b0,b[23:16]},ctl[0],1'b0,9'd0,nes2,);
nes_joypad np1(clk,rst,strobe,c1,b[7:0],n1);
nes_joypad np2(clk,rst,strobe,c2,nes2[7:0],n2);
neogeo_usb_abi32 #(12) a(clk,rst,b,ctl,g1);
neogeo_usb_abi32 #(12) d(clk,rst,{16'd0,b[31:16]},ctl,g2);
md_mapping md({b[23:16],b[7:0]},m1,m2);
reg [7:0] cmd=0;
reg [31:0] data=0;
wire [127:0] pads;
wire [9:0] j1,j2;
wire start1,coin1,start2,coin2;
cps_mailbox cp(.clk(clk),.reset(rst),.cmd_strb(4'hf),.cmd_data(data),.cmd_opcode(cmd),.cmd_valid(op),
 .rsp_ready(1'b1),.pads(pads),.cache_fault(1'b0),.video_fault(1'b0),.fatal_fault(1'b0));
cps_pad cp1(pads[31:0],j1,start1,coin1);
cps_pad cp2(pads[63:32],j2,start2,coin2);
task tick;begin @(negedge clk);end endtask
task send(input [7:0] k,input [31:0] value);begin
 cmd=k;data=value;op=1;tick;op=0;tick;
end endtask
integer i;
initial begin
 repeat(3)tick;rst=0;tick;ctl=8'h25;b=32'h00820041;
 repeat(5)tick;
 if(g1!==16'h12||g2!==16'h21||m1!==12'h12||m2!==12'h21)$fatal(1,"AES or MD");
 if(x!==16'h0041||y!==16'h0180)$fatal(1,"SNES split");
 strobe=1;tick;strobe=0;
 if(n1!==1||n2!==0||s1[0]!==0||s2[0]!==1)$fatal(1,"serial first");
 c2=1;tick;c2=0;tick;
 if(n1!==1||n2!==1||s1[0]!==0)$fatal(1,"P2 clock affected P1");
 c1=1;tick;c1=0;tick;
 if(n1!==0||n2!==1||s1[0]!==1)$fatal(1,"P1 clock affected P2");
 repeat(16)tick;
 if(x!==0||y!==0||nes2!==0||g1!==0||g2!==0)$fatal(1,"heartbeat release");
 ctl=8'h24;tick;
 for(i=0;i<13;i=i+1)begin
    ctl[0]=!ctl[0];b=1<<i;tick;
    if(y!==0)$fatal(1,"P1 leak");
    b=1<<(16+i);tick;
    if(x!==0)$fatal(1,"P2 leak");
 end
 send(16,32'h45);send(17,32'h8a);
 if(pads!==128'h8a00000045||start1!==1||coin1!==0||start2!==0||coin2!==1||
    j1!==(~10'h012)||j2!==(~10'h021))$fatal(1,"CPS");
 send(17,0);
 if(pads!==128'h45||j2!==10'h3ff)$fatal(1,"CPS release");
 $display("PASS dual NES/SNES serial, AES/MD mapping, CPS mailbox UDLR/start/coin, release");
 $finish;
end
endmodule
