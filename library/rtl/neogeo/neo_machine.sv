// Cartridge-mode native 48 MHz bus. ROM responses must remain stable through
// the end of the read strobe. Hold reset during image replacement.
module neo_machine #(parameter FIX_BITS=16)(
 output wire c_load,
 input wire clk,reset,images_valid,input wire [15:0] joystick,joystick2,
 input wire [2:0] cart,output wire [17:0] sx,input wire [15:0] sx_data,
 input wire kof98,input wire c_enable,input wire [63:0] c_data,output wire c_fetch,output wire [22:0] c_row,
 input wire fix_begin,fix_write,fix_finish,fix_verified,
 input wire [FIX_BITS-1:0] fix_addr,input wire [15:0] fix_data,
 output wire fix_ready,output wire fault,
 output wire rom_read,bios,output wire [23:0] rom_addr,input wire [15:0] rom_data,input wire rom_ready,
 output wire [15:0] lo_addr,input wire [7:0] lo_data,
 output wire [18:0] m1_addr,output wire m1_read,input wire [7:0] m1_data,input wire m1_ready,
 output wire [24:0] va,output wire [23:0] vb,output wire va_n,vb_n,
 input wire [7:0] va_data,vb_data,input wire v_ready,
 output wire [23:0] rgb,output wire pixel_en,hs,vs,hblank,vblank,
 output wire signed [15:0] left,right,output wire sample_level,
 output reg [7:0] sound_reply,output reg reply_valid
);
 reg [3:0] phase;
 always @(posedge clk) phase<=reset || phase==11 ? 0 : phase+1'b1;
 wire video_fault,fix_fault;
 assign fault=video_fault || fix_fault;
 // Allow the non-resettable JT pipelines to circulate before either CPU runs.
 reg [9:0] warmup;
 wire ce8=(phase==0 || phase==6);
 always @(posedge clk)
  if(reset)warmup<=0;
  else if(ce8 && !warmup[9])warmup<=warmup+1'b1;
 wire hold=reset || !images_valid || !fix_ready || fault || !warmup[9];
 wire [23:1] a; wire [15:0] dout,lsp_data;wire rw,nas,nuds,nlds,lsp_oe;
 wire [23:0] addr={a,1'b0};
 wire cycle=!hold && !nas && (!nuds || !nlds);
 wire sound=cycle && addr[23:17]==7'h19;
 wire ipl0_n,ipl1_n;
 wire iack=!nas && &a[23:4];
 wire [7:0] p2=~{joystick2[7:4],joystick2[0],joystick2[1],joystick2[2],joystick2[3]};
 wire [7:0] p1=~{joystick[7:4],joystick[0],joystick[1],joystick[2],joystick[3]};
 wire lsp=cycle && !nuds && addr[23:17]==7'h1e;
 wire pal=cycle && addr[23:22]==2'b01;
 wire wram=addr[23:20]==1;
 reg cart_vectors,pal_bank;
 assign bios=addr[23:20]==12 || (!cart_vectors && addr[23:7]==0);
 // Cartridge modes 1/2 implement SMA, 5 implements PVC. Bank and
 // color register mapping follows MAME prot_sma.cpp and prot_pvc.cpp.
 reg [23:0] sma_page,bank;
 reg [15:0] rng,rng_q;
 wire sma=cart==1 || cart==2;
 wire pvc=cart==5;
 wire ram_sel=pvc && addr[23:13]==11'h17f;
 wire rng_sel=sma && addr[23:2]==(cart==1 ? (24'h2ffff8>>2) : (24'h2fffd8>>2));
 wire id_sel=sma && addr==24'h2fe446;
 wire bank_window=kof98 && addr[23:20]==2;
 wire special=ram_sel || rng_sel || id_sel;
 always @* begin
 sma_page=24'h100000;
 if(cart==1)begin
  case({dout[5],dout[12],dout[10],dout[8],dout[6],dout[14]})
   6'd0:sma_page=24'h100000;
   6'd1:sma_page=24'h200000;
   6'd2:sma_page=24'h300000;
   6'd3:sma_page=24'h400000;
   6'd4:sma_page=24'h4cc000;
   6'd5:sma_page=24'h5cc000;
   6'd6:sma_page=24'h4f2000;
   6'd7:sma_page=24'h5f2000;
   6'd8:sma_page=24'h507800;
   6'd9:sma_page=24'h607800;
   6'd10:sma_page=24'h50d000;
   6'd11:sma_page=24'h60d000;
   6'd12:sma_page=24'h517800;
   6'd13:sma_page=24'h617800;
   6'd14:sma_page=24'h520800;
   6'd15:sma_page=24'h620800;
   6'd16:sma_page=24'h524800;
   6'd17:sma_page=24'h624800;
   6'd18:sma_page=24'h529000;
   6'd19:sma_page=24'h629000;
   6'd20:sma_page=24'h52e800;
   6'd21:sma_page=24'h62e800;
   6'd22:sma_page=24'h531800;
   6'd23:sma_page=24'h631800;
   6'd24:sma_page=24'h64d000;
   6'd25:sma_page=24'h651000;
   6'd26:sma_page=24'h667000;
   6'd27:sma_page=24'h692800;
   6'd28:sma_page=24'h688800;
   6'd29:sma_page=24'h681800;
   6'd30:sma_page=24'h699800;
   6'd31:sma_page=24'h694800;
   6'd32:sma_page=24'h698000;
   default:sma_page=24'h100000;
  endcase
 end
 else if(cart==2)begin
  case({dout[5],dout[10],dout[3],dout[7],dout[14],dout[15]})
   6'd0:sma_page=24'h100000;
   6'd1:sma_page=24'h200000;
   6'd2:sma_page=24'h300000;
   6'd3:sma_page=24'h400000;
   6'd4:sma_page=24'h4f7800;
   6'd5:sma_page=24'h5f7800;
   6'd6:sma_page=24'h4ff800;
   6'd7:sma_page=24'h5ff800;
   6'd8:sma_page=24'h507800;
   6'd9:sma_page=24'h607800;
   6'd10:sma_page=24'h50f800;
   6'd11:sma_page=24'h60f800;
   6'd12:sma_page=24'h516800;
   6'd13:sma_page=24'h616800;
   6'd14:sma_page=24'h51d800;
   6'd15:sma_page=24'h61d800;
   6'd16:sma_page=24'h524000;
   6'd17:sma_page=24'h624000;
   6'd18:sma_page=24'h623800;
   6'd19:sma_page=24'h723800;
   6'd20:sma_page=24'h626000;
   6'd21:sma_page=24'h726000;
   6'd22:sma_page=24'h628000;
   6'd23:sma_page=24'h728000;
   6'd24:sma_page=24'h62a000;
   6'd25:sma_page=24'h72a000;
   6'd26:sma_page=24'h62b800;
   6'd27:sma_page=24'h72b800;
   6'd28:sma_page=24'h62d000;
   6'd29:sma_page=24'h72d000;
   6'd30:sma_page=24'h62e800;
   6'd31:sma_page=24'h72e800;
   6'd32:sma_page=24'h718000;
   6'd33:sma_page=24'h719000;
   6'd34:sma_page=24'h71a000;
   6'd35:sma_page=24'h71a800;
   default:sma_page=24'h100000;
  endcase
 end

 end
 reg [15:0] pvc_ram[0:4095],pvc_out;
 reg [15:0] pen,gb,sr,lo,hi;
 wire [11:0] wi=a[12:1];
 wire [15:0] merged={nuds ? pvc_out[15:8] : dout[15:8],nlds ? pvc_out[7:0] : dout[7:0]};
 wire [15:0] effective_lo=wi==12'hff8 ? {nuds ? lo[15:8] : dout[15:8],8'ha0} : lo;
 wire [15:0] effective_hi=wi==12'hff9 ? {nuds ? hi[15:8] : dout[15:8],nlds ? hi[7:0] : dout[7:0]} : hi;
 reg [15:0] pvc_data;
 always @* begin
  case(wi)
   12'hff1:pvc_data={3'b0,pen[7:4],pen[13],3'b0,pen[3:0],pen[12]};
   12'hff2:pvc_data={7'b0,pen[15],3'b0,pen[11:8],pen[14]};
   12'hff6:pvc_data={sr[8],sr[0],gb[8],gb[0],sr[4:1],gb[12:9],gb[4:1]};
   12'hff8:pvc_data=lo;
   12'hff9:pvc_data=hi;
   default:pvc_data=pvc_out;
  endcase
 end
 always @(posedge clk)begin
  pvc_out<=pvc_ram[wi];
  if(cycle && ram_sel && !rw && !ack)begin
   if(!nuds)pvc_ram[wi][15:8]<=dout[15:8];
   if(!nlds)pvc_ram[wi][7:0]<=dout[7:0];
  end
  if(hold)begin bank<=24'h100000;rng<=16'h2345;lo<=0;hi<=0;pen<=0;gb<=0;sr<=0;end
  else if(cycle && !ack && bank_window)begin
   if(rw && rng_sel)begin rng_q<=rng;rng<={rng[14:0],^(rng & 16'h98ec)};end
   if(!rw)begin
    if(sma && addr==(cart==1 ? 24'h2ffff0 : 24'h2fffec))bank<=sma_page;
    if(!sma && !pvc && !nlds && addr[19:4]==16'hffff)bank<=24'h100000+{2'b0,dout[1:0],20'b0};
    if(ram_sel)begin
     if(wi==12'hff0)pen<=merged;
     if(wi==12'hff4)gb<=merged;
     if(wi==12'hff5)sr<=merged;
     if(wi>=12'hff8)begin
      lo<={effective_lo[15:9],9'h0a0};hi<={1'b0,effective_hi[14:0]};
      bank<=24'h100000+{1'b0,effective_hi[14:0],effective_lo[15:9],1'b0};
     end
    end
   end
  end
 end
 reg [1:0] overlay;
 assign rom_addr=bios ? {7'b0,addr[16:0]} : bank_window ? bank+{4'b0,addr[19:0]} : addr;
 assign rom_read=cycle && rw && (bios || addr[23:20]==0 || (bank_window && !special));
 wire header=kof98 && addr[23:2]==22'h40 && |overlay;
 wire [15:0] id_word=overlay==1 ? (a[1] ? 16'h00fd : 16'h00c2) :
                                  (a[1] ? 16'h4f2d : 16'h4e45);
 reg [15:0] work_ram[0:32767];reg [15:0] work_q;
 // UniBIOS probes the cold-start signature at 10FE30 before writing RAM.
 // Specify FPGA BRAM configuration contents. Soft reset retains the RAM.
 integer init_addr;
 initial for(init_addr=0;init_addr<32768;init_addr=init_addr+1)work_ram[init_addr]=0;
 reg ack;
 always @(posedge clk) begin
  work_q<=work_ram[a[15:1]];
  if(hold)begin overlay<=0;ack<=0;cart_vectors<=0;pal_bank<=0;end
  else if(!cycle)ack<=0;
  else if(!ack)begin
   if(!iack && (!rom_read || rom_ready))ack<=1;
   if(bank_window && !rw && !nlds)begin

    if(!cart && addr==24'h20aaaa)begin
     if(dout==16'h0090)overlay<=1;
     if(dout==16'h00f0)overlay<=2;
    end
   end
   if(!rw && wram)begin
    if(!nuds)work_ram[a[15:1]][15:8]<=dout[15:8];
    if(!nlds)work_ram[a[15:1]][7:0]<=dout[7:0];
   end
   if(!rw && !nlds && addr[23:17]==7'h1d)begin
    if(a[3:1]==1)cart_vectors<=a[4];
    if(a[3:1]==7)pal_bank<=a[4];
   end
  end
 end
 wire [15:0] palette_read;
 wire [15:0] din=ram_sel ? pvc_data : id_sel ? 16'h9a37 : rng_sel ? rng_q : rom_read ? (header ? id_word : rom_data) : wram ? work_q : pal ? palette_read : lsp && lsp_oe ? lsp_data :
                 sound ? {sound_reply,8'h00} :
                 addr[23:17]==7'h18 ? {p1,8'hff} :
                 addr[23:17]==7'h1a ? {p2,8'hff} :
                 addr[23:17]==7'h1c ? {4'b0011,~joystick2[9:8],~joystick[9:8],8'hff} : 16'hffff;
 fx68k cpu(.clk(clk),.extReset(hold),.pwrUp(hold),.enPhi1(phase[1:0]==0),.enPhi2(phase[1:0]==2),
  .eRWn(rw),.ASn(nas),.LDSn(nlds),.UDSn(nuds),.DTACKn(!ack),.VPAn(!iack),.BERRn(1'b1),
  .BRn(1'b1),.BGACKn(1'b1),.IPL0n(ipl0_n),.IPL1n(ipl1_n),.IPL2n(1'b1),.iEdb(din),.oEdb(dout),.eab(a));
 wire cmd_clear_n,reply_n;wire [7:0] reply;
 reg [7:0] command;reg old_reply_n,old_clear_n;
 always @(posedge clk)begin
  old_reply_n<=reply_n;old_clear_n<=cmd_clear_n;
  if(hold)begin command<=0;sound_reply<=0;reply_valid<=0;end
  else begin
   if(!cmd_clear_n && old_clear_n)command<=0;
   else if(sound && !nuds && !rw && !ack)begin command<=dout[15:8];reply_valid<=0;end
   if(reply_n && !old_reply_n)begin sound_reply<=reply;reply_valid<=1;end
  end
 end
 // Count only accepted 8 MHz ticks so a sample-ROM stall cannot skip one
 // half of a Z80 bus cycle and deliver two adjacent enables of equal polarity.
 reg zphase;
 always @(posedge clk)begin
  if(hold)zphase<=0;
  else if(ce8 && v_ready)zphase<=~zphase;
 end
 neo_z80_jt10_candidate audio(.clk(clk),.rst(hold),.ce_z80_p(ce8 && !zphase),.ce_z80_n(ce8 && zphase),
  .ce_8m(ce8),.adpcm_ready(v_ready),.m1_addr(m1_addr),.m1_data(m1_data),
  .m1_ready(m1_ready),.m1_read(m1_read),.adpcma_addr(va[19:0]),.adpcma_bank(va[24:20]),.adpcma_roe_n(va_n),
  .adpcmb_addr(vb),.adpcmb_roe_n(vb_n),.adpcma_data(va_data),.adpcmb_data(vb_data),
  .command(command),.command_n(!sound || nuds || rw),.command_clear_n(cmd_clear_n),.reply_n(reply_n),
  .reply(reply),.snd_left(left),.snd_right(right),.sample_level(sample_level));
 neo_lspc_fix_rom_candidate #(.ROM_ADDR_BITS(FIX_BITS),.SPRITES(1)) video(.ext_fix(cart==2 || cart==5),.sx(sx),.sx_data(sx_data),.clk(clk),.clk24p(phase[0]),.clk24n(!phase[0]),
  .c_load(c_load),
  .c_enable(c_enable),.c_fetch(c_fetch),.c_row(c_row),.c_data(c_data),
  .ipl0_n(ipl0_n),.ipl1_n(ipl1_n),.power_resetn(!hold),.reset_req(1'b0),.cpu_stopped(hold),.cpu_addr(a),.cpu_data_in(dout),.cpu_data_out(lsp_data),
  .cpu_data_oe(lsp_oe),.n_as(nas),.n_lds(nlds),.cpu_rw(rw),.lspoe(!lsp || !rw),.lspwe(!lsp || rw),
  .palette_we(pal && !rw && !nlds),.palette_bank(pal_bank),.palette_read(palette_read),.lo_data(lo_data),.sprite_a(4'd0),.sprite_b(4'd0),
  .rom_reset(reset),.rom_source_stopped(!images_valid),.rom_begin(fix_begin),.rom_write(fix_write),.rom_finish(fix_finish),
  .rom_verified(fix_verified),.rom_write_addr(fix_addr),.rom_write_data(fix_data),.rom_ready(fix_ready),.rom_fault(fix_fault),
  .lo_addr(lo_addr),.pixel_en(pixel_en),.rgb(rgb),.hsync(hs),.vsync(vs),.hblank(hblank),.vblank(vblank),.fault(video_fault));
endmodule
