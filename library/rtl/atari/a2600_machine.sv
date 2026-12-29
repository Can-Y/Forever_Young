// NMOS 6502 in a 6507 footprint. Only A0..12 reach the cartridge slot.
module a2600_machine(
 input wire clk, reset, input wire [15:0] buttons,
 output wire [12:0] addr, output wire phi2, input wire [7:0] cart,
 output wire pixel_ce,hgap,vsync,vblank, output wire [6:0] color,
 output wire [15:0] audio
);
 reg [2:0] div;
 always @(posedge clk) div <= reset || div==3 ? 0 : div+1'b1;
 wire phi1,rd,rdy;
 wire [15:0] ab;
 assign addr=ab[12:0];
 wire tia_sel=!addr[12] && !addr[7];
 wire riot_sel=!addr[12] && addr[7];
 wire [7:0] dout,tia_q,tia_oe,riot_q;
 reg [7:0] bus_hold;
 wire [7:0] din=!rd ? dout : addr[12] ? cart : addr[7] ? riot_q :
                 ((tia_q & tia_oe) | (bus_hold & ~tia_oe));
 // TIA's divider stops on reset. Give the CPU real phases for reset
 // recognition, then release it at a phi1 boundary.
 reg [3:0] warm;
 wire boot=warm!=0;
 reg ready_seen;
 always @(posedge clk) begin
   if(reset) begin
     warm<=15; ready_seen<=1; bus_hold<=0;
   end else begin
     if(boot && phi1) warm<=warm-1'b1;
     if(!rdy) ready_seen<=0;
     else if(phi1) ready_seen<=1;
     if(phi2) bus_hold<=din;
   end
 end
 mos6502 cpu(.clk_sys(clk),.phi1_en(phi1),.phi2_en(phi2),.res_n(!reset && !boot),
   .rdy(boot || (rdy && ready_seen)),.irq_n(1'b1),.nmi_n(1'b1),.so_n(1'b1),
   .data_in(din),.data_out(dout),.addr_out(ab),.rw_n(rd));
 // TV11 bits 4..7 = up, down, left, right. Difficulty B/B, color.
 M6532 riot(.clk(clk),.ce(phi2),.res_n(!reset && !boot),.ram_init(reset || boot),
   .addr(addr[6:0]),.RW_n(rd),.d_in(dout),.d_out(riot_q),.RS_n(addr[9]),
   .CS1(riot_sel),.CS2_n(1'b0),.PA_in({~buttons[7:4],4'hf}),
   .PB_in({6'b001111,~buttons[2],~buttons[3]}));
 wire [3:0] a0,a1;
 TIA tia(.clk(clk),.ce(div==3),.rst(reset),.is_7800(1'b0),.phi0_gen(phi2),
   .phi1_gen(phi1),.phi2(phi2),.phi1_in(phi1),.RW_n(rd),.rdy(rdy),.addr(addr[5:0]),
   .d_in(dout),.d_out(tia_q),.d_out_oe(tia_oe),.i(4'h0),.i4(!buttons[0]),.i5(1'b1),
   .aud0(a0),.aud1(a1),.col(color[6:3]),.lum(color[2:0]),
   .cs0_n(!tia_sel || boot),.cs2_n(1'b0),.video_ce(pixel_ce),.vblank(vblank),
   .hgap(hgap),.vsync(vsync),.decomb(1'b0),.stabilize(1'b1));
 // DC blocker at the color clock, ~35 Hz corner. Full scale fits signed PCM.
 wire [4:0] level={1'b0,a0}+{1'b0,a1};
 reg signed [29:0] dc;
 wire signed [29:0] delta=$signed({1'b0,level,24'd0})-dc;
 always @(posedge clk)
   if(reset || boot) dc<=0;
   else if(pixel_ce) dc<=dc+(delta >>> 14);
 assign audio=reset || boot ? 16'd0 : delta[29:14];
endmodule
