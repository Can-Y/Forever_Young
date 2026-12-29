`timescale 1ns/1ps
// Isolated candidate for the native LSPC/B1 FIX and palette path. clk is the
// native 48 MHz domain; clk24p/n are its corresponding clock enables.
// fix_word is supplied by an external ROM subsystem and must be valid at the
// B1 sampling time; fix_fetch/addr expose requests but are not a stallable
// protocol. This module is not a frame scaler or a complete Neo Geo machine.
module neo_lspc_fix_fabric #(parameter SPRITES=0)(
 output wire [17:0] sx,
 output wire c_load,
 input wire c_enable,input wire [63:0] c_data,output reg c_fetch,output wire [22:0] c_row,
 input wire clk,clk24p,clk24n,power_resetn,reset_req,cpu_stopped,
 input wire [23:1] cpu_addr,input wire [15:0] cpu_data_in,output wire [15:0] cpu_data_out,output wire cpu_data_oe,
 input wire n_as,n_lds,cpu_rw,lspoe,lspwe,palette_we,palette_bank,
 output wire [15:0] palette_read,
 input wire [7:0] lo_data,input wire [15:0] fix_word,input wire [3:0] sprite_a,sprite_b,
 output wire [15:0] fix_word_addr,output wire fix_fetch,output wire [15:0] lo_addr,
 output wire pixel_en,output wire [23:0] rgb,output wire hsync,vsync,hblank,vblank,stop_req,fault,ipl0_n,ipl1_n
);
 wire core_resetn,ram_write_permit,vram_idle,bwe,cwe,boe,nresetp;
 wire [14:0] sv_addr;wire [10:0] fv_addr;wire [15:0] sv_data,fv_data,sv_q,fv_q;
 wire [15:0] pbus_low;wire [7:0] pbus_in,pbus_out;wire npbus_out;
 wire [23:0] pbus={pbus_in,pbus_low};
 wire [19:0] c_latch;
 wire ca4,even1,load,hflip,clk12n,dota,dotb;
 wire [3:0] gad,gbd;
 // Allow the line parser and LO pipeline to fill before exposing its
 // addresses to AXI. Enable at a line boundary after two complete lines.
 reg [2:0] hsync_history;
 reg old_hs;
 always @(posedge clk)begin
  old_hs<=hsync;
  if(!core_resetn || !nresetp)hsync_history<=0;
  else if(!old_hs && hsync)hsync_history<={hsync_history[1:0],1'b1};
 end
 wire use_c=SPRITES && c_enable && core_resetn && hsync_history[2];

 assign c_load=use_c && clk12n && load;
 always @(posedge clk)c_fetch<=use_c && pck1n;
 if(SPRITES)begin : sprites
  zmc2_dot shifter(.CLK(clk),.CLK_EN_12M_N(clk12n),.EVEN(even1),.LOAD(load),.H(hflip),
   .CR(ca4 ? c_data[63:32] : c_data[31:0]),.GAD(gad),.GBD(gbd),.DOTA(dota),.DOTB(dotb));
 end
 wire pck1,pck2,pck1p,pck2p,pck1n,pck2n,s1h1,s2h1,chg,ld1,ld2,ss1,ss2,bnkb;
 wire [3:0] we,ck;wire clk6,clk1h;wire [11:0] pal_addr;
 wire [15:0] s_latch,palette_data;reg [15:0] palette_reg;reg previous_pck2;
 assign palette_read=palette_data;
 assign pbus_in=npbus_out ? lo_data : pbus_out;
 assign lo_addr=pbus_low;
 assign fix_word_addr={s_latch[15:4],s_latch[2:0],~s_latch[3]};
 assign pixel_en=clk6;assign vblank=~bnkb;
 assign fix_fetch=previous_pck2 && !pck2;
 always @(posedge clk)begin
  if(!core_resetn)previous_pck2<=0;else previous_pck2<=pck2;
  if(clk6)palette_reg<=core_resetn?palette_data:16'h8000;
 end
 wire [6:0] r6={1'b0,palette_reg[11:8],palette_reg[14],palette_reg[11]}-palette_reg[15];
 wire [6:0] g6={1'b0,palette_reg[7:4],palette_reg[13],palette_reg[7]}-palette_reg[15];
 wire [6:0] b6={1'b0,palette_reg[3:0],palette_reg[12],palette_reg[3]}-palette_reg[15];
 assign rgb={r6[6]?8'd0:{r6[5:0],r6[4:3]},g6[6]?8'd0:{g6[5:0],g6[4:3]},b6[6]?8'd0:{b6[5:0],b6[4:3]}};
 neo_lspc_reset_guard guard(.clk(clk),.power_resetn(power_resetn),.reset_req(reset_req),.cpu_stopped(cpu_stopped),
  .vram_req_n(vram_idle),.slow_we_n(bwe),.fast_we_n(cwe),.stop_req(stop_req),
  .core_resetn(core_resetn),.ram_write_permit(ram_write_permit),.fault(fault));
 clocks_sync clocks(.CLK(clk),.CLK_EN_24M_P(clk24p),.CLK_EN_24M_N(clk24n),.nRESETP(nresetp),
  .CLK_24M(),.CLK_12M(),.CLK_68KCLK(),.CLK_68KCLKB(),.CLK_EN_68K_P(),.CLK_EN_68K_N(),
  .CLK_6MB(),.CLK_1HB(),.CLK_EN_12M(),.CLK_EN_12M_N(clk12n),.CLK_EN_6MB(clk6),.CLK_EN_1HB(clk1h));
 neogeo_spram_xilinx #(.ADDRWIDTH(15),.DATAWIDTH(16)) slow_vram(.clock(clk),.address(sv_addr),.data(sv_data),.wren(~bwe&&ram_write_permit),.q(sv_q));
 neogeo_spram_xilinx #(.ADDRWIDTH(11),.DATAWIDTH(16)) fast_vram(.clock(clk),.address(fv_addr),.data(fv_data),.wren(~cwe&&ram_write_permit),.q(fv_q));
 neogeo_spram_xilinx #(.ADDRWIDTH(13),.DATAWIDTH(16)) palette(.clock(clk),.address({palette_bank,pal_addr}),.data(cpu_data_in),.wren(palette_we&&ram_write_permit&&!stop_req),.q(palette_data));
 wire [14:0] fixmap;
 wire [1:0] fixbank;
 neo_cmc banks(.CLK(clk),.PCK2B_EN(pck2n),.PBUS(pbus[14:0]),.TYPE(2'b10),.ADDR(fixmap[10:0]),.BANK(fixbank));
 assign sx={fixbank,fix_word_addr};
 lspc2_reset_candidate lspc(.FIXMAP_ADDR(fixmap),.CLK(clk),.CLK_EN_24M_P(clk24p),.CLK_EN_24M_N(clk24n),.RESET(core_resetn),
  .PBUS_OUT(pbus_low),.PBUS_IO_IN(lo_data),.PBUS_IO_OUT(pbus_out),.nPBUS_OUT_EN(npbus_out),
  .M68K_ADDR(cpu_addr[3:1]),.M68K_DATA_IN(cpu_data_in),.M68K_DATA_OUT(cpu_data_out),.M68K_DATA_OE(cpu_data_oe),
  .LSPOE(lspoe),.LSPWE(lspwe),.DOTA(use_c && dota),.DOTB(use_c && dotb),.CA4(ca4),.S2H1(s2h1),.S1H1(s1h1),
  .LOAD(load),.H(hflip),.EVEN1(even1),
  .PCK1(pck1),.PCK2(pck2),.PCK1_EN_P(pck1p),.PCK2_EN_P(pck2p),.PCK1_EN_N(pck1n),.PCK2_EN_N(pck2n),
  .CHG(chg),.LD1(ld1),.LD2(ld2),.WE(we),.CK(ck),.SS1(ss1),.SS2(ss2),
  .IPL0(ipl0_n),.IPL1(ipl1_n),.CD_VBLANK_IRQ_EN(1'b1),.CD_TIMER_IRQ_EN(1'b1),.nRESETP(nresetp),.HSYNC(hsync),.VSYNC(vsync),.CHBL(hblank),.BNKB(bnkb),
  .SVRAM_ADDR(sv_addr),.SVRAM_DATA_IN({16'b0,sv_q}),.SVRAM_DATA_OUT(sv_data),.BOE(boe),.BWE(bwe),
  .FVRAM_ADDR(fv_addr),.FVRAM_DATA_IN(fv_q),.FVRAM_DATA_OUT(fv_data),.CWE(cwe),.VMODE(1'b0),.VRAM_WRITE_IDLE(vram_idle));
 reg [2:0] tile_high;
 always @(posedge clk)if(pck1n)tile_high<=pbus[22:20];
 assign c_row={tile_high,c_latch};
 neo_273 latch(.CLK(clk),.PBUS(pbus[19:0]),.PCK1B_EN(pck1n),.PCK2B_EN(pck2n),.C_LATCH(c_latch),.S_LATCH(s_latch));
 neo_b1 b1(.CLK(clk),.CLK_EN_6MB(clk6),.CLK_EN_1HB(clk1h),.PBUS(pbus),.FIXD(s2h1?fix_word[15:8]:fix_word[7:0]),
  .PCK1_EN(pck1p),.PCK2_EN(pck2p),.CHBL(hblank),.BNKB(bnkb),.GAD(use_c ? gad : sprite_a),.GBD(use_c ? gbd : sprite_b),
  .WE(we),.CK(ck),.TMS0(chg),.LD1(ld1),.LD2(ld2),.SS1(ss1),.SS2(ss2),.S1H1(s1h1),
  .A23I(cpu_addr[23]),.A22I(cpu_addr[22]),.PA(pal_addr),.nLDS(n_lds),.RW(cpu_rw),.nAS(n_as),
  .M68K_ADDR_U(cpu_addr[21:17]),.M68K_ADDR_L(cpu_addr[12:1]),.nHALT(),.nRESET(),.nRST(core_resetn),.DOGE(1'b0),.EN_FIX(1'b1));
endmodule
