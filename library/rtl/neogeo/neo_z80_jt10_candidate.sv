`timescale 1ns/1ps
// Experimental native-clock subsystem: external M1/ADPCM DDR is not connected.
module neo_z80_jt10_candidate(
 input wire clk,rst,ce_z80_p,ce_z80_n,ce_8m,adpcm_ready,
 output wire [18:0] m1_addr,input wire [7:0] m1_data,
 output wire [19:0] adpcma_addr,output wire [4:0] adpcma_bank,output wire adpcma_roe_n,input wire [7:0] adpcma_data,
 output wire [23:0] adpcmb_addr,output wire adpcmb_roe_n,input wire [7:0] adpcmb_data,
 output wire [9:0] psg_snd,output wire signed [15:0] snd_left,snd_right,
 output wire [15:0] debug_cpu_addr,
 input wire [7:0] command,input wire command_n,output wire command_read_n,command_clear_n,reply_n,
 output wire [7:0] reply,output wire m1_read,input wire m1_ready,output wire sample_level
);
 wire [15:0] a; wire [7:0] dout,din,ymout; wire iorq,mreq,rd,wr,irq,nmi;
 wire romsel,ramsel,memrd,memwr,ymcs,ymrd,ymwr,cmdrd,cmdwr,cmdclr,rd0,rd1;
 reg [7:0] ram[0:2047]; reg [7:0] ramq;
 integer init_addr;
 initial for(init_addr=0;init_addr<2048;init_addr=init_addr+1)ram[init_addr]=0;
 wire run = rst || adpcm_ready;
 wire [18:11] m1_bank;
 assign m1_addr={m1_bank,a[10:0]}; assign debug_cpu_addr=a;
 always @(posedge clk) begin
  ramq <= ram[a[10:0]];
  if (!rst && run && !ramsel && !memwr) ram[a[10:0]] <= dout;
 end
 assign m1_read=!rst && !memrd && !romsel;
 assign command_read_n=cmdrd;
 assign command_clear_n=cmdclr;
 assign reply_n=cmdwr;
 assign reply=dout;
 assign din = !cmdrd ? command : m1_read ? m1_data :
              !memrd && !ramsel ? ramq :
              !ymcs && !ymrd ? ymout : 8'hff;
 cpu_z80 cpu(.CLK(clk),.CLK4P_EN(ce_z80_p&&run),.CLK4N_EN(ce_z80_n&&run),.nRESET(!rst),
  .SDD_IN(din),.SDD_OUT(dout),.SDA(a),.nIORQ(iorq),.nMREQ(mreq),.nRD(rd),.nWR(wr),
  .nBUSRQ(1'b1),.nBUSAK(),.nINT(irq),.nNMI(nmi),.nWAIT(!m1_read || m1_ready));
 z80ctrl decode(.CLK(clk),.SDA_L(a[4:2]),.SDA_U(a[15:11]),.nSDRD(rd),.nSDWR(wr),.nMREQ(mreq),.nIORQ(iorq),
  .nSDW(command_n),.nRESET(!rst),.nZ80NMI(nmi),.nSDZ80R(cmdrd),.nSDZ80W(cmdwr),.nSDZ80CLR(cmdclr),
  .nSDROM(romsel),.nSDMRD(memrd),.nSDMWR(memwr),.nSDRD0(rd0),.nSDRD1(rd1),
  .n2610CS(ymcs),.n2610RD(ymrd),.n2610WR(ymwr),.nZRAMCS(ramsel));
 zmc banks(.CLK(clk),.nRESET(!rst),.nSDRD0(rd0),.SDA_L(a[1:0]),.SDA_U(a[15:8]),.MA(m1_bank));
 neo_jt10_audio_candidate audio(.rst(rst),.clk(clk),.ce_8m(ce_8m),.adpcm_ready(adpcm_ready),.din(dout),.addr(a[1:0]),
  .cs_n(ymcs),.wr_n(ymwr),.dout(ymout),.irq_n(irq),.adpcma_addr(adpcma_addr),.adpcma_bank(adpcma_bank),
  .adpcma_roe_n(adpcma_roe_n),.adpcma_data(adpcma_data),.adpcmb_addr(adpcmb_addr),.adpcmb_roe_n(adpcmb_roe_n),.adpcmb_data(adpcmb_data),
  .psg_A(),.psg_B(),.psg_C(),.fm_snd(),.psg_snd(psg_snd),.snd_right(snd_right),.snd_left(snd_left),.snd_sample(sample_level),
  .snd_enable(4'hf),.ch_enable(6'h3f));
endmodule
