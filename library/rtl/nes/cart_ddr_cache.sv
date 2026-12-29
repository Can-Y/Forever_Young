`timescale 1ns/1ps
// Standalone prototype. Requests and AXI operate in clk's domain. The caller
// must not consume either ROM response while stall is high. Integration must
// provide a safe core-wide stall and DDR clock crossing before use on hardware.
module cart_ddr_cache #(parameter integer INDEX_BITS=6)(
 input wire clk,reset,invalidate,
 input wire [31:0] prg_base,chr_base,
 input wire cpu_req,input wire [24:0] cpu_addr,output wire [7:0] cpu_data,
 input wire ppu_req,input wire [21:0] ppu_addr,output wire [7:0] ppu_data,
 output wire stall,output reg fault,output wire idle,
 output reg [31:0] m_araddr,output wire [7:0] m_arlen,output wire [2:0] m_arsize,
 output wire [1:0] m_arburst,output wire m_arvalid,input wire m_arready,
 input wire [63:0] m_rdata,input wire [1:0] m_rresp,input wire m_rlast,m_rvalid,output wire m_rready
);
 localparam integer LINES=1<<INDEX_BITS, PRG_TAG_BITS=20-INDEX_BITS, CHR_TAG_BITS=17-INDEX_BITS;
 (* ram_style="distributed" *) reg [63:0] prg_words[0:LINES*4-1],chr_words[0:LINES*4-1];
 reg [PRG_TAG_BITS-1:0] prg_tag[0:LINES-1];reg [CHR_TAG_BITS-1:0] chr_tag[0:LINES-1];
 reg [LINES-1:0] prg_valid,chr_valid;
 wire [INDEX_BITS-1:0] ci=cpu_addr[INDEX_BITS+4:5],pi=ppu_addr[INDEX_BITS+4:5];
 wire cpu_hit=prg_valid[ci] && prg_tag[ci]==cpu_addr[24:INDEX_BITS+5];
 wire ppu_hit=chr_valid[pi] && chr_tag[pi]==ppu_addr[21:INDEX_BITS+5];
 wire [63:0] cpu_word=prg_words[{ci,cpu_addr[4:3]}],ppu_word=chr_words[{pi,ppu_addr[4:3]}];
 assign cpu_data=cpu_word[cpu_addr[2:0]*8+:8];
 assign ppu_data=ppu_word[ppu_addr[2:0]*8+:8];
 assign stall=invalidate || fault || (cpu_req && !cpu_hit) || (ppu_req && !ppu_hit);
 localparam IDLE=2'd0, ADDRESS=2'd1, DATA=2'd2, DRAIN=2'd3;
 reg [1:0] state,beat;
 // A pending miss is not idle even before the address state is entered.
 // This signal is meaningful only after the caller has stopped new requests.
 assign idle=(state==IDLE) && !fault && !m_rvalid &&
             (invalidate || (!(cpu_req && !cpu_hit) && !(ppu_req && !ppu_hit)));
 reg target_chr,cancel,failed;
 reg [INDEX_BITS-1:0] index;
 reg [PRG_TAG_BITS-1:0] tag;
 assign m_arlen=8'd3;assign m_arsize=3'd3;assign m_arburst=2'b01;
 assign m_arvalid=(state==ADDRESS);assign m_rready=(state==DATA || state==DRAIN);
 always @(posedge clk) begin
  if(reset) begin state<=IDLE;prg_valid<=0;chr_valid<=0;fault<=0;beat<=0;cancel<=0;failed<=0;m_araddr<=0;target_chr<=0;index<=0;tag<=0;end
  else begin
   if(invalidate) begin prg_valid<=0;chr_valid<=0;if(state!=IDLE)cancel<=1;else fault<=0;end
   case(state)
    IDLE: if(!invalidate && !fault) begin
     cancel<=0;failed<=0;beat<=0;
     if(cpu_req && !cpu_hit) begin
      target_chr<=0;index<=ci;tag<=cpu_addr[24:INDEX_BITS+5];prg_valid[ci]<=0;
      m_araddr<=prg_base+{7'b0,cpu_addr[24:5],5'b0};state<=ADDRESS;
     end else if(ppu_req && !ppu_hit) begin
      target_chr<=1;index<=pi;tag<={{(PRG_TAG_BITS-CHR_TAG_BITS){1'b0}},ppu_addr[21:INDEX_BITS+5]};chr_valid[pi]<=0;
      m_araddr<=chr_base+{10'b0,ppu_addr[21:5],5'b0};state<=ADDRESS;
     end
    end
    ADDRESS: if(m_arready)state<=DATA;
    DATA: if(m_rvalid) begin
     if(target_chr)chr_words[{index,beat}]<=m_rdata;
     else prg_words[{index,beat}]<=m_rdata;
     if(m_rresp!=0)failed<=1;
     if(m_rlast) begin
      if(beat!=3 || failed || m_rresp!=0)fault<=1;
      else if(!cancel && !invalidate) begin
       if(target_chr)begin chr_tag[index]<=tag[CHR_TAG_BITS-1:0];chr_valid[index]<=1;end
       else begin prg_tag[index]<=tag;prg_valid[index]<=1;end
      end
      state<=IDLE;
     end else if(beat==3) begin fault<=1;state<=DRAIN;end
     else beat<=beat+1'b1;
    end
    DRAIN: if(m_rvalid && m_rlast)state<=IDLE;
    default: state<=IDLE;
   endcase
  end
 end
endmodule
