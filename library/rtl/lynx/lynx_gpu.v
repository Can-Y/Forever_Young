// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_gpu_c4ea21bb36
  (input  clk,
   input  ce,
   input  reset,
   input  [7:0] regbus_din,
   input  [8:0] regbus_adr,
   input  regbus_wren,
   input  regbus_rst,
   output [7:0] regbus_dout,
   input  cpu_idle,
   input  dma_active,
   output cpu_sleep,
   input  load_savestate,
   output gpu_idle,
   input  irqrequest_in,
   input  irqdisabled,
   input  irqpending,
   input  irqfinish,
   output [15:0] ram_address,
   output [7:0] ram_datawrite,
   output ram_wren,
   input  [7:0] ram_dataread,
   output [7:0] fpscountbcdout,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [7:0] reg_tmpadrl;
  wire [7:0] reg_tmpadrh;
  wire [7:0] reg_tiltacuml;
  wire [7:0] reg_tiltacumh;
  wire [7:0] reg_hoffl;
  wire [7:0] reg_hoffh;
  wire [7:0] reg_voffl;
  wire [7:0] reg_voffh;
  wire [7:0] reg_vidbasl;
  wire [7:0] reg_vidbash;
  wire [7:0] reg_collbasl;
  wire [7:0] reg_collbash;
  wire [7:0] reg_vidadrl;
  wire [7:0] reg_vidadrh;
  wire [7:0] reg_colladrl;
  wire [7:0] reg_colladrh;
  wire [7:0] reg_scbnextl;
  wire [7:0] reg_scbnexth;
  wire [7:0] reg_sprdlinel;
  wire [7:0] reg_sprdlineh;
  wire [7:0] reg_hposstrtl;
  wire [7:0] reg_hposstrth;
  wire [7:0] reg_vposstrtl;
  wire [7:0] reg_vposstrth;
  wire [7:0] reg_sprhsizl;
  wire [7:0] reg_sprhsizh;
  wire [7:0] reg_sprvsizl;
  wire [7:0] reg_sprvsizh;
  wire [7:0] reg_stretchl;
  wire [7:0] reg_stretchh;
  wire [7:0] reg_tiltl;
  wire [7:0] reg_tilth;
  wire [7:0] reg_sprdoffl;
  wire [7:0] reg_sprdoffh;
  wire [7:0] reg_sprvposl;
  wire [7:0] reg_sprvposh;
  wire [7:0] reg_colloffl;
  wire [7:0] reg_colloffh;
  wire [7:0] reg_vsizacuml;
  wire [7:0] reg_vsizacumh;
  wire [7:0] reg_hsizoffl;
  wire [7:0] reg_hsizoffh;
  wire [7:0] reg_vsizoffl;
  wire [7:0] reg_vsizoffh;
  wire [7:0] reg_scbadrl;
  wire [7:0] reg_scbadrh;
  wire [7:0] reg_procadrl;
  wire [7:0] reg_procadrh;
  wire [47:0] gpureg_we;
  wire [15:0] tmpadr;
  wire [15:0] tiltacum;
  wire [15:0] hoff;
  wire [15:0] voff;
  wire [15:0] vidbas;
  wire [15:0] collbas;
  wire [15:0] vidadr;
  wire [15:0] colladr;
  wire [15:0] scbnext;
  wire [15:0] sprdline;
  wire [15:0] hposstrt;
  wire [15:0] vposstrt;
  wire [15:0] sprhsiz;
  wire [15:0] sprvsiz;
  wire [15:0] stretch;
  wire [15:0] tilt;
  wire [15:0] sprdoff;
  wire [15:0] sprvpos;
  wire [15:0] colloff;
  wire [15:0] vsizacum;
  wire [15:0] hsizoff;
  wire [15:0] vsizoff;
  wire [15:0] scbadr;
  wire [15:0] procadr;
  wire [7:0] reg_sprctl0;
  wire [7:0] reg_sprctl1;
  wire [7:0] reg_sprcoll;
  wire [7:0] reg_sprctl0_int;
  wire [7:0] reg_sprctl1_int;
  wire [7:0] reg_sprcoll_int;
  wire sprctl0_written;
  wire sprctl1_written;
  wire sprcoll_written;
  wire [2:0] sprctl0_type;
  wire sprctl0_vflip;
  wire sprctl0_hflip;
  wire [2:0] sprctl0_pixelbits;
  wire sprctl1_startleft;
  wire sprctl1_startup;
  wire sprctl1_skipsprite;
  wire sprctl1_reloadpalette;
  wire [1:0] sprctl1_reloaddepth;
  wire sprctl1_literal;
  wire [3:0] sprcoll_number;
  wire sprcoll_collide;
  wire [7:0] reg_cpusleep;
  wire [7:0] reg_sprgo;
  wire [7:0] reg_suzybusen;
  wire [7:0] reg_sprsys;
  wire [7:0] reg_sprgo_back;
  wire [7:0] reg_sprsys_back;
  wire reg_cpusleep_written;
  wire reg_sprgo_written;
  wire [439:0] reg_wired_or;
  wire ever_on;
  wire sprite_go;
  wire sprsys_vstretch;
  wire sprsys_nocollide;
  wire cpu_sleep_intern;
  wire [2:0] controlstate;
  wire [3:0] controlstep;
  wire [1:0] bytecount;
  wire [15:0] controladdress;
  wire controlwe;
  wire [7:0] controlwritedata;
  wire [7:0] controlreaddata;
  wire [7:0] lastreadbyte;
  wire [2:0] paletteindex;
  wire dma_active_1;
  wire cpu_idle_1;
  wire everonscreen;
  wire enable_stretch;
  wire enable_tilt;
  wire [63:0] penindex;
  wire [4:0] drawstate;
  wire [15:0] screen_h_start;
  wire [15:0] screen_h_end;
  wire [15:0] screen_v_start;
  wire [15:0] screen_v_end;
  wire [15:0] world_h_mid;
  wire [15:0] world_v_mid;
  wire [2:0] quadrantloop;
  wire [1:0] quadrant;
  wire superclip;
  wire rendernext;
  wire onscreen;
  wire [1:0] hsign;
  wire [1:0] vsign;
  wire [1:0] vquadoff;
  wire [1:0] hquadoff;
  wire [15:0] voff_work;
  wire [15:0] hoff_work;
  wire [15:0] hoff_write;
  wire [7:0] vloop;
  wire [7:0] hloop;
  wire [15:0] hsizacum;
  wire [7:0] pixel_height;
  wire [7:0] pixel_width;
  wire line_end;
  wire lineinit;
  wire linerequest;
  wire linegetpixel;
  wire [11:0] lineshiftreg;
  wire [3:0] lineshiftregcount;
  wire [10:0] linerepeatcount;
  wire [3:0] linepixel;
  wire [1:0] linetype;
  wire [10:0] linepacketbitsleft;
  wire linefetchtype3;
  wire lineinitdone;
  wire [2:0] linestate;
  wire processpixel;
  wire [7:0] pixelnewdata;
  wire [15:0] pixelnewaddress;
  wire [15:0] pixellastaddress;
  wire [15:0] collinewaddress;
  wire [15:0] collilastaddress;
  wire [1:0] pixelnewhlwe;
  wire [1:0] collinewhlwe;
  wire ignorefirst;
  wire flushpixel;
  wire processpixel_1;
  wire [7:0] pixelbyte;
  wire [1:0] pixelhlwe;
  wire [1:0] collihlwe;
  wire [15:0] linebaseaddress;
  wire [15:0] linecollisionaddress;
  wire [7:0] readfifo_din;
  wire readfifo_wr;
  wire readfifo_nearfull;
  wire [7:0] readfifo_dout;
  wire readfifo_rd;
  wire readfifo_empty;
  wire [44:0] writefifo_din;
  wire writefifo_wr;
  wire writefifo_nearfull;
  wire [44:0] writefifo_dout;
  wire writefifo_rd;
  wire writefifo_empty;
  wire [15:0] wfifo_pixeladdr;
  wire [15:0] wfifo_colliaddr;
  wire [7:0] wfifo_pixeldata;
  wire wfifo_pixelxor;
  wire [1:0] wfifo_pixelwe;
  wire [1:0] wfifo_colliwe;
  wire [2:0] memstate;
  wire [15:0] dataaddress;
  wire [15:0] readaddress;
  wire [1:0] readcounter;
  wire rampixelwrite;
  wire [7:0] rampixeldata;
  wire [3:0] collision;
  wire [25:0] secondcounter;
  wire [7:0] fpscountbcd;
  wire [383:0] ss_wired_or;
  wire [383:0] ss_gpuregs;
  wire [383:0] ss_gpuregs_back;
  wire [63:0] \gss_gpuregs_n1_iss_gpuregs.bus_dout ;
  wire [63:0] \gss_gpuregs_n1_iss_gpuregs.dout ;
  wire [63:0] n5632;
  wire [63:0] \gss_gpuregs_n2_iss_gpuregs.bus_dout ;
  wire [63:0] \gss_gpuregs_n2_iss_gpuregs.dout ;
  wire [63:0] n5635;
  wire [63:0] \gss_gpuregs_n3_iss_gpuregs.bus_dout ;
  wire [63:0] \gss_gpuregs_n3_iss_gpuregs.dout ;
  wire [63:0] n5638;
  wire [63:0] \gss_gpuregs_n4_iss_gpuregs.bus_dout ;
  wire [63:0] \gss_gpuregs_n4_iss_gpuregs.dout ;
  wire [63:0] n5641;
  wire [63:0] \gss_gpuregs_n5_iss_gpuregs.bus_dout ;
  wire [63:0] \gss_gpuregs_n5_iss_gpuregs.dout ;
  wire [63:0] n5644;
  wire [63:0] \gss_gpuregs_n6_iss_gpuregs.bus_dout ;
  wire [63:0] \gss_gpuregs_n6_iss_gpuregs.dout ;
  wire [63:0] n5647;
  wire [63:0] n5652;
  wire [63:0] n5653;
  wire [63:0] n5654;
  wire [63:0] n5655;
  wire [63:0] n5656;
  wire [63:0] n5657;
  wire [63:0] n5658;
  wire [63:0] n5659;
  wire [63:0] n5660;
  wire [63:0] n5661;
  wire [63:0] n5662;
  wire [7:0] \ireg_tmpadrl.bus_dout ;
  wire \ireg_tmpadrl.written ;
  wire [7:0] n5665;
  wire [7:0] \ireg_tmpadrh.bus_dout ;
  wire \ireg_tmpadrh.written ;
  wire [7:0] n5669;
  wire [7:0] \ireg_tiltacuml.bus_dout ;
  wire \ireg_tiltacuml.written ;
  wire [7:0] n5673;
  wire [7:0] \ireg_tiltacumh.bus_dout ;
  wire \ireg_tiltacumh.written ;
  wire [7:0] n5677;
  wire [7:0] \ireg_hoffl.bus_dout ;
  wire \ireg_hoffl.written ;
  wire [7:0] n5681;
  wire [7:0] \ireg_hoffh.bus_dout ;
  wire \ireg_hoffh.written ;
  wire [7:0] n5685;
  wire [7:0] \ireg_voffl.bus_dout ;
  wire \ireg_voffl.written ;
  wire [7:0] n5689;
  wire [7:0] \ireg_voffh.bus_dout ;
  wire \ireg_voffh.written ;
  wire [7:0] n5693;
  wire [7:0] \ireg_vidbasl.bus_dout ;
  wire \ireg_vidbasl.written ;
  wire [7:0] n5697;
  wire [7:0] \ireg_vidbash.bus_dout ;
  wire \ireg_vidbash.written ;
  wire [7:0] n5701;
  wire [7:0] \ireg_collbasl.bus_dout ;
  wire \ireg_collbasl.written ;
  wire [7:0] n5705;
  wire [7:0] \ireg_collbash.bus_dout ;
  wire \ireg_collbash.written ;
  wire [7:0] n5709;
  wire [7:0] \ireg_vidadrl.bus_dout ;
  wire \ireg_vidadrl.written ;
  wire [7:0] n5713;
  wire [7:0] \ireg_vidadrh.bus_dout ;
  wire \ireg_vidadrh.written ;
  wire [7:0] n5717;
  wire [7:0] \ireg_colladrl.bus_dout ;
  wire \ireg_colladrl.written ;
  wire [7:0] n5721;
  wire [7:0] \ireg_colladrh.bus_dout ;
  wire \ireg_colladrh.written ;
  wire [7:0] n5725;
  wire [7:0] \ireg_scbnextl.bus_dout ;
  wire \ireg_scbnextl.written ;
  wire [7:0] n5729;
  wire [7:0] \ireg_scbnexth.bus_dout ;
  wire \ireg_scbnexth.written ;
  wire [7:0] n5733;
  wire [7:0] \ireg_sprdlinel.bus_dout ;
  wire \ireg_sprdlinel.written ;
  wire [7:0] n5737;
  wire [7:0] \ireg_sprdlineh.bus_dout ;
  wire \ireg_sprdlineh.written ;
  wire [7:0] n5741;
  wire [7:0] \ireg_hposstrtl.bus_dout ;
  wire \ireg_hposstrtl.written ;
  wire [7:0] n5745;
  wire [7:0] \ireg_hposstrth.bus_dout ;
  wire \ireg_hposstrth.written ;
  wire [7:0] n5749;
  wire [7:0] \ireg_vposstrtl.bus_dout ;
  wire \ireg_vposstrtl.written ;
  wire [7:0] n5753;
  wire [7:0] \ireg_vposstrth.bus_dout ;
  wire \ireg_vposstrth.written ;
  wire [7:0] n5757;
  wire [7:0] \ireg_sprhsizl.bus_dout ;
  wire \ireg_sprhsizl.written ;
  wire [7:0] n5761;
  wire [7:0] \ireg_sprhsizh.bus_dout ;
  wire \ireg_sprhsizh.written ;
  wire [7:0] n5765;
  wire [7:0] \ireg_sprvsizl.bus_dout ;
  wire \ireg_sprvsizl.written ;
  wire [7:0] n5769;
  wire [7:0] \ireg_sprvsizh.bus_dout ;
  wire \ireg_sprvsizh.written ;
  wire [7:0] n5773;
  wire [7:0] \ireg_stretchl.bus_dout ;
  wire \ireg_stretchl.written ;
  wire [7:0] n5777;
  wire [7:0] \ireg_stretchh.bus_dout ;
  wire \ireg_stretchh.written ;
  wire [7:0] n5781;
  wire [7:0] \ireg_tiltl.bus_dout ;
  wire \ireg_tiltl.written ;
  wire [7:0] n5785;
  wire [7:0] \ireg_tilth.bus_dout ;
  wire \ireg_tilth.written ;
  wire [7:0] n5789;
  wire [7:0] \ireg_sprdoffl.bus_dout ;
  wire \ireg_sprdoffl.written ;
  wire [7:0] n5793;
  wire [7:0] \ireg_sprdoffh.bus_dout ;
  wire \ireg_sprdoffh.written ;
  wire [7:0] n5797;
  wire [7:0] \ireg_sprvposl.bus_dout ;
  wire \ireg_sprvposl.written ;
  wire [7:0] n5801;
  wire [7:0] \ireg_sprvposh.bus_dout ;
  wire \ireg_sprvposh.written ;
  wire [7:0] n5805;
  wire [7:0] \ireg_colloffl.bus_dout ;
  wire \ireg_colloffl.written ;
  wire [7:0] n5809;
  wire [7:0] \ireg_colloffh.bus_dout ;
  wire \ireg_colloffh.written ;
  wire [7:0] n5813;
  wire [7:0] \ireg_vsizacuml.bus_dout ;
  wire \ireg_vsizacuml.written ;
  wire [7:0] n5817;
  wire [7:0] \ireg_vsizacumh.bus_dout ;
  wire \ireg_vsizacumh.written ;
  wire [7:0] n5821;
  wire [7:0] \ireg_hsizoffl.bus_dout ;
  wire \ireg_hsizoffl.written ;
  wire [7:0] n5825;
  wire [7:0] \ireg_hsizoffh.bus_dout ;
  wire \ireg_hsizoffh.written ;
  wire [7:0] n5829;
  wire [7:0] \ireg_vsizoffl.bus_dout ;
  wire \ireg_vsizoffl.written ;
  wire [7:0] n5833;
  wire [7:0] \ireg_vsizoffh.bus_dout ;
  wire \ireg_vsizoffh.written ;
  wire [7:0] n5837;
  wire [7:0] \ireg_scbadrl.bus_dout ;
  wire \ireg_scbadrl.written ;
  wire [7:0] n5841;
  wire [7:0] \ireg_scbadrh.bus_dout ;
  wire \ireg_scbadrh.written ;
  wire [7:0] n5845;
  wire [7:0] \ireg_procadrl.bus_dout ;
  wire \ireg_procadrl.written ;
  wire [7:0] n5849;
  wire [7:0] \ireg_procadrh.bus_dout ;
  wire \ireg_procadrh.written ;
  wire [7:0] n5853;
  wire [7:0] \ireg_sprctl0.bus_dout ;
  localparam [7:0] n5857 = 8'b11111111;
  wire [7:0] \ireg_sprctl1.bus_dout ;
  localparam [7:0] n5861 = 8'b11111111;
  wire [7:0] \ireg_sprcoll.bus_dout ;
  localparam [7:0] n5865 = 8'b11111111;
  wire [7:0] \ireg_cpusleep.bus_dout ;
  wire [7:0] \ireg_sprgo.bus_dout ;
  wire [7:0] \ireg_suzybusen.bus_dout ;
  wire \ireg_suzybusen.written ;
  wire [7:0] \ireg_sprsys.bus_dout ;
  wire \ireg_sprsys.written ;
  wire [6:0] n5878;
  wire [7:0] n5879;
  wire [1:0] n5880;
  wire [4:0] n5882;
  wire [5:0] n5884;
  wire n5885;
  wire [6:0] n5886;
  wire [7:0] n5887;
  wire n5888;
  wire n5889;
  wire n5890;
  wire [2:0] n5891;
  wire n5892;
  wire n5893;
  wire [1:0] n5894;
  wire [30:0] n5895;
  wire [31:0] n5896;
  wire [31:0] n5898;
  wire [2:0] n5899;
  wire n5900;
  wire n5901;
  wire n5902;
  wire n5903;
  wire [1:0] n5904;
  wire n5905;
  wire [3:0] n5906;
  wire n5907;
  wire [7:0] n5911;
  wire [7:0] n5912;
  wire [7:0] n5913;
  wire [7:0] n5914;
  wire [7:0] n5915;
  wire [7:0] n5916;
  wire [7:0] n5917;
  wire [7:0] n5918;
  wire [7:0] n5919;
  wire [7:0] n5920;
  wire [7:0] n5921;
  wire [7:0] n5922;
  wire [7:0] n5923;
  wire [7:0] n5924;
  wire [7:0] n5925;
  wire [7:0] n5926;
  wire [7:0] n5927;
  wire [7:0] n5928;
  wire [7:0] n5929;
  wire [7:0] n5930;
  wire [7:0] n5931;
  wire [7:0] n5932;
  wire [7:0] n5933;
  wire [7:0] n5934;
  wire [7:0] n5935;
  wire [7:0] n5936;
  wire [7:0] n5937;
  wire [7:0] n5938;
  wire [7:0] n5939;
  wire [7:0] n5940;
  wire [7:0] n5941;
  wire [7:0] n5942;
  wire [7:0] n5943;
  wire [7:0] n5944;
  wire [7:0] n5945;
  wire [7:0] n5946;
  wire [7:0] n5947;
  wire [7:0] n5948;
  wire [7:0] n5949;
  wire [7:0] n5950;
  wire [7:0] n5951;
  wire [7:0] n5952;
  wire [7:0] n5953;
  wire [7:0] n5954;
  wire [7:0] n5955;
  wire [7:0] n5956;
  wire [7:0] n5957;
  wire [7:0] n5958;
  wire [7:0] n5959;
  wire [7:0] n5960;
  wire [7:0] n5961;
  wire [7:0] n5962;
  wire [7:0] n5963;
  wire [7:0] n5964;
  wire [7:0] n5965;
  wire [7:0] n5966;
  wire [7:0] n5967;
  wire [7:0] n5968;
  wire [7:0] n5969;
  wire [7:0] n5970;
  wire [7:0] n5971;
  wire [7:0] n5972;
  wire [7:0] n5973;
  wire [7:0] n5974;
  wire [7:0] n5975;
  wire [7:0] n5976;
  wire [7:0] n5977;
  wire [7:0] n5978;
  wire [7:0] n5979;
  wire [7:0] n5980;
  wire [7:0] n5981;
  wire [7:0] n5982;
  wire [7:0] n5983;
  wire [7:0] n5984;
  wire [7:0] n5985;
  wire [7:0] n5986;
  wire [7:0] n5987;
  wire [7:0] n5988;
  wire [7:0] n5989;
  wire [7:0] n5990;
  wire [7:0] n5991;
  wire [7:0] n5992;
  wire [7:0] n5993;
  wire [7:0] n5994;
  wire [7:0] n5995;
  wire [7:0] n5996;
  wire [7:0] n5997;
  wire [7:0] n5998;
  wire [7:0] n5999;
  wire [7:0] n6000;
  wire [7:0] n6001;
  wire [7:0] n6002;
  wire [7:0] n6003;
  wire [7:0] n6004;
  wire [7:0] n6005;
  wire [7:0] n6006;
  wire [7:0] n6007;
  wire [7:0] n6008;
  wire [7:0] n6009;
  wire [7:0] n6010;
  wire [7:0] n6011;
  wire [7:0] n6012;
  wire [7:0] n6013;
  wire [7:0] n6014;
  wire [7:0] n6015;
  wire [7:0] n6016;
  wire [7:0] n6017;
  wire [7:0] n6018;
  wire [7:0] n6019;
  wire n6024;
  wire [7:0] n6025;
  wire n6026;
  wire n6027;
  wire [3:0] n6028;
  wire n6030;
  wire [3:0] n6031;
  wire [3:0] n6033;
  wire [3:0] n6034;
  wire n6036;
  wire [3:0] n6038;
  wire [3:0] n6040;
  wire [7:0] n6041;
  wire [7:0] n6042;
  wire [3:0] n6043;
  wire [3:0] n6044;
  wire [3:0] n6045;
  wire [3:0] n6046;
  wire [3:0] n6047;
  wire [7:0] n6048;
  wire [7:0] n6049;
  wire [31:0] n6050;
  wire n6052;
  wire [31:0] n6053;
  wire [31:0] n6055;
  wire [25:0] n6056;
  wire [7:0] n6057;
  wire [25:0] n6059;
  wire [7:0] n6061;
  wire n6067;
  wire [15:0] n6068;
  wire n6070;
  wire n6071;
  wire n6072;
  wire [7:0] n6073;
  wire n6076;
  wire n6077;
  wire n6078;
  wire n6079;
  wire n6084;
  wire n6085;
  wire n6086;
  wire n6088;
  wire n6090;
  wire n6091;
  wire n6093;
  wire n6095;
  wire n6096;
  wire n6098;
  wire n6099;
  wire n6100;
  wire n6101;
  wire n6102;
  wire n6105;
  wire n6107;
  wire n6108;
  wire n6110;
  wire [15:0] n6123;
  wire [15:0] n6125;
  wire [15:0] n6126;
  wire [15:0] n6127;
  wire [15:0] n6128;
  wire [15:0] n6129;
  wire [15:0] n6130;
  wire [15:0] n6131;
  wire [15:0] n6132;
  wire [15:0] n6133;
  wire [15:0] n6134;
  wire [15:0] n6135;
  wire [15:0] n6136;
  wire [15:0] n6137;
  wire [15:0] n6138;
  wire [15:0] n6139;
  wire [15:0] n6140;
  wire [15:0] n6141;
  wire [15:0] n6142;
  wire [15:0] n6143;
  wire [15:0] n6144;
  wire [15:0] n6145;
  wire [15:0] n6146;
  wire [15:0] n6147;
  wire [15:0] n6148;
  wire [15:0] n6149;
  wire n6150;
  wire n6151;
  wire n6152;
  wire [15:0] n6154;
  wire [15:0] n6155;
  wire n6156;
  wire [7:0] n6157;
  wire [7:0] n6158;
  wire [7:0] n6159;
  wire n6160;
  wire [15:0] n6162;
  wire [15:0] n6163;
  wire n6164;
  wire [7:0] n6165;
  wire [7:0] n6166;
  wire [7:0] n6167;
  wire n6168;
  wire [15:0] n6170;
  wire [15:0] n6171;
  wire n6172;
  wire [7:0] n6173;
  wire [7:0] n6174;
  wire [7:0] n6175;
  wire n6176;
  wire [15:0] n6178;
  wire [15:0] n6179;
  wire n6180;
  wire [7:0] n6181;
  wire [7:0] n6182;
  wire [7:0] n6183;
  wire n6184;
  wire [15:0] n6186;
  wire [15:0] n6187;
  wire n6188;
  wire [7:0] n6189;
  wire [7:0] n6190;
  wire [7:0] n6191;
  wire n6192;
  wire [15:0] n6194;
  wire [15:0] n6195;
  wire n6196;
  wire [7:0] n6197;
  wire [7:0] n6198;
  wire [7:0] n6199;
  wire n6200;
  wire [15:0] n6202;
  wire [15:0] n6203;
  wire n6204;
  wire [7:0] n6205;
  wire [7:0] n6206;
  wire [7:0] n6207;
  wire n6208;
  wire [15:0] n6210;
  wire [15:0] n6211;
  wire n6212;
  wire [7:0] n6213;
  wire [7:0] n6214;
  wire [7:0] n6215;
  wire n6216;
  wire [15:0] n6218;
  wire [15:0] n6219;
  wire n6220;
  wire [7:0] n6221;
  wire [7:0] n6222;
  wire [7:0] n6223;
  wire n6224;
  wire [15:0] n6226;
  wire [15:0] n6227;
  wire n6228;
  wire [7:0] n6229;
  wire [7:0] n6230;
  wire [7:0] n6231;
  wire n6232;
  wire [15:0] n6234;
  wire [15:0] n6235;
  wire n6236;
  wire [7:0] n6237;
  wire [7:0] n6238;
  wire [7:0] n6239;
  wire n6240;
  wire [15:0] n6242;
  wire [15:0] n6243;
  wire n6244;
  wire [7:0] n6245;
  wire [7:0] n6246;
  wire [7:0] n6247;
  wire n6248;
  wire [15:0] n6250;
  wire [15:0] n6251;
  wire n6252;
  wire [7:0] n6253;
  wire [7:0] n6254;
  wire [7:0] n6255;
  wire n6256;
  wire [15:0] n6258;
  wire [15:0] n6259;
  wire n6260;
  wire [7:0] n6261;
  wire [7:0] n6262;
  wire [7:0] n6263;
  wire n6264;
  wire [15:0] n6266;
  wire [15:0] n6267;
  wire n6268;
  wire [7:0] n6269;
  wire [7:0] n6270;
  wire [7:0] n6271;
  wire n6272;
  wire [15:0] n6274;
  wire [15:0] n6275;
  wire n6276;
  wire [7:0] n6277;
  wire [7:0] n6278;
  wire [7:0] n6279;
  wire n6280;
  wire [15:0] n6282;
  wire [15:0] n6283;
  wire n6284;
  wire [7:0] n6285;
  wire [7:0] n6286;
  wire [7:0] n6287;
  wire n6288;
  wire [15:0] n6290;
  wire [15:0] n6291;
  wire n6292;
  wire [7:0] n6293;
  wire [7:0] n6294;
  wire [7:0] n6295;
  wire n6296;
  wire [15:0] n6298;
  wire [15:0] n6299;
  wire n6300;
  wire [7:0] n6301;
  wire [7:0] n6302;
  wire [7:0] n6303;
  wire n6304;
  wire [15:0] n6306;
  wire [15:0] n6307;
  wire n6308;
  wire [7:0] n6309;
  wire [7:0] n6310;
  wire [7:0] n6311;
  wire n6312;
  wire [15:0] n6314;
  wire [15:0] n6315;
  wire n6316;
  wire [7:0] n6317;
  wire [7:0] n6318;
  wire [7:0] n6319;
  wire n6320;
  wire [15:0] n6322;
  wire [15:0] n6323;
  wire n6324;
  wire [7:0] n6325;
  wire [7:0] n6326;
  wire [7:0] n6327;
  wire n6328;
  wire [15:0] n6330;
  wire [15:0] n6331;
  wire n6332;
  wire [7:0] n6333;
  wire [7:0] n6334;
  wire [7:0] n6335;
  wire n6336;
  wire [15:0] n6338;
  wire [15:0] n6339;
  wire n6340;
  wire [7:0] n6341;
  wire [7:0] n6342;
  wire [7:0] n6343;
  wire [7:0] n6344;
  wire [7:0] n6345;
  wire [7:0] n6346;
  wire n6347;
  wire n6348;
  wire n6350;
  wire n6351;
  wire n6353;
  wire n6354;
  wire n6355;
  wire n6356;
  wire n6357;
  wire [2:0] n6359;
  wire n6361;
  wire [7:0] n6362;
  wire n6364;
  wire n6366;
  wire [2:0] n6369;
  wire [3:0] n6371;
  wire [1:0] n6373;
  wire [2:0] n6375;
  wire n6377;
  wire n6379;
  wire n6380;
  wire n6381;
  wire [31:0] n6382;
  wire [31:0] n6384;
  wire [1:0] n6385;
  wire [15:0] n6387;
  wire [2:0] n6389;
  wire [1:0] n6390;
  wire [15:0] n6391;
  wire [7:0] n6392;
  wire n6394;
  wire [15:0] n6395;
  wire n6397;
  wire n6399;
  wire n6401;
  wire [31:0] n6402;
  wire n6404;
  wire n6405;
  wire [2:0] n6408;
  wire [3:0] n6410;
  wire [15:0] n6411;
  wire [15:0] n6412;
  wire [2:0] n6414;
  wire n6415;
  wire [1:0] n6417;
  wire n6419;
  wire [31:0] n6420;
  wire n6422;
  wire [15:0] n6423;
  wire [15:0] n6424;
  wire [3:0] n6426;
  wire [1:0] n6428;
  wire n6430;
  wire [31:0] n6431;
  wire n6433;
  wire [15:0] n6434;
  wire [15:0] n6435;
  wire [3:0] n6437;
  wire [1:0] n6439;
  wire n6441;
  wire [31:0] n6442;
  wire n6444;
  wire n6446;
  wire [3:0] n6449;
  wire [15:0] n6450;
  wire [15:0] n6451;
  wire [3:0] n6452;
  wire [1:0] n6454;
  wire n6456;
  wire n6458;
  wire n6460;
  wire [31:0] n6461;
  wire n6463;
  wire [15:0] n6464;
  wire [15:0] n6465;
  wire [3:0] n6467;
  wire [1:0] n6469;
  wire n6471;
  wire [31:0] n6472;
  wire n6474;
  wire n6476;
  wire [3:0] n6479;
  wire [15:0] n6480;
  wire [15:0] n6481;
  wire [3:0] n6482;
  wire [1:0] n6484;
  wire n6486;
  wire [31:0] n6487;
  wire n6489;
  wire n6491;
  wire [3:0] n6494;
  wire [15:0] n6495;
  wire [15:0] n6496;
  wire [3:0] n6497;
  wire [1:0] n6499;
  wire n6501;
  wire n6503;
  wire [31:0] n6504;
  wire n6506;
  wire [15:0] n6507;
  wire [15:0] n6508;
  wire [3:0] n6510;
  wire [1:0] n6512;
  wire n6514;
  wire n6516;
  wire n6517;
  wire [31:0] n6518;
  wire [31:0] n6520;
  wire [31:0] n6522;
  wire [3:0] n6523;
  wire [3:0] n6525;
  wire [3:0] n6527;
  wire [31:0] n6529;
  wire [31:0] n6531;
  wire [31:0] n6533;
  wire [3:0] n6534;
  wire [3:0] n6536;
  wire [3:0] n6538;
  wire [31:0] n6540;
  wire n6542;
  wire [31:0] n6543;
  wire [31:0] n6545;
  wire [2:0] n6546;
  wire [2:0] n6549;
  wire [2:0] n6550;
  wire [4:0] n6552;
  wire [2:0] n6554;
  wire [1:0] n6556;
  wire [2:0] n6557;
  wire [63:0] n6558;
  wire [4:0] n6560;
  wire n6562;
  wire [11:0] n6563;
  wire [15:0] n6564;
  reg [15:0] n6566;
  wire [15:0] n6567;
  reg [15:0] n6569;
  wire [15:0] n6570;
  reg [15:0] n6572;
  wire [15:0] n6573;
  reg [15:0] n6575;
  wire [15:0] n6576;
  reg [15:0] n6578;
  wire [15:0] n6579;
  reg [15:0] n6581;
  wire [15:0] n6582;
  reg [15:0] n6584;
  wire [15:0] n6585;
  reg [15:0] n6587;
  reg [7:0] n6589;
  reg [7:0] n6591;
  reg [7:0] n6593;
  reg [2:0] n6596;
  reg [3:0] n6602;
  reg [1:0] n6607;
  reg [2:0] n6609;
  reg n6611;
  reg n6613;
  reg [63:0] n6615;
  reg [4:0] n6617;
  wire n6619;
  wire n6621;
  wire [2:0] n6623;
  wire n6625;
  wire [5:0] n6626;
  wire [15:0] n6627;
  reg [15:0] n6629;
  wire [15:0] n6630;
  reg [15:0] n6632;
  wire [15:0] n6633;
  reg [15:0] n6635;
  wire [15:0] n6636;
  reg [15:0] n6638;
  wire [15:0] n6639;
  reg [15:0] n6641;
  wire [15:0] n6642;
  reg [15:0] n6644;
  wire [15:0] n6645;
  reg [15:0] n6647;
  wire [15:0] n6648;
  reg [15:0] n6650;
  wire [15:0] n6651;
  reg [15:0] n6653;
  wire [15:0] n6654;
  reg [15:0] n6656;
  reg [7:0] n6658;
  reg [7:0] n6660;
  reg [7:0] n6662;
  reg n6664;
  reg [2:0] n6667;
  reg [3:0] n6669;
  reg [1:0] n6671;
  reg [15:0] n6673;
  reg [7:0] n6675;
  reg [7:0] n6677;
  reg [2:0] n6679;
  reg n6682;
  reg n6684;
  reg n6686;
  reg [63:0] n6688;
  reg [4:0] n6690;
  wire n6694;
  wire [15:0] n6696;
  wire [15:0] n6698;
  wire [15:0] n6700;
  wire [15:0] n6702;
  wire [1:0] n6705;
  wire [1:0] n6708;
  wire [1:0] n6709;
  wire n6710;
  wire n6711;
  wire n6712;
  wire n6713;
  wire n6714;
  wire n6715;
  wire n6716;
  wire n6719;
  wire n6722;
  wire [31:0] n6723;
  wire n6725;
  wire [31:0] n6726;
  wire n6728;
  wire n6729;
  wire n6730;
  wire [1:0] n6733;
  wire n6734;
  wire [1:0] n6737;
  wire [1:0] n6738;
  wire [31:0] n6739;
  wire n6741;
  wire [31:0] n6742;
  wire n6744;
  wire n6745;
  wire n6746;
  wire [1:0] n6749;
  wire n6750;
  wire [1:0] n6753;
  wire [1:0] n6754;
  wire n6756;
  wire n6758;
  wire n6760;
  wire n6762;
  wire [3:0] n6763;
  reg [1:0] n6769;
  wire [1:0] n6770;
  wire n6772;
  wire n6774;
  wire n6776;
  wire n6778;
  wire [3:0] n6779;
  reg [1:0] n6785;
  wire [1:0] n6786;
  wire n6787;
  wire n6788;
  wire n6789;
  wire n6790;
  wire n6791;
  wire n6792;
  wire n6793;
  wire n6796;
  wire n6798;
  wire n6799;
  wire n6800;
  wire n6801;
  wire n6802;
  wire n6803;
  wire n6804;
  wire n6805;
  wire n6808;
  wire n6810;
  wire n6811;
  wire n6812;
  wire n6813;
  wire n6814;
  wire n6815;
  wire n6816;
  wire n6817;
  wire n6820;
  wire n6822;
  wire n6823;
  wire n6824;
  wire n6825;
  wire n6826;
  wire n6827;
  wire n6828;
  wire n6829;
  wire n6832;
  wire n6834;
  wire [3:0] n6835;
  reg n6837;
  wire n6839;
  wire n6843;
  wire n6844;
  wire n6846;
  wire n6847;
  wire [15:0] n6848;
  wire n6850;
  wire [4:0] n6852;
  wire n6854;
  wire [4:0] n6856;
  wire [15:0] n6857;
  wire [4:0] n6858;
  wire n6861;
  wire [15:0] n6862;
  wire [4:0] n6864;
  wire n6866;
  wire n6868;
  wire [15:0] n6869;
  wire [31:0] n6870;
  wire n6872;
  wire [15:0] n6874;
  wire [31:0] n6876;
  wire n6878;
  wire [31:0] n6879;
  wire [31:0] n6880;
  wire n6881;
  wire [15:0] n6882;
  wire [15:0] n6884;
  wire [15:0] n6885;
  wire [15:0] n6886;
  wire [1:0] n6887;
  wire [15:0] n6888;
  wire n6890;
  wire n6891;
  wire n6892;
  wire [15:0] n6893;
  wire [30:0] n6894;
  wire [31:0] n6895;
  wire [31:0] n6897;
  wire [7:0] n6898;
  wire [15:0] n6899;
  wire [30:0] n6900;
  wire [30:0] n6902;
  wire [15:0] n6903;
  wire n6905;
  wire [15:0] n6906;
  wire [15:0] n6907;
  wire [4:0] n6910;
  wire n6914;
  wire n6916;
  wire [4:0] n6918;
  wire [2:0] n6920;
  wire n6921;
  wire [15:0] n6922;
  wire [15:0] n6923;
  wire [4:0] n6924;
  wire n6925;
  wire [7:0] n6927;
  wire [7:0] n6928;
  wire n6930;
  wire n6932;
  wire n6934;
  wire [4:0] n6937;
  wire [31:0] n6939;
  wire n6941;
  wire n6943;
  wire n6944;
  wire [4:0] n6946;
  wire [31:0] n6947;
  wire n6949;
  wire n6951;
  wire n6952;
  wire [4:0] n6954;
  wire n6956;
  wire [30:0] n6957;
  wire [31:0] n6958;
  wire [31:0] n6959;
  wire [31:0] n6960;
  wire [30:0] n6961;
  wire [15:0] n6962;
  wire [15:0] n6963;
  wire [15:0] n6964;
  wire [15:0] n6965;
  wire n6967;
  wire n6969;
  wire n6971;
  wire n6972;
  wire [30:0] n6973;
  wire [31:0] n6974;
  wire [7:0] n6975;
  wire [31:0] n6976;
  wire [31:0] n6977;
  wire [30:0] n6978;
  wire [15:0] n6979;
  wire [15:0] n6981;
  wire [15:0] n6982;
  wire [31:0] n6983;
  wire n6985;
  wire [15:0] n6987;
  wire [31:0] n6989;
  wire n6991;
  wire [31:0] n6992;
  wire [31:0] n6993;
  wire n6994;
  wire [15:0] n6995;
  wire [15:0] n6996;
  wire [15:0] n6998;
  wire [15:0] n6999;
  wire [15:0] n7000;
  wire [1:0] n7001;
  wire [15:0] n7002;
  wire [7:0] n7003;
  wire [15:0] n7004;
  wire [4:0] n7007;
  wire n7009;
  wire n7010;
  wire [15:0] n7011;
  wire [15:0] n7012;
  wire n7015;
  wire n7018;
  wire [15:0] n7020;
  wire [15:0] n7021;
  wire [15:0] n7022;
  wire [15:0] n7023;
  wire [15:0] n7024;
  wire [15:0] n7025;
  wire [15:0] n7026;
  wire [7:0] n7028;
  wire n7030;
  wire n7031;
  wire n7033;
  wire n7034;
  wire n7035;
  wire n7036;
  wire n7037;
  wire n7039;
  wire [1:0] n7040;
  wire n7042;
  wire [2:0] n7043;
  wire n7045;
  wire [3:0] n7046;
  wire n7048;
  wire [3:0] n7049;
  wire n7050;
  wire n7051;
  wire n7052;
  reg n7054;
  wire n7055;
  wire n7056;
  wire n7057;
  reg n7060;
  wire n7061;
  wire n7062;
  reg n7065;
  wire n7066;
  reg n7069;
  wire [31:0] n7074;
  wire n7076;
  wire [31:0] n7077;
  wire [31:0] n7078;
  wire n7079;
  wire n7080;
  wire [3:0] n7082;
  wire n7083;
  wire n7084;
  wire n7085;
  wire [15:0] n7086;
  wire [30:0] n7087;
  wire [30:0] n7089;
  wire [15:0] n7090;
  wire [15:0] n7091;
  wire [30:0] n7092;
  wire [31:0] n7093;
  wire [31:0] n7095;
  wire [7:0] n7096;
  wire [15:0] n7097;
  wire [30:0] n7098;
  wire [31:0] n7099;
  wire [31:0] n7101;
  wire n7103;
  wire [4:0] n7106;
  wire [4:0] n7109;
  wire [7:0] n7111;
  wire [15:0] n7112;
  wire [7:0] n7113;
  wire [4:0] n7114;
  wire [7:0] n7115;
  wire [15:0] n7116;
  wire [7:0] n7117;
  wire n7120;
  wire n7124;
  wire n7125;
  wire n7127;
  wire [4:0] n7129;
  wire n7131;
  wire n7133;
  wire n7134;
  wire [4:0] n7136;
  wire n7138;
  wire [4:0] n7139;
  wire n7141;
  wire [15:0] n7142;
  wire n7145;
  wire [15:0] n7147;
  wire [15:0] n7148;
  wire [7:0] n7150;
  wire n7151;
  wire [4:0] n7152;
  wire n7153;
  wire [15:0] n7154;
  wire n7155;
  wire [7:0] n7156;
  wire n7158;
  wire n7160;
  wire [31:0] n7161;
  wire n7163;
  wire [31:0] n7164;
  wire [31:0] n7166;
  wire [2:0] n7167;
  wire [31:0] n7168;
  wire n7170;
  wire [31:0] n7171;
  wire [31:0] n7173;
  wire [1:0] n7174;
  wire [1:0] n7176;
  wire [4:0] n7179;
  wire [2:0] n7180;
  wire [1:0] n7181;
  wire n7183;
  wire n7185;
  wire n7186;
  wire n7187;
  wire n7188;
  wire [15:0] n7189;
  wire [15:0] n7190;
  wire [4:0] n7192;
  wire n7194;
  wire n7196;
  wire n7198;
  wire n7199;
  wire n7200;
  wire n7201;
  wire n7203;
  wire n7204;
  wire n7206;
  wire n7208;
  wire [6:0] n7209;
  wire [4:0] n7212;
  wire n7214;
  wire n7215;
  wire n7216;
  wire n7218;
  wire n7220;
  wire n7221;
  wire n7223;
  wire n7224;
  wire n7226;
  wire n7227;
  wire n7229;
  wire n7230;
  localparam [3:0] n7231 = 4'b0000;
  wire n7232;
  wire n7233;
  wire n7235;
  wire n7236;
  wire [2:0] n7237;
  wire n7239;
  wire [7:0] n7240;
  wire [7:0] n7241;
  wire [7:0] n7242;
  wire [4:0] n7244;
  wire n7245;
  wire [7:0] n7246;
  wire [7:0] n7247;
  wire n7248;
  wire n7249;
  wire [7:0] n7250;
  wire [4:0] n7251;
  wire n7253;
  wire n7254;
  wire n7255;
  wire n7256;
  wire n7257;
  wire [4:0] n7259;
  wire n7261;
  wire [16:0] n7262;
  wire [7:0] n7264;
  reg [7:0] n7266;
  wire [7:0] n7268;
  reg [7:0] n7270;
  reg [15:0] n7272;
  reg [15:0] n7274;
  reg [15:0] n7276;
  reg [15:0] n7278;
  wire [15:0] n7279;
  reg [15:0] n7281;
  reg [15:0] n7283;
  reg n7285;
  reg [7:0] n7287;
  reg n7289;
  reg [4:0] n7297;
  reg [15:0] n7299;
  reg [15:0] n7301;
  reg [2:0] n7304;
  reg [1:0] n7306;
  reg n7308;
  reg n7310;
  reg n7312;
  reg [1:0] n7314;
  reg [1:0] n7316;
  reg [1:0] n7318;
  reg [1:0] n7320;
  reg [15:0] n7322;
  reg [15:0] n7324;
  reg [15:0] n7326;
  reg [7:0] n7328;
  reg [7:0] n7330;
  reg [15:0] n7332;
  reg [7:0] n7334;
  reg [7:0] n7336;
  reg n7341;
  reg n7345;
  reg n7348;
  reg n7352;
  reg n7357;
  wire n7366;
  wire n7367;
  wire [15:0] n7369;
  wire n7371;
  wire [30:0] n7372;
  wire [31:0] n7373;
  wire [31:0] n7375;
  wire [31:0] n7377;
  wire [10:0] n7378;
  wire [10:0] n7379;
  wire n7381;
  wire [30:0] n7382;
  wire [31:0] n7383;
  wire [31:0] n7385;
  wire [31:0] n7387;
  wire [10:0] n7388;
  wire [10:0] n7389;
  wire n7390;
  wire [1:0] n7392;
  wire [15:0] n7393;
  wire [15:0] n7394;
  wire n7395;
  wire n7396;
  wire n7397;
  wire n7399;
  wire [2:0] n7401;
  wire n7403;
  wire n7404;
  wire [11:0] n7406;
  wire n7408;
  wire n7409;
  wire [8:0] n7410;
  wire [11:0] n7412;
  wire n7414;
  wire [1:0] n7415;
  wire [9:0] n7416;
  wire [11:0] n7418;
  wire n7420;
  wire [2:0] n7421;
  wire [10:0] n7422;
  wire [11:0] n7424;
  wire n7426;
  wire [3:0] n7427;
  wire [11:0] n7428;
  wire n7430;
  wire [4:0] n7431;
  reg [11:0] n7432;
  wire [31:0] n7433;
  wire [31:0] n7435;
  wire [3:0] n7436;
  wire [31:0] n7437;
  wire n7439;
  wire [2:0] n7442;
  wire [11:0] n7443;
  wire [3:0] n7444;
  wire [2:0] n7445;
  wire n7447;
  wire [31:0] n7448;
  wire n7450;
  wire [31:0] n7451;
  wire n7453;
  wire n7454;
  wire [31:0] n7455;
  wire n7457;
  wire n7458;
  wire [1:0] n7461;
  wire [1:0] n7462;
  wire [31:0] n7463;
  wire n7465;
  wire [31:0] n7466;
  wire n7468;
  wire n7469;
  wire [31:0] n7470;
  wire n7472;
  wire [3:0] n7473;
  wire [30:0] n7474;
  wire [31:0] n7475;
  wire [31:0] n7477;
  wire [31:0] n7478;
  wire [31:0] n7479;
  wire [10:0] n7480;
  wire [6:0] n7481;
  wire [11:0] n7483;
  wire [31:0] n7484;
  wire [31:0] n7486;
  wire [3:0] n7487;
  wire [31:0] n7488;
  wire [31:0] n7490;
  wire [10:0] n7491;
  wire [31:0] n7492;
  wire [31:0] n7494;
  wire n7496;
  wire [2:0] n7499;
  wire [11:0] n7500;
  wire [3:0] n7501;
  wire [10:0] n7502;
  wire [10:0] n7503;
  wire [2:0] n7505;
  wire n7506;
  wire n7507;
  wire n7508;
  wire n7509;
  wire [2:0] n7511;
  wire n7514;
  wire n7516;
  wire n7518;
  wire [3:0] n7519;
  wire n7521;
  wire [31:0] n7522;
  wire n7524;
  wire n7525;
  wire n7527;
  wire n7529;
  wire n7531;
  wire [3:0] n7532;
  reg n7535;
  reg [3:0] n7539;
  reg n7541;
  wire [31:0] n7542;
  wire n7544;
  wire [2:0] n7547;
  wire n7548;
  wire n7549;
  wire n7550;
  wire n7551;
  wire [3:0] n7552;
  wire [1:0] n7553;
  wire n7554;
  wire n7555;
  wire [2:0] n7556;
  wire n7559;
  wire n7560;
  wire [31:0] n7561;
  wire [31:0] n7562;
  wire n7563;
  wire [31:0] n7564;
  wire [31:0] n7565;
  wire [31:0] n7566;
  wire [10:0] n7567;
  wire [10:0] n7569;
  wire [2:0] n7571;
  wire [31:0] n7572;
  wire n7574;
  wire [31:0] n7575;
  wire n7577;
  wire n7578;
  wire n7579;
  wire [10:0] n7580;
  wire [11:0] n7582;
  wire n7584;
  wire [9:0] n7585;
  wire [11:0] n7587;
  wire n7589;
  wire [8:0] n7590;
  wire [11:0] n7592;
  wire n7594;
  wire [7:0] n7595;
  wire [11:0] n7597;
  wire n7599;
  wire [3:0] n7600;
  reg [11:0] n7602;
  wire [31:0] n7603;
  wire [31:0] n7604;
  wire [31:0] n7605;
  wire [3:0] n7606;
  wire [31:0] n7607;
  wire [31:0] n7608;
  wire n7609;
  wire [31:0] n7610;
  wire [31:0] n7611;
  wire [31:0] n7612;
  wire [10:0] n7613;
  wire [10:0] n7614;
  wire [31:0] n7615;
  wire [31:0] n7616;
  wire [31:0] n7617;
  wire n7619;
  wire [2:0] n7621;
  wire [11:0] n7622;
  wire [3:0] n7623;
  wire n7624;
  wire n7625;
  wire n7626;
  wire n7628;
  wire [1:0] n7629;
  wire n7631;
  wire [2:0] n7632;
  wire n7634;
  wire [3:0] n7635;
  wire n7637;
  wire [3:0] n7638;
  wire n7639;
  wire n7640;
  wire n7641;
  reg n7643;
  wire n7644;
  wire n7645;
  wire n7646;
  reg n7649;
  wire n7650;
  wire n7651;
  reg n7654;
  wire n7655;
  reg n7658;
  wire [31:0] n7663;
  wire n7665;
  wire [31:0] n7667;
  wire [31:0] n7668;
  wire n7669;
  wire [3:0] n7671;
  wire n7672;
  wire n7673;
  wire [3:0] n7674;
  wire [3:0] n7677;
  wire n7681;
  wire [3:0] n7683;
  wire [31:0] n7684;
  wire n7686;
  wire n7687;
  wire [3:0] n7688;
  wire [3:0] n7691;
  wire [3:0] n7694;
  wire n7695;
  wire [3:0] n7696;
  wire n7698;
  wire n7699;
  wire n7700;
  wire n7701;
  wire [10:0] n7702;
  wire [3:0] n7703;
  wire n7704;
  wire n7705;
  wire [2:0] n7706;
  wire n7709;
  wire n7710;
  wire n7711;
  wire n7712;
  wire n7713;
  wire n7714;
  wire n7715;
  wire n7716;
  wire n7719;
  wire [4:0] n7720;
  wire [15:0] n7721;
  reg [15:0] n7723;
  reg n7725;
  reg [11:0] n7727;
  reg [3:0] n7729;
  reg [10:0] n7731;
  reg [3:0] n7733;
  reg [1:0] n7735;
  reg [10:0] n7737;
  reg n7739;
  reg n7741;
  reg [2:0] n7744;
  wire [15:0] n7749;
  wire [15:0] n7750;
  wire n7751;
  wire [11:0] n7752;
  wire [3:0] n7753;
  wire [10:0] n7754;
  wire [3:0] n7755;
  wire [1:0] n7756;
  wire [10:0] n7757;
  wire n7758;
  wire n7759;
  wire [2:0] n7760;
  wire [15:0] n7763;
  wire [15:0] n7764;
  wire n7766;
  wire [11:0] n7767;
  wire [3:0] n7769;
  wire [10:0] n7771;
  wire [3:0] n7773;
  wire [1:0] n7775;
  wire [10:0] n7776;
  wire n7777;
  wire n7779;
  wire [2:0] n7781;
  wire [30:0] n7784;
  wire [31:0] n7785;
  wire [31:0] n7786;
  wire [31:0] n7788;
  wire [31:0] n7789;
  wire [30:0] n7790;
  wire [31:0] n7791;
  wire [15:0] n7792;
  wire [30:0] n7793;
  wire [31:0] n7794;
  wire [31:0] n7795;
  wire [31:0] n7797;
  wire [31:0] n7798;
  wire n7800;
  wire [30:0] n7801;
  wire [31:0] n7802;
  wire [31:0] n7803;
  wire [31:0] n7805;
  wire [31:0] n7806;
  wire [30:0] n7807;
  wire [31:0] n7808;
  wire [15:0] n7809;
  wire [15:0] n7810;
  wire n7812;
  wire [7:0] n7814;
  wire [1:0] n7816;
  wire [1:0] n7818;
  wire [30:0] n7819;
  wire [31:0] n7820;
  wire [30:0] n7821;
  wire [31:0] n7822;
  wire [31:0] n7824;
  wire [31:0] n7825;
  wire [30:0] n7826;
  wire [15:0] n7827;
  wire [30:0] n7828;
  wire [31:0] n7829;
  wire [30:0] n7830;
  wire [31:0] n7831;
  wire [31:0] n7833;
  wire [31:0] n7834;
  wire [30:0] n7835;
  wire [15:0] n7836;
  wire [31:0] n7837;
  wire [31:0] n7839;
  wire [15:0] n7840;
  wire n7842;
  wire [3:0] n7844;
  wire [3:0] n7846;
  wire [30:0] n7849;
  wire [31:0] n7850;
  wire [31:0] n7852;
  wire [15:0] n7853;
  wire [31:0] n7854;
  wire [31:0] n7856;
  wire n7857;
  localparam [1:0] n7859 = 2'b00;
  wire [31:0] n7862;
  wire [31:0] n7864;
  wire [15:0] n7865;
  wire [31:0] n7866;
  wire [31:0] n7868;
  wire n7869;
  localparam [1:0] n7871 = 2'b00;
  wire n7875;
  wire [31:0] n7876;
  wire [31:0] n7878;
  wire [15:0] n7879;
  wire [31:0] n7880;
  wire [31:0] n7882;
  wire n7883;
  localparam [1:0] n7885 = 2'b00;
  wire n7889;
  wire n7891;
  wire n7893;
  wire n7894;
  wire n7896;
  wire n7897;
  wire [31:0] n7898;
  wire [31:0] n7900;
  wire [15:0] n7901;
  wire [31:0] n7902;
  wire [31:0] n7904;
  wire n7905;
  localparam [1:0] n7907 = 2'b00;
  wire [1:0] n7911;
  wire n7913;
  wire n7915;
  wire n7916;
  wire [31:0] n7917;
  wire [31:0] n7919;
  wire [15:0] n7920;
  wire [31:0] n7921;
  wire [31:0] n7923;
  wire n7924;
  localparam [1:0] n7926 = 2'b00;
  wire [1:0] n7930;
  wire n7932;
  wire n7934;
  wire n7936;
  wire n7937;
  wire [31:0] n7938;
  wire [31:0] n7940;
  wire [15:0] n7941;
  wire [31:0] n7942;
  wire [31:0] n7944;
  wire n7945;
  localparam [1:0] n7947 = 2'b00;
  wire [1:0] n7951;
  wire n7953;
  wire [31:0] n7954;
  wire [31:0] n7956;
  wire [15:0] n7957;
  wire [31:0] n7958;
  wire [31:0] n7960;
  wire n7961;
  localparam [1:0] n7963 = 2'b00;
  wire [1:0] n7967;
  wire n7969;
  wire n7971;
  wire [31:0] n7972;
  wire [31:0] n7974;
  wire [15:0] n7975;
  wire [31:0] n7976;
  wire [31:0] n7978;
  wire n7979;
  localparam [1:0] n7981 = 2'b00;
  wire [1:0] n7985;
  wire n7987;
  wire [31:0] n7988;
  wire [31:0] n7990;
  wire [15:0] n7991;
  wire [31:0] n7992;
  wire [31:0] n7994;
  wire n7995;
  localparam [1:0] n7997 = 2'b00;
  wire [1:0] n8001;
  wire n8003;
  wire n8005;
  wire [31:0] n8006;
  wire [31:0] n8008;
  wire [15:0] n8009;
  wire [31:0] n8010;
  wire [31:0] n8012;
  wire n8013;
  localparam [1:0] n8015 = 2'b00;
  wire [1:0] n8019;
  wire n8021;
  wire n8023;
  wire [31:0] n8024;
  wire [31:0] n8026;
  wire [15:0] n8027;
  wire [31:0] n8028;
  wire [31:0] n8030;
  wire n8031;
  localparam [1:0] n8033 = 2'b00;
  wire [1:0] n8037;
  wire n8039;
  wire n8041;
  wire n8042;
  wire [31:0] n8043;
  wire [31:0] n8045;
  wire [15:0] n8046;
  wire [31:0] n8047;
  wire [31:0] n8049;
  wire n8050;
  localparam [1:0] n8052 = 2'b00;
  wire [1:0] n8056;
  wire n8058;
  wire n8060;
  wire [31:0] n8061;
  wire [31:0] n8063;
  wire [15:0] n8064;
  wire [31:0] n8065;
  wire [31:0] n8067;
  wire n8068;
  localparam [1:0] n8070 = 2'b00;
  wire [1:0] n8074;
  wire n8076;
  wire n8078;
  wire n8079;
  wire [31:0] n8080;
  wire [31:0] n8082;
  wire [15:0] n8083;
  wire [31:0] n8084;
  wire [31:0] n8086;
  wire n8087;
  localparam [1:0] n8089 = 2'b00;
  wire [1:0] n8093;
  wire n8095;
  wire [7:0] n8096;
  reg [1:0] n8098;
  reg [1:0] n8101;
  wire n8103;
  wire [1:0] n8105;
  wire [7:0] n8106;
  wire [7:0] n8107;
  wire [15:0] n8108;
  wire [15:0] n8109;
  wire [15:0] n8110;
  wire [15:0] n8111;
  wire [1:0] n8112;
  wire [1:0] n8113;
  wire n8114;
  wire n8115;
  wire n8117;
  wire n8119;
  wire n8120;
  wire n8122;
  wire n8125;
  wire [44:0] n8126;
  wire [44:0] n8127;
  wire n8130;
  wire n8131;
  wire n8132;
  wire n8133;
  wire n8135;
  wire n8137;
  wire n8138;
  wire n8140;
  wire n8143;
  wire [44:0] n8144;
  wire [44:0] n8145;
  wire n8148;
  wire [7:0] n8149;
  wire [1:0] n8150;
  wire [1:0] n8151;
  wire n8153;
  wire [7:0] n8154;
  wire [1:0] n8155;
  wire [1:0] n8156;
  wire n8157;
  wire n8159;
  wire n8160;
  wire [7:0] n8161;
  wire [1:0] n8162;
  wire [1:0] n8163;
  wire n8164;
  wire n8166;
  wire n8167;
  wire [7:0] n8168;
  wire [1:0] n8169;
  wire [1:0] n8170;
  wire [44:0] n8171;
  wire n8172;
  wire [15:0] n8174;
  wire [15:0] n8175;
  wire [15:0] n8176;
  wire [15:0] n8177;
  wire [15:0] n8178;
  wire [15:0] n8179;
  wire [15:0] n8180;
  wire [15:0] n8181;
  wire [15:0] n8182;
  wire [15:0] n8183;
  wire [15:0] n8184;
  wire [15:0] n8185;
  wire [15:0] n8186;
  wire [15:0] n8187;
  wire [15:0] n8188;
  wire [15:0] n8189;
  wire [15:0] n8190;
  wire [15:0] n8191;
  wire [15:0] n8192;
  wire [15:0] n8193;
  wire [15:0] n8194;
  wire [15:0] n8195;
  wire [15:0] n8196;
  wire [15:0] n8197;
  wire [15:0] n8198;
  wire [15:0] n8199;
  wire [15:0] n8200;
  wire [7:0] n8201;
  wire [7:0] n8202;
  wire [7:0] n8203;
  wire n8204;
  wire [2:0] n8205;
  wire [3:0] n8206;
  wire [1:0] n8207;
  wire [15:0] n8208;
  wire n8209;
  wire [7:0] n8210;
  wire [7:0] n8211;
  wire [7:0] n8212;
  wire [2:0] n8213;
  wire n8214;
  wire n8215;
  wire n8216;
  wire n8217;
  wire n8218;
  wire [63:0] n8219;
  wire [4:0] n8220;
  wire [15:0] n8221;
  wire [15:0] n8222;
  wire [2:0] n8223;
  wire [1:0] n8224;
  wire n8225;
  wire n8226;
  wire n8227;
  wire [1:0] n8228;
  wire [1:0] n8229;
  wire [1:0] n8230;
  wire [1:0] n8231;
  wire [15:0] n8232;
  wire [15:0] n8233;
  wire [15:0] n8234;
  wire [7:0] n8235;
  wire [7:0] n8236;
  wire [15:0] n8237;
  wire [7:0] n8238;
  wire [7:0] n8239;
  wire n8240;
  wire n8241;
  wire n8242;
  wire n8243;
  wire [11:0] n8244;
  wire [3:0] n8245;
  wire [10:0] n8246;
  wire [3:0] n8247;
  wire [1:0] n8248;
  wire [10:0] n8249;
  wire n8250;
  wire n8251;
  wire [2:0] n8252;
  wire n8253;
  wire n8254;
  wire n8255;
  wire n8256;
  wire n8257;
  wire n8258;
  wire n8259;
  wire n8260;
  wire n8261;
  wire n8262;
  wire n8263;
  wire [7:0] n8264;
  wire [1:0] n8265;
  wire [1:0] n8266;
  wire [15:0] n8267;
  wire n8268;
  wire [44:0] n8269;
  wire n8270;
  wire [15:0] n8277;
  wire [15:0] n8278;
  wire [15:0] n8279;
  wire [15:0] n8280;
  wire [15:0] n8281;
  wire [15:0] n8282;
  wire [15:0] n8283;
  wire [15:0] n8284;
  wire [15:0] n8285;
  wire [15:0] n8286;
  wire [15:0] n8287;
  wire [15:0] n8288;
  wire [15:0] n8289;
  wire [15:0] n8290;
  wire [15:0] n8291;
  wire [15:0] n8292;
  wire [15:0] n8293;
  wire [15:0] n8294;
  wire [15:0] n8295;
  wire [15:0] n8296;
  wire [15:0] n8297;
  wire [15:0] n8298;
  wire [15:0] n8299;
  wire [15:0] n8300;
  wire [15:0] n8301;
  wire [15:0] n8302;
  wire [15:0] n8303;
  wire [15:0] n8304;
  wire [15:0] n8305;
  wire [15:0] n8306;
  wire [15:0] n8307;
  wire [15:0] n8308;
  wire [15:0] n8309;
  wire [15:0] n8310;
  wire [15:0] n8311;
  wire [7:0] n8312;
  wire [7:0] n8313;
  wire [7:0] n8314;
  wire n8316;
  wire [2:0] n8318;
  wire [3:0] n8319;
  wire [1:0] n8320;
  wire [15:0] n8321;
  wire n8322;
  wire [7:0] n8323;
  wire [7:0] n8324;
  wire [7:0] n8325;
  wire [2:0] n8326;
  wire n8327;
  wire n8328;
  wire n8329;
  wire n8330;
  wire n8331;
  wire [63:0] n8332;
  wire [4:0] n8334;
  wire [15:0] n8335;
  wire [15:0] n8336;
  wire [2:0] n8337;
  wire [1:0] n8338;
  wire n8339;
  wire n8340;
  wire n8341;
  wire [1:0] n8342;
  wire [1:0] n8343;
  wire [1:0] n8344;
  wire [1:0] n8345;
  wire [15:0] n8346;
  wire [15:0] n8347;
  wire [15:0] n8348;
  wire [7:0] n8349;
  wire [7:0] n8350;
  wire [15:0] n8351;
  wire [7:0] n8352;
  wire [7:0] n8353;
  wire n8354;
  wire n8355;
  wire n8357;
  wire n8358;
  wire [11:0] n8359;
  wire [3:0] n8360;
  wire [10:0] n8361;
  wire [3:0] n8362;
  wire [1:0] n8363;
  wire [10:0] n8364;
  wire n8365;
  wire n8366;
  wire [2:0] n8367;
  wire n8368;
  wire [7:0] n8369;
  wire [15:0] n8370;
  wire [15:0] n8371;
  wire [15:0] n8372;
  wire [15:0] n8373;
  wire [1:0] n8374;
  wire [1:0] n8375;
  wire n8376;
  wire n8377;
  wire n8378;
  wire [7:0] n8379;
  wire [1:0] n8380;
  wire [1:0] n8381;
  wire [15:0] n8382;
  wire [15:0] n8383;
  wire [44:0] n8384;
  wire n8385;
  wire n8495;
  wire n8497;
  wire n8499;
  wire n8500;
  wire n8501;
  wire \ireadfifo.full ;
  wire \iwritefifo.full ;
  wire [15:0] n8509;
  wire [7:0] n8510;
  wire [1:0] n8511;
  wire n8512;
  wire [1:0] n8513;
  wire [15:0] n8514;
  wire [15:0] n8519;
  wire n8520;
  wire n8521;
  wire n8523;
  wire n8525;
  wire [3:0] n8527;
  wire n8528;
  wire n8529;
  wire n8530;
  wire n8531;
  wire n8532;
  wire n8533;
  wire n8534;
  wire n8535;
  wire n8536;
  wire n8538;
  wire n8539;
  wire n8540;
  wire n8542;
  wire n8545;
  wire [2:0] n8547;
  wire n8549;
  wire n8551;
  wire n8552;
  wire n8554;
  wire n8556;
  wire n8557;
  wire [2:0] n8560;
  wire [2:0] n8562;
  wire [15:0] n8563;
  wire n8565;
  wire [2:0] n8566;
  wire [15:0] n8567;
  wire n8569;
  wire [7:0] n8570;
  wire n8572;
  wire [2:0] n8573;
  wire [15:0] n8574;
  wire n8575;
  wire n8576;
  wire n8578;
  wire [2:0] n8580;
  wire [15:0] n8581;
  wire [1:0] n8583;
  wire n8584;
  wire [7:0] n8585;
  wire n8587;
  wire [2:0] n8589;
  wire [15:0] n8590;
  wire [1:0] n8591;
  wire n8592;
  wire [7:0] n8593;
  wire n8595;
  wire [2:0] n8596;
  wire [15:0] n8597;
  wire [1:0] n8598;
  wire n8599;
  wire [7:0] n8600;
  wire n8602;
  wire [2:0] n8605;
  wire n8607;
  wire n8608;
  wire n8609;
  wire [15:0] n8611;
  wire [15:0] n8613;
  wire [31:0] n8614;
  wire n8616;
  wire [31:0] n8617;
  wire [31:0] n8619;
  wire [1:0] n8620;
  wire [2:0] n8623;
  wire [1:0] n8624;
  wire [7:0] n8625;
  wire n8628;
  wire [2:0] n8629;
  wire [15:0] n8630;
  wire [15:0] n8631;
  wire n8632;
  wire [7:0] n8633;
  wire n8635;
  wire [2:0] n8637;
  wire [15:0] n8638;
  wire [15:0] n8639;
  wire [1:0] n8640;
  wire n8642;
  wire n8644;
  wire n8645;
  wire n8646;
  wire n8647;
  wire [3:0] n8648;
  wire [3:0] n8649;
  wire [3:0] n8650;
  wire [3:0] n8651;
  wire [3:0] n8652;
  wire n8653;
  wire [3:0] n8654;
  wire [3:0] n8655;
  wire [3:0] n8656;
  wire [3:0] n8657;
  wire [3:0] n8658;
  wire n8659;
  wire [3:0] n8660;
  wire [3:0] n8661;
  wire [3:0] n8662;
  wire n8663;
  wire [3:0] n8664;
  wire [3:0] n8665;
  wire [3:0] n8666;
  wire [7:0] n8667;
  wire [7:0] n8668;
  wire [7:0] n8669;
  wire n8671;
  wire n8674;
  wire [2:0] n8677;
  wire n8679;
  wire [2:0] n8680;
  wire n8682;
  wire [7:0] n8683;
  wire n8685;
  wire n8686;
  wire n8687;
  wire n8688;
  wire n8689;
  wire n8691;
  wire n8693;
  wire n8694;
  wire [2:0] n8697;
  wire [2:0] n8698;
  wire [15:0] n8699;
  wire n8701;
  wire n8703;
  wire n8704;
  wire n8705;
  wire n8707;
  wire n8708;
  wire [3:0] n8709;
  wire n8710;
  wire n8711;
  wire [3:0] n8712;
  wire [3:0] n8713;
  wire n8714;
  wire [3:0] n8715;
  wire n8716;
  wire n8717;
  wire [3:0] n8718;
  wire [3:0] n8719;
  wire [3:0] n8720;
  wire n8722;
  wire [3:0] n8723;
  wire [3:0] n8724;
  wire [3:0] n8725;
  wire n8726;
  wire [3:0] n8727;
  wire n8730;
  wire [2:0] n8732;
  wire n8734;
  wire [7:0] n8735;
  wire [7:0] n8736;
  wire n8737;
  wire n8740;
  wire [7:0] n8741;
  reg [7:0] n8743;
  reg n8746;
  reg n8750;
  reg [2:0] n8755;
  reg [15:0] n8757;
  reg [15:0] n8759;
  reg [1:0] n8761;
  reg n8763;
  reg [7:0] n8765;
  reg [3:0] n8767;
  wire [7:0] n8770;
  wire n8771;
  wire n8772;
  wire [2:0] n8773;
  wire [15:0] n8774;
  wire [15:0] n8775;
  wire [1:0] n8776;
  wire n8777;
  wire [7:0] n8778;
  wire [3:0] n8779;
  wire [7:0] n8781;
  wire n8782;
  wire n8783;
  wire [2:0] n8785;
  wire [15:0] n8786;
  wire [15:0] n8787;
  wire [1:0] n8788;
  wire n8789;
  wire [7:0] n8790;
  wire [3:0] n8791;
  wire [47:0] n8805;
  wire [439:0] n8806;
  wire [383:0] n8807;
  wire [383:0] n8808;
  wire [383:0] n8809;
  reg [7:0] n8810;
  reg [15:0] n8811;
  reg [15:0] n8812;
  reg [15:0] n8813;
  reg [15:0] n8814;
  reg [15:0] n8815;
  reg [15:0] n8816;
  reg [15:0] n8817;
  reg [15:0] n8818;
  reg [15:0] n8819;
  reg [15:0] n8820;
  reg [15:0] n8821;
  reg [15:0] n8822;
  reg [15:0] n8823;
  reg [15:0] n8824;
  reg [15:0] n8825;
  reg [15:0] n8826;
  reg [15:0] n8827;
  reg [15:0] n8828;
  reg [15:0] n8829;
  reg [15:0] n8830;
  reg [15:0] n8831;
  reg [15:0] n8832;
  reg [15:0] n8833;
  reg [15:0] n8834;
  reg [7:0] n8835;
  reg [7:0] n8836;
  reg [7:0] n8837;
  reg n8838;
  reg n8839;
  reg [2:0] n8840;
  reg [3:0] n8841;
  reg [1:0] n8842;
  reg [15:0] n8843;
  reg n8844;
  reg [7:0] n8845;
  reg [7:0] n8846;
  reg [7:0] n8847;
  reg [2:0] n8848;
  reg n8849;
  reg n8850;
  reg n8851;
  reg n8852;
  reg n8853;
  reg [63:0] n8854;
  reg [4:0] n8855;
  reg [15:0] n8856;
  reg [15:0] n8857;
  reg [15:0] n8858;
  reg [15:0] n8859;
  reg [2:0] n8860;
  reg [1:0] n8861;
  reg n8862;
  reg n8863;
  reg n8864;
  reg [1:0] n8865;
  reg [1:0] n8866;
  reg [1:0] n8867;
  reg [1:0] n8868;
  reg [15:0] n8869;
  reg [15:0] n8870;
  reg [15:0] n8871;
  reg [7:0] n8872;
  reg [7:0] n8873;
  reg [15:0] n8874;
  reg [7:0] n8875;
  reg [7:0] n8876;
  reg n8877;
  reg n8878;
  reg n8879;
  reg n8880;
  reg [11:0] n8881;
  reg [3:0] n8882;
  reg [10:0] n8883;
  reg [3:0] n8884;
  reg [1:0] n8885;
  reg [10:0] n8886;
  reg n8887;
  reg n8888;
  reg [2:0] n8889;
  reg n8890;
  reg [7:0] n8891;
  reg [15:0] n8892;
  reg [15:0] n8893;
  reg [15:0] n8894;
  reg [15:0] n8895;
  reg [1:0] n8896;
  reg [1:0] n8897;
  reg n8898;
  reg n8899;
  reg n8900;
  reg [7:0] n8901;
  reg [1:0] n8902;
  reg [1:0] n8903;
  reg [15:0] n8904;
  reg [15:0] n8905;
  reg [7:0] n8906;
  reg n8907;
  reg [44:0] n8908;
  reg n8909;
  reg n8910;
  reg [2:0] n8911;
  reg [15:0] n8912;
  reg [15:0] n8913;
  reg [1:0] n8914;
  reg n8915;
  reg [7:0] n8916;
  reg [3:0] n8917;
  reg [25:0] n8918;
  reg [7:0] n8919;
  wire n8920;
  wire n8921;
  wire n8922;
  wire n8923;
  wire n8924;
  wire n8925;
  wire n8926;
  wire n8927;
  wire n8928;
  wire n8929;
  wire n8930;
  wire n8931;
  wire n8932;
  wire n8933;
  wire n8934;
  wire n8935;
  wire n8936;
  wire n8937;
  wire n8938;
  wire n8939;
  wire n8940;
  wire n8941;
  wire n8942;
  wire n8943;
  wire n8944;
  wire n8945;
  wire n8946;
  wire n8947;
  wire n8948;
  wire n8949;
  wire n8950;
  wire n8951;
  wire n8952;
  wire n8953;
  wire n8954;
  wire n8955;
  wire [3:0] n8956;
  wire [3:0] n8957;
  wire [3:0] n8958;
  wire [3:0] n8959;
  wire [3:0] n8960;
  wire [3:0] n8961;
  wire [3:0] n8962;
  wire [3:0] n8963;
  wire [3:0] n8964;
  wire [3:0] n8965;
  wire [3:0] n8966;
  wire [3:0] n8967;
  wire [3:0] n8968;
  wire [3:0] n8969;
  wire [3:0] n8970;
  wire [3:0] n8971;
  wire [3:0] n8972;
  wire [3:0] n8973;
  wire [3:0] n8974;
  wire [3:0] n8975;
  wire [3:0] n8976;
  wire [3:0] n8977;
  wire [3:0] n8978;
  wire [3:0] n8979;
  wire [3:0] n8980;
  wire [3:0] n8981;
  wire [3:0] n8982;
  wire [3:0] n8983;
  wire [3:0] n8984;
  wire [3:0] n8985;
  wire [3:0] n8986;
  wire [3:0] n8987;
  wire [63:0] n8988;
  wire n8989;
  wire n8990;
  wire n8991;
  wire n8992;
  wire n8993;
  wire n8994;
  wire n8995;
  wire n8996;
  wire n8997;
  wire n8998;
  wire n8999;
  wire n9000;
  wire n9001;
  wire n9002;
  wire n9003;
  wire n9004;
  wire n9005;
  wire n9006;
  wire n9007;
  wire n9008;
  wire n9009;
  wire n9010;
  wire n9011;
  wire n9012;
  wire n9013;
  wire n9014;
  wire n9015;
  wire n9016;
  wire n9017;
  wire n9018;
  wire n9019;
  wire n9020;
  wire n9021;
  wire n9022;
  wire n9023;
  wire n9024;
  wire [3:0] n9025;
  wire [3:0] n9026;
  wire [3:0] n9027;
  wire [3:0] n9028;
  wire [3:0] n9029;
  wire [3:0] n9030;
  wire [3:0] n9031;
  wire [3:0] n9032;
  wire [3:0] n9033;
  wire [3:0] n9034;
  wire [3:0] n9035;
  wire [3:0] n9036;
  wire [3:0] n9037;
  wire [3:0] n9038;
  wire [3:0] n9039;
  wire [3:0] n9040;
  wire [3:0] n9041;
  wire [3:0] n9042;
  wire [3:0] n9043;
  wire [3:0] n9044;
  wire [3:0] n9045;
  wire [3:0] n9046;
  wire [3:0] n9047;
  wire [3:0] n9048;
  wire [3:0] n9049;
  wire [3:0] n9050;
  wire [3:0] n9051;
  wire [3:0] n9052;
  wire [3:0] n9053;
  wire [3:0] n9054;
  wire [3:0] n9055;
  wire [3:0] n9056;
  wire [63:0] n9057;
  wire [3:0] n9058;
  wire [3:0] n9059;
  wire n9060;
  wire n9061;
  wire n9062;
  wire n9063;
  wire n9064;
  wire n9065;
  wire [1:0] n9066;
  wire n9067;
  wire n9068;
  wire n9069;
  wire n9070;
  wire n9071;
  wire n9072;
  wire [1:0] n9073;
  wire n9074;
  wire n9075;
  wire n9076;
  wire n9077;
  wire n9078;
  wire n9079;
  wire [1:0] n9080;
  wire n9081;
  wire n9082;
  wire n9083;
  wire n9084;
  wire n9085;
  wire n9086;
  wire [1:0] n9087;
  wire n9088;
  wire n9089;
  wire n9090;
  wire n9091;
  wire n9092;
  wire n9093;
  wire [1:0] n9094;
  wire n9095;
  wire n9096;
  wire n9097;
  wire n9098;
  wire n9099;
  wire n9100;
  wire [1:0] n9101;
  wire n9102;
  wire n9103;
  wire n9104;
  wire n9105;
  wire n9106;
  wire n9107;
  wire [1:0] n9108;
  wire n9109;
  wire n9110;
  wire n9111;
  wire n9112;
  wire n9113;
  wire n9114;
  wire [1:0] n9115;
  wire n9116;
  wire n9117;
  wire n9118;
  wire n9119;
  wire n9120;
  wire n9121;
  wire [1:0] n9122;
  wire n9123;
  wire n9124;
  wire n9125;
  wire n9126;
  wire n9127;
  wire n9128;
  wire [1:0] n9129;
  wire n9130;
  wire n9131;
  wire n9132;
  wire n9133;
  wire n9134;
  wire n9135;
  wire [1:0] n9136;
  wire n9137;
  wire n9138;
  wire n9139;
  wire n9140;
  wire n9141;
  wire n9142;
  wire [1:0] n9143;
  wire n9144;
  wire n9145;
  wire n9146;
  wire n9147;
  wire n9148;
  wire n9149;
  wire [1:0] n9150;
  wire n9151;
  wire n9152;
  wire n9153;
  wire n9154;
  wire n9155;
  wire n9156;
  wire [1:0] n9157;
  assign regbus_dout = n6019; //(module output)
  assign cpu_sleep = cpu_sleep_intern; //(module output)
  assign gpu_idle = n6079; //(module output)
  assign ram_address = n6068; //(module output)
  assign ram_datawrite = n6073; //(module output)
  assign ram_wren = n6071; //(module output)
  assign fpscountbcdout = n8810; //(module output)
  assign ssbus_dout = n5662; //(module output)
  // gpu:114
  assign gpureg_we = n8805;
  // gpu:116
  assign tmpadr = n8811;
  // gpu:117
  assign tiltacum = n8812;
  // gpu:118
  assign hoff = n8813;
  // gpu:119
  assign voff = n8814;
  // gpu:120
  assign vidbas = n8815;
  // gpu:121
  assign collbas = n8816;
  // gpu:122
  assign vidadr = n8817;
  // gpu:123
  assign colladr = n8818;
  // gpu:124
  assign scbnext = n8819;
  // gpu:125
  assign sprdline = n8820;
  // gpu:126
  assign hposstrt = n8821;
  // gpu:127
  assign vposstrt = n8822;
  // gpu:128
  assign sprhsiz = n8823;
  // gpu:129
  assign sprvsiz = n8824;
  // gpu:130
  assign stretch = n8825;
  // gpu:131
  assign tilt = n8826;
  // gpu:132
  assign sprdoff = n8827;
  // gpu:133
  assign sprvpos = n8828;
  // gpu:134
  assign colloff = n8829;
  // gpu:135
  assign vsizacum = n8830;
  // gpu:136
  assign hsizoff = n8831;
  // gpu:137
  assign vsizoff = n8832;
  // gpu:138
  assign scbadr = n8833;
  // gpu:139
  assign procadr = n8834;
  // gpu:144
  assign reg_sprctl0_int = n8835;
  // gpu:145
  assign reg_sprctl1_int = n8836;
  // gpu:146
  assign reg_sprcoll_int = n8837;
  // gpu:151
  assign sprctl0_type = n5891;
  // gpu:152
  assign sprctl0_vflip = n5892;
  // gpu:153
  assign sprctl0_hflip = n5893;
  // gpu:154
  assign sprctl0_pixelbits = n5899;
  // gpu:156
  assign sprctl1_startleft = n5900;
  // gpu:157
  assign sprctl1_startup = n5901;
  // gpu:158
  assign sprctl1_skipsprite = n5902;
  // gpu:159
  assign sprctl1_reloadpalette = n5903;
  // gpu:160
  assign sprctl1_reloaddepth = n5904;
  // gpu:161
  assign sprctl1_literal = n5905;
  // gpu:163
  assign sprcoll_number = n5906;
  // gpu:164
  assign sprcoll_collide = n5907;
  // gpu:172
  assign reg_sprgo_back = n5879;
  // gpu:173
  assign reg_sprsys_back = n5887;
  // gpu:179
  assign reg_wired_or = n8806;
  // gpu:181
  assign ever_on = n5888;
  // gpu:182
  assign sprite_go = n8838;
  // gpu:183
  assign sprsys_vstretch = n5889;
  // gpu:184
  assign sprsys_nocollide = n5890;
  // gpu:187
  assign cpu_sleep_intern = n8839;
  // gpu:198
  assign controlstate = n8840;
  // gpu:214
  assign controlstep = n8841;
  // gpu:216
  assign bytecount = n8842;
  // gpu:217
  assign controladdress = n8843;
  // gpu:218
  assign controlwe = n8844;
  // gpu:219
  assign controlwritedata = n8845;
  // gpu:220
  assign controlreaddata = n8846;
  // gpu:221
  assign lastreadbyte = n8847;
  // gpu:222
  assign paletteindex = n8848;
  // gpu:223
  assign dma_active_1 = n8849;
  // gpu:224
  assign cpu_idle_1 = n8850;
  // gpu:227
  assign everonscreen = n8851;
  // gpu:229
  assign enable_stretch = n8852;
  // gpu:230
  assign enable_tilt = n8853;
  // gpu:232
  assign penindex = n8854;
  // gpu:255
  assign drawstate = n8855;
  // gpu:257
  assign screen_h_start = hoff;
  // gpu:258
  assign screen_h_end = n8856;
  // gpu:259
  assign screen_v_start = voff;
  // gpu:260
  assign screen_v_end = n8857;
  // gpu:261
  assign world_h_mid = n8858;
  // gpu:262
  assign world_v_mid = n8859;
  // gpu:264
  assign quadrantloop = n8860;
  // gpu:265
  assign quadrant = n8861;
  // gpu:266
  assign superclip = n8862;
  // gpu:267
  assign rendernext = n8863;
  // gpu:268
  assign onscreen = n8864;
  // gpu:269
  assign hsign = n8865;
  // gpu:270
  assign vsign = n8866;
  // gpu:271
  assign vquadoff = n8867;
  // gpu:272
  assign hquadoff = n8868;
  // gpu:273
  assign voff_work = n8869;
  // gpu:274
  assign hoff_work = n8870;
  // gpu:275
  assign hoff_write = n8871;
  // gpu:276
  assign vloop = n8872;
  // gpu:277
  assign hloop = n8873;
  // gpu:278
  assign hsizacum = n8874;
  // gpu:279
  assign pixel_height = n8875;
  // gpu:280
  assign pixel_width = n8876;
  // gpu:281
  assign line_end = n8877;
  // gpu:284
  assign lineinit = n8878;
  // gpu:285
  assign linerequest = n8879;
  // gpu:286
  assign linegetpixel = n8880;
  // gpu:288
  assign lineshiftreg = n8881;
  // gpu:289
  assign lineshiftregcount = n8882;
  // gpu:290
  assign linerepeatcount = n8883;
  // gpu:291
  assign linepixel = n8884;
  // gpu:292
  assign linetype = n8885;
  // gpu:293
  assign linepacketbitsleft = n8886;
  // gpu:294
  assign linefetchtype3 = n8887;
  // gpu:295
  assign lineinitdone = n8888;
  // gpu:305
  assign linestate = n8889;
  // gpu:308
  assign processpixel = n8890;
  // gpu:309
  assign pixelnewdata = n8891;
  // gpu:310
  assign pixelnewaddress = n8892;
  // gpu:311
  assign pixellastaddress = n8893;
  // gpu:312
  assign collinewaddress = n8894;
  // gpu:313
  assign collilastaddress = n8895;
  // gpu:314
  assign pixelnewhlwe = n8896;
  // gpu:315
  assign collinewhlwe = n8897;
  // gpu:316
  assign ignorefirst = n8898;
  // gpu:317
  assign flushpixel = n8899;
  // gpu:319
  assign processpixel_1 = n8900;
  // gpu:320
  assign pixelbyte = n8901;
  // gpu:321
  assign pixelhlwe = n8902;
  // gpu:322
  assign collihlwe = n8903;
  // gpu:325
  assign linebaseaddress = n8904;
  // gpu:326
  assign linecollisionaddress = n8905;
  // gpu:329
  assign readfifo_din = n8906;
  // gpu:330
  assign readfifo_wr = n8907;
  // gpu:333
  assign readfifo_rd = n8501;
  // gpu:336
  assign writefifo_din = n8908;
  // gpu:337
  assign writefifo_wr = n8909;
  // gpu:340
  assign writefifo_rd = n8910;
  // gpu:343
  assign wfifo_pixeladdr = n8509;
  // gpu:344
  assign wfifo_colliaddr = n8514;
  // gpu:345
  assign wfifo_pixeldata = n8510;
  // gpu:346
  assign wfifo_pixelxor = n8512;
  // gpu:347
  assign wfifo_pixelwe = n8511;
  // gpu:348
  assign wfifo_colliwe = n8513;
  // gpu:361
  assign memstate = n8911;
  // gpu:363
  assign dataaddress = n8912;
  // gpu:364
  assign readaddress = n8913;
  // gpu:365
  assign readcounter = n8914;
  // gpu:366
  assign rampixelwrite = n8915;
  // gpu:367
  assign rampixeldata = n8916;
  // gpu:368
  assign collision = n8917;
  // gpu:371
  assign secondcounter = n8918;
  // gpu:372
  assign fpscountbcd = n8919;
  // gpu:376
  assign ss_wired_or = n8807;
  // gpu:379
  assign ss_gpuregs = n8808;
  // gpu:380
  assign ss_gpuregs_back = n8809;
  // gpu:386
  lynx_ereg_ss_0_b08dbf911e gss_gpuregs_n1_iss_gpuregs (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(n5632),
    .bus_dout(\gss_gpuregs_n1_iss_gpuregs.bus_dout ),
    .dout(\gss_gpuregs_n1_iss_gpuregs.dout ));
  // gpu:386
  assign n5632 = ss_gpuregs_back[383:320];
  // gpu:386
  lynx_ereg_ss_1_b08dbf911e gss_gpuregs_n2_iss_gpuregs (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(n5635),
    .bus_dout(\gss_gpuregs_n2_iss_gpuregs.bus_dout ),
    .dout(\gss_gpuregs_n2_iss_gpuregs.dout ));
  // gpu:386
  assign n5635 = ss_gpuregs_back[319:256];
  // gpu:386
  lynx_ereg_ss_2_b08dbf911e gss_gpuregs_n3_iss_gpuregs (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(n5638),
    .bus_dout(\gss_gpuregs_n3_iss_gpuregs.bus_dout ),
    .dout(\gss_gpuregs_n3_iss_gpuregs.dout ));
  // gpu:386
  assign n5638 = ss_gpuregs_back[255:192];
  // gpu:386
  lynx_ereg_ss_3_b08dbf911e gss_gpuregs_n4_iss_gpuregs (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(n5641),
    .bus_dout(\gss_gpuregs_n4_iss_gpuregs.bus_dout ),
    .dout(\gss_gpuregs_n4_iss_gpuregs.dout ));
  // gpu:386
  assign n5641 = ss_gpuregs_back[191:128];
  // gpu:386
  lynx_ereg_ss_4_b08dbf911e gss_gpuregs_n5_iss_gpuregs (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(n5644),
    .bus_dout(\gss_gpuregs_n5_iss_gpuregs.bus_dout ),
    .dout(\gss_gpuregs_n5_iss_gpuregs.dout ));
  // gpu:386
  assign n5644 = ss_gpuregs_back[127:64];
  // gpu:386
  lynx_ereg_ss_5_b08dbf911e gss_gpuregs_n6_iss_gpuregs (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(n5647),
    .bus_dout(\gss_gpuregs_n6_iss_gpuregs.bus_dout ),
    .dout(\gss_gpuregs_n6_iss_gpuregs.dout ));
  // gpu:386
  assign n5647 = ss_gpuregs_back[63:0];
  // gpu:392
  assign n5652 = ss_wired_or[383:320];
  // gpu:394
  assign n5653 = ss_wired_or[319:256];
  // gpu:394
  assign n5654 = n5652 | n5653;
  // gpu:394
  assign n5655 = ss_wired_or[255:192];
  // gpu:394
  assign n5656 = n5654 | n5655;
  // gpu:394
  assign n5657 = ss_wired_or[191:128];
  // gpu:394
  assign n5658 = n5656 | n5657;
  // gpu:394
  assign n5659 = ss_wired_or[127:64];
  // gpu:394
  assign n5660 = n5658 | n5659;
  // gpu:394
  assign n5661 = ss_wired_or[63:0];
  // gpu:394
  assign n5662 = n5660 | n5661;
  // gpu:400
  lynx_ereg_0_0c5cb2535f ireg_tmpadrl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5665),
    .bus_dout(\ireg_tmpadrl.bus_dout ),
    .dout(reg_tmpadrl),
    .written(\ireg_tmpadrl.written ));
  // gpu:400
  assign n5665 = tmpadr[7:0];
  // gpu:401
  lynx_ereg_0_70ef86017d ireg_tmpadrh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5669),
    .bus_dout(\ireg_tmpadrh.bus_dout ),
    .dout(reg_tmpadrh),
    .written(\ireg_tmpadrh.written ));
  // gpu:401
  assign n5669 = tmpadr[15:8];
  // gpu:402
  lynx_ereg_0_24875a8a0f ireg_tiltacuml (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5673),
    .bus_dout(\ireg_tiltacuml.bus_dout ),
    .dout(reg_tiltacuml),
    .written(\ireg_tiltacuml.written ));
  // gpu:402
  assign n5673 = tiltacum[7:0];
  // gpu:403
  lynx_ereg_0_5c197aee4c ireg_tiltacumh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5677),
    .bus_dout(\ireg_tiltacumh.bus_dout ),
    .dout(reg_tiltacumh),
    .written(\ireg_tiltacumh.written ));
  // gpu:403
  assign n5677 = tiltacum[15:8];
  // gpu:404
  lynx_ereg_0_b8bf2e33df ireg_hoffl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5681),
    .bus_dout(\ireg_hoffl.bus_dout ),
    .dout(reg_hoffl),
    .written(\ireg_hoffl.written ));
  // gpu:404
  assign n5681 = hoff[7:0];
  // gpu:405
  lynx_ereg_0_4f49b8cf6b ireg_hoffh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5685),
    .bus_dout(\ireg_hoffh.bus_dout ),
    .dout(reg_hoffh),
    .written(\ireg_hoffh.written ));
  // gpu:405
  assign n5685 = hoff[15:8];
  // gpu:406
  lynx_ereg_0_a15055343f ireg_voffl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5689),
    .bus_dout(\ireg_voffl.bus_dout ),
    .dout(reg_voffl),
    .written(\ireg_voffl.written ));
  // gpu:406
  assign n5689 = voff[7:0];
  // gpu:407
  lynx_ereg_0_bcfd9ca140 ireg_voffh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5693),
    .bus_dout(\ireg_voffh.bus_dout ),
    .dout(reg_voffh),
    .written(\ireg_voffh.written ));
  // gpu:407
  assign n5693 = voff[15:8];
  // gpu:408
  lynx_ereg_0_9c1e8f4ff1 ireg_vidbasl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5697),
    .bus_dout(\ireg_vidbasl.bus_dout ),
    .dout(reg_vidbasl),
    .written(\ireg_vidbasl.written ));
  // gpu:408
  assign n5697 = vidbas[7:0];
  // gpu:409
  lynx_ereg_0_ff2dd86ea8 ireg_vidbash (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5701),
    .bus_dout(\ireg_vidbash.bus_dout ),
    .dout(reg_vidbash),
    .written(\ireg_vidbash.written ));
  // gpu:409
  assign n5701 = vidbas[15:8];
  // gpu:410
  lynx_ereg_0_fdad69363e ireg_collbasl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5705),
    .bus_dout(\ireg_collbasl.bus_dout ),
    .dout(reg_collbasl),
    .written(\ireg_collbasl.written ));
  // gpu:410
  assign n5705 = collbas[7:0];
  // gpu:411
  lynx_ereg_0_8e8f12c220 ireg_collbash (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5709),
    .bus_dout(\ireg_collbash.bus_dout ),
    .dout(reg_collbash),
    .written(\ireg_collbash.written ));
  // gpu:411
  assign n5709 = collbas[15:8];
  // gpu:412
  lynx_ereg_0_6d2406e9f7 ireg_vidadrl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5713),
    .bus_dout(\ireg_vidadrl.bus_dout ),
    .dout(reg_vidadrl),
    .written(\ireg_vidadrl.written ));
  // gpu:412
  assign n5713 = vidadr[7:0];
  // gpu:413
  lynx_ereg_0_a9819abc11 ireg_vidadrh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5717),
    .bus_dout(\ireg_vidadrh.bus_dout ),
    .dout(reg_vidadrh),
    .written(\ireg_vidadrh.written ));
  // gpu:413
  assign n5717 = vidadr[15:8];
  // gpu:414
  lynx_ereg_0_6c5f9610c6 ireg_colladrl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5721),
    .bus_dout(\ireg_colladrl.bus_dout ),
    .dout(reg_colladrl),
    .written(\ireg_colladrl.written ));
  // gpu:414
  assign n5721 = colladr[7:0];
  // gpu:415
  lynx_ereg_0_f4d6f8138a ireg_colladrh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5725),
    .bus_dout(\ireg_colladrh.bus_dout ),
    .dout(reg_colladrh),
    .written(\ireg_colladrh.written ));
  // gpu:415
  assign n5725 = colladr[15:8];
  // gpu:416
  lynx_ereg_0_1c7d12c0d1 ireg_scbnextl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5729),
    .bus_dout(\ireg_scbnextl.bus_dout ),
    .dout(reg_scbnextl),
    .written(\ireg_scbnextl.written ));
  // gpu:416
  assign n5729 = scbnext[7:0];
  // gpu:417
  lynx_ereg_0_784d24d559 ireg_scbnexth (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5733),
    .bus_dout(\ireg_scbnexth.bus_dout ),
    .dout(reg_scbnexth),
    .written(\ireg_scbnexth.written ));
  // gpu:417
  assign n5733 = scbnext[15:8];
  // gpu:418
  lynx_ereg_0_d3e18b09c9 ireg_sprdlinel (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5737),
    .bus_dout(\ireg_sprdlinel.bus_dout ),
    .dout(reg_sprdlinel),
    .written(\ireg_sprdlinel.written ));
  // gpu:418
  assign n5737 = sprdline[7:0];
  // gpu:419
  lynx_ereg_0_9713f6bb2a ireg_sprdlineh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5741),
    .bus_dout(\ireg_sprdlineh.bus_dout ),
    .dout(reg_sprdlineh),
    .written(\ireg_sprdlineh.written ));
  // gpu:419
  assign n5741 = sprdline[15:8];
  // gpu:420
  lynx_ereg_0_99417ae271 ireg_hposstrtl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5745),
    .bus_dout(\ireg_hposstrtl.bus_dout ),
    .dout(reg_hposstrtl),
    .written(\ireg_hposstrtl.written ));
  // gpu:420
  assign n5745 = hposstrt[7:0];
  // gpu:421
  lynx_ereg_0_0ec250c368 ireg_hposstrth (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5749),
    .bus_dout(\ireg_hposstrth.bus_dout ),
    .dout(reg_hposstrth),
    .written(\ireg_hposstrth.written ));
  // gpu:421
  assign n5749 = hposstrt[15:8];
  // gpu:422
  lynx_ereg_0_d3e18b09c9 ireg_vposstrtl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5753),
    .bus_dout(\ireg_vposstrtl.bus_dout ),
    .dout(reg_vposstrtl),
    .written(\ireg_vposstrtl.written ));
  // gpu:422
  assign n5753 = vposstrt[7:0];
  // gpu:423
  lynx_ereg_0_a02ef59220 ireg_vposstrth (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5757),
    .bus_dout(\ireg_vposstrth.bus_dout ),
    .dout(reg_vposstrth),
    .written(\ireg_vposstrth.written ));
  // gpu:423
  assign n5757 = vposstrt[15:8];
  // gpu:424
  lynx_ereg_0_4ab8d43301 ireg_sprhsizl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5761),
    .bus_dout(\ireg_sprhsizl.bus_dout ),
    .dout(reg_sprhsizl),
    .written(\ireg_sprhsizl.written ));
  // gpu:424
  assign n5761 = sprhsiz[7:0];
  // gpu:425
  lynx_ereg_0_1d1e41fede ireg_sprhsizh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5765),
    .bus_dout(\ireg_sprhsizh.bus_dout ),
    .dout(reg_sprhsizh),
    .written(\ireg_sprhsizh.written ));
  // gpu:425
  assign n5765 = sprhsiz[15:8];
  // gpu:426
  lynx_ereg_0_b6c038c2a1 ireg_sprvsizl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5769),
    .bus_dout(\ireg_sprvsizl.bus_dout ),
    .dout(reg_sprvsizl),
    .written(\ireg_sprvsizl.written ));
  // gpu:426
  assign n5769 = sprvsiz[7:0];
  // gpu:427
  lynx_ereg_0_b583c0cea6 ireg_sprvsizh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5773),
    .bus_dout(\ireg_sprvsizh.bus_dout ),
    .dout(reg_sprvsizh),
    .written(\ireg_sprvsizh.written ));
  // gpu:427
  assign n5773 = sprvsiz[15:8];
  // gpu:428
  lynx_ereg_0_65f623bfa1 ireg_stretchl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5777),
    .bus_dout(\ireg_stretchl.bus_dout ),
    .dout(reg_stretchl),
    .written(\ireg_stretchl.written ));
  // gpu:428
  assign n5777 = stretch[7:0];
  // gpu:429
  lynx_ereg_0_246d7c842b ireg_stretchh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5781),
    .bus_dout(\ireg_stretchh.bus_dout ),
    .dout(reg_stretchh),
    .written(\ireg_stretchh.written ));
  // gpu:429
  assign n5781 = stretch[15:8];
  // gpu:430
  lynx_ereg_0_09d24bf26a ireg_tiltl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5785),
    .bus_dout(\ireg_tiltl.bus_dout ),
    .dout(reg_tiltl),
    .written(\ireg_tiltl.written ));
  // gpu:430
  assign n5785 = tilt[7:0];
  // gpu:431
  lynx_ereg_0_7d7486b556 ireg_tilth (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5789),
    .bus_dout(\ireg_tilth.bus_dout ),
    .dout(reg_tilth),
    .written(\ireg_tilth.written ));
  // gpu:431
  assign n5789 = tilt[15:8];
  // gpu:432
  lynx_ereg_0_3bac958f0d ireg_sprdoffl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5793),
    .bus_dout(\ireg_sprdoffl.bus_dout ),
    .dout(reg_sprdoffl),
    .written(\ireg_sprdoffl.written ));
  // gpu:432
  assign n5793 = sprdoff[7:0];
  // gpu:433
  lynx_ereg_0_a7e88a48e2 ireg_sprdoffh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5797),
    .bus_dout(\ireg_sprdoffh.bus_dout ),
    .dout(reg_sprdoffh),
    .written(\ireg_sprdoffh.written ));
  // gpu:433
  assign n5797 = sprdoff[15:8];
  // gpu:434
  lynx_ereg_0_72b6b0ae75 ireg_sprvposl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5801),
    .bus_dout(\ireg_sprvposl.bus_dout ),
    .dout(reg_sprvposl),
    .written(\ireg_sprvposl.written ));
  // gpu:434
  assign n5801 = sprvpos[7:0];
  // gpu:435
  lynx_ereg_0_4c6702db9b ireg_sprvposh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5805),
    .bus_dout(\ireg_sprvposh.bus_dout ),
    .dout(reg_sprvposh),
    .written(\ireg_sprvposh.written ));
  // gpu:435
  assign n5805 = sprvpos[15:8];
  // gpu:436
  lynx_ereg_0_b3eb17cd1e ireg_colloffl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5809),
    .bus_dout(\ireg_colloffl.bus_dout ),
    .dout(reg_colloffl),
    .written(\ireg_colloffl.written ));
  // gpu:436
  assign n5809 = colloff[7:0];
  // gpu:437
  lynx_ereg_0_c8404ba77f ireg_colloffh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5813),
    .bus_dout(\ireg_colloffh.bus_dout ),
    .dout(reg_colloffh),
    .written(\ireg_colloffh.written ));
  // gpu:437
  assign n5813 = colloff[15:8];
  // gpu:438
  lynx_ereg_0_4cd569076a ireg_vsizacuml (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5817),
    .bus_dout(\ireg_vsizacuml.bus_dout ),
    .dout(reg_vsizacuml),
    .written(\ireg_vsizacuml.written ));
  // gpu:438
  assign n5817 = vsizacum[7:0];
  // gpu:439
  lynx_ereg_0_3acf1164b5 ireg_vsizacumh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5821),
    .bus_dout(\ireg_vsizacumh.bus_dout ),
    .dout(reg_vsizacumh),
    .written(\ireg_vsizacumh.written ));
  // gpu:439
  assign n5821 = vsizacum[15:8];
  // gpu:440
  lynx_ereg_0_3126079701 ireg_hsizoffl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5825),
    .bus_dout(\ireg_hsizoffl.bus_dout ),
    .dout(reg_hsizoffl),
    .written(\ireg_hsizoffl.written ));
  // gpu:440
  assign n5825 = hsizoff[7:0];
  // gpu:441
  lynx_ereg_0_14f305c0a8 ireg_hsizoffh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5829),
    .bus_dout(\ireg_hsizoffh.bus_dout ),
    .dout(reg_hsizoffh),
    .written(\ireg_hsizoffh.written ));
  // gpu:441
  assign n5829 = hsizoff[15:8];
  // gpu:442
  lynx_ereg_0_8218e3fb47 ireg_vsizoffl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5833),
    .bus_dout(\ireg_vsizoffl.bus_dout ),
    .dout(reg_vsizoffl),
    .written(\ireg_vsizoffl.written ));
  // gpu:442
  assign n5833 = vsizoff[7:0];
  // gpu:443
  lynx_ereg_0_27ebdaade7 ireg_vsizoffh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5837),
    .bus_dout(\ireg_vsizoffh.bus_dout ),
    .dout(reg_vsizoffh),
    .written(\ireg_vsizoffh.written ));
  // gpu:443
  assign n5837 = vsizoff[15:8];
  // gpu:444
  lynx_ereg_0_93d388cee5 ireg_scbadrl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5841),
    .bus_dout(\ireg_scbadrl.bus_dout ),
    .dout(reg_scbadrl),
    .written(\ireg_scbadrl.written ));
  // gpu:444
  assign n5841 = scbadr[7:0];
  // gpu:445
  lynx_ereg_0_639728f990 ireg_scbadrh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5845),
    .bus_dout(\ireg_scbadrh.bus_dout ),
    .dout(reg_scbadrh),
    .written(\ireg_scbadrh.written ));
  // gpu:445
  assign n5845 = scbadr[15:8];
  // gpu:446
  lynx_ereg_0_5d9329869c ireg_procadrl (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5849),
    .bus_dout(\ireg_procadrl.bus_dout ),
    .dout(reg_procadrl),
    .written(\ireg_procadrl.written ));
  // gpu:446
  assign n5849 = procadr[7:0];
  // gpu:447
  lynx_ereg_0_ef4fd19eda ireg_procadrh (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(n5853),
    .bus_dout(\ireg_procadrh.bus_dout ),
    .dout(reg_procadrh),
    .written(\ireg_procadrh.written ));
  // gpu:447
  assign n5853 = procadr[15:8];
  // gpu:449
  lynx_ereg_0_26655752db ireg_sprctl0 (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(8'b11111111),
    .bus_dout(\ireg_sprctl0.bus_dout ),
    .dout(reg_sprctl0),
    .written(sprctl0_written));
  // gpu:450
  lynx_ereg_0_517dc61984 ireg_sprctl1 (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(8'b11111111),
    .bus_dout(\ireg_sprctl1.bus_dout ),
    .dout(reg_sprctl1),
    .written(sprctl1_written));
  // gpu:451
  lynx_ereg_0_3953055869 ireg_sprcoll (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(8'b11111111),
    .bus_dout(\ireg_sprcoll.bus_dout ),
    .dout(reg_sprcoll),
    .written(sprcoll_written));
  // gpu:455
  lynx_ereg_0_0b4a73a2b6 ireg_cpusleep (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_cpusleep),
    .bus_dout(\ireg_cpusleep.bus_dout ),
    .dout(reg_cpusleep),
    .written(reg_cpusleep_written));
  // gpu:456
  lynx_ereg_0_8b3173f05e ireg_sprgo (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_sprgo_back),
    .bus_dout(\ireg_sprgo.bus_dout ),
    .dout(reg_sprgo),
    .written(reg_sprgo_written));
  // gpu:457
  lynx_ereg_0_d4279fd196 ireg_suzybusen (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_suzybusen),
    .bus_dout(\ireg_suzybusen.bus_dout ),
    .dout(reg_suzybusen),
    .written());
  // gpu:458
  lynx_ereg_0_6f7c37991e ireg_sprsys (
    .clk(clk),
    .bus_din(regbus_din),
    .bus_adr(regbus_adr),
    .bus_wren(regbus_wren),
    .bus_rst(regbus_rst),
    .din(reg_sprsys_back),
    .bus_dout(\ireg_sprsys.bus_dout ),
    .dout(reg_sprsys),
    .written());
  // gpu:460
  assign n5878 = reg_sprgo[7:1];
  // gpu:460
  assign n5879 = {n5878, sprite_go};
  // gpu:461
  assign n5880 = reg_sprsys[4:3];
  // gpu:461
  assign n5882 = {3'b000, n5880};
  // gpu:461
  assign n5884 = {n5882, 1'b0};
  // gpu:461
  assign n5885 = reg_sprsys[1];
  // gpu:461
  assign n5886 = {n5884, n5885};
  // gpu:461
  assign n5887 = {n5886, cpu_sleep_intern};
  // gpu:462
  assign n5888 = reg_sprgo[2];
  // gpu:463
  assign n5889 = reg_sprsys[4];
  // gpu:464
  assign n5890 = reg_sprsys[5];
  // gpu:466
  assign n5891 = reg_sprctl0_int[2:0];
  // gpu:467
  assign n5892 = reg_sprctl0_int[4];
  // gpu:468
  assign n5893 = reg_sprctl0_int[5];
  // gpu:469
  assign n5894 = reg_sprctl0_int[7:6];
  // gpu:469
  assign n5895 = {29'b0, n5894};  // uext
  // gpu:469
  assign n5896 = {1'b0, n5895};  // uext
  // gpu:469
  assign n5898 = n5896 + 32'b00000000000000000000000000000001;
  // gpu:469
  assign n5899 = n5898[2:0];  // trunc
  // gpu:471
  assign n5900 = reg_sprctl1_int[0];
  // gpu:472
  assign n5901 = reg_sprctl1_int[1];
  // gpu:473
  assign n5902 = reg_sprctl1_int[2];
  // gpu:474
  assign n5903 = reg_sprctl1_int[3];
  // gpu:475
  assign n5904 = reg_sprctl1_int[5:4];
  // gpu:476
  assign n5905 = reg_sprctl1_int[7];
  // gpu:478
  assign n5906 = reg_sprcoll_int[3:0];
  // gpu:479
  assign n5907 = reg_sprcoll_int[5];
  // gpu:487
  assign n5911 = reg_wired_or[439:432];
  // gpu:489
  assign n5912 = reg_wired_or[431:424];
  // gpu:489
  assign n5913 = n5911 | n5912;
  // gpu:489
  assign n5914 = reg_wired_or[423:416];
  // gpu:489
  assign n5915 = n5913 | n5914;
  // gpu:489
  assign n5916 = reg_wired_or[415:408];
  // gpu:489
  assign n5917 = n5915 | n5916;
  // gpu:489
  assign n5918 = reg_wired_or[407:400];
  // gpu:489
  assign n5919 = n5917 | n5918;
  // gpu:489
  assign n5920 = reg_wired_or[399:392];
  // gpu:489
  assign n5921 = n5919 | n5920;
  // gpu:489
  assign n5922 = reg_wired_or[391:384];
  // gpu:489
  assign n5923 = n5921 | n5922;
  // gpu:489
  assign n5924 = reg_wired_or[383:376];
  // gpu:489
  assign n5925 = n5923 | n5924;
  // gpu:489
  assign n5926 = reg_wired_or[375:368];
  // gpu:489
  assign n5927 = n5925 | n5926;
  // gpu:489
  assign n5928 = reg_wired_or[367:360];
  // gpu:489
  assign n5929 = n5927 | n5928;
  // gpu:489
  assign n5930 = reg_wired_or[359:352];
  // gpu:489
  assign n5931 = n5929 | n5930;
  // gpu:489
  assign n5932 = reg_wired_or[351:344];
  // gpu:489
  assign n5933 = n5931 | n5932;
  // gpu:489
  assign n5934 = reg_wired_or[343:336];
  // gpu:489
  assign n5935 = n5933 | n5934;
  // gpu:489
  assign n5936 = reg_wired_or[335:328];
  // gpu:489
  assign n5937 = n5935 | n5936;
  // gpu:489
  assign n5938 = reg_wired_or[327:320];
  // gpu:489
  assign n5939 = n5937 | n5938;
  // gpu:489
  assign n5940 = reg_wired_or[319:312];
  // gpu:489
  assign n5941 = n5939 | n5940;
  // gpu:489
  assign n5942 = reg_wired_or[311:304];
  // gpu:489
  assign n5943 = n5941 | n5942;
  // gpu:489
  assign n5944 = reg_wired_or[303:296];
  // gpu:489
  assign n5945 = n5943 | n5944;
  // gpu:489
  assign n5946 = reg_wired_or[295:288];
  // gpu:489
  assign n5947 = n5945 | n5946;
  // gpu:489
  assign n5948 = reg_wired_or[287:280];
  // gpu:489
  assign n5949 = n5947 | n5948;
  // gpu:489
  assign n5950 = reg_wired_or[279:272];
  // gpu:489
  assign n5951 = n5949 | n5950;
  // gpu:489
  assign n5952 = reg_wired_or[271:264];
  // gpu:489
  assign n5953 = n5951 | n5952;
  // gpu:489
  assign n5954 = reg_wired_or[263:256];
  // gpu:489
  assign n5955 = n5953 | n5954;
  // gpu:489
  assign n5956 = reg_wired_or[255:248];
  // gpu:489
  assign n5957 = n5955 | n5956;
  // gpu:489
  assign n5958 = reg_wired_or[247:240];
  // gpu:489
  assign n5959 = n5957 | n5958;
  // gpu:489
  assign n5960 = reg_wired_or[239:232];
  // gpu:489
  assign n5961 = n5959 | n5960;
  // gpu:489
  assign n5962 = reg_wired_or[231:224];
  // gpu:489
  assign n5963 = n5961 | n5962;
  // gpu:489
  assign n5964 = reg_wired_or[223:216];
  // gpu:489
  assign n5965 = n5963 | n5964;
  // gpu:489
  assign n5966 = reg_wired_or[215:208];
  // gpu:489
  assign n5967 = n5965 | n5966;
  // gpu:489
  assign n5968 = reg_wired_or[207:200];
  // gpu:489
  assign n5969 = n5967 | n5968;
  // gpu:489
  assign n5970 = reg_wired_or[199:192];
  // gpu:489
  assign n5971 = n5969 | n5970;
  // gpu:489
  assign n5972 = reg_wired_or[191:184];
  // gpu:489
  assign n5973 = n5971 | n5972;
  // gpu:489
  assign n5974 = reg_wired_or[183:176];
  // gpu:489
  assign n5975 = n5973 | n5974;
  // gpu:489
  assign n5976 = reg_wired_or[175:168];
  // gpu:489
  assign n5977 = n5975 | n5976;
  // gpu:489
  assign n5978 = reg_wired_or[167:160];
  // gpu:489
  assign n5979 = n5977 | n5978;
  // gpu:489
  assign n5980 = reg_wired_or[159:152];
  // gpu:489
  assign n5981 = n5979 | n5980;
  // gpu:489
  assign n5982 = reg_wired_or[151:144];
  // gpu:489
  assign n5983 = n5981 | n5982;
  // gpu:489
  assign n5984 = reg_wired_or[143:136];
  // gpu:489
  assign n5985 = n5983 | n5984;
  // gpu:489
  assign n5986 = reg_wired_or[135:128];
  // gpu:489
  assign n5987 = n5985 | n5986;
  // gpu:489
  assign n5988 = reg_wired_or[127:120];
  // gpu:489
  assign n5989 = n5987 | n5988;
  // gpu:489
  assign n5990 = reg_wired_or[119:112];
  // gpu:489
  assign n5991 = n5989 | n5990;
  // gpu:489
  assign n5992 = reg_wired_or[111:104];
  // gpu:489
  assign n5993 = n5991 | n5992;
  // gpu:489
  assign n5994 = reg_wired_or[103:96];
  // gpu:489
  assign n5995 = n5993 | n5994;
  // gpu:489
  assign n5996 = reg_wired_or[95:88];
  // gpu:489
  assign n5997 = n5995 | n5996;
  // gpu:489
  assign n5998 = reg_wired_or[87:80];
  // gpu:489
  assign n5999 = n5997 | n5998;
  // gpu:489
  assign n6000 = reg_wired_or[79:72];
  // gpu:489
  assign n6001 = n5999 | n6000;
  // gpu:489
  assign n6002 = reg_wired_or[71:64];
  // gpu:489
  assign n6003 = n6001 | n6002;
  // gpu:489
  assign n6004 = reg_wired_or[63:56];
  // gpu:489
  assign n6005 = n6003 | n6004;
  // gpu:489
  assign n6006 = reg_wired_or[55:48];
  // gpu:489
  assign n6007 = n6005 | n6006;
  // gpu:489
  assign n6008 = reg_wired_or[47:40];
  // gpu:489
  assign n6009 = n6007 | n6008;
  // gpu:489
  assign n6010 = reg_wired_or[39:32];
  // gpu:489
  assign n6011 = n6009 | n6010;
  // gpu:489
  assign n6012 = reg_wired_or[31:24];
  // gpu:489
  assign n6013 = n6011 | n6012;
  // gpu:489
  assign n6014 = reg_wired_or[23:16];
  // gpu:489
  assign n6015 = n6013 | n6014;
  // gpu:489
  assign n6016 = reg_wired_or[15:8];
  // gpu:489
  assign n6017 = n6015 | n6016;
  // gpu:489
  assign n6018 = reg_wired_or[7:0];
  // gpu:489
  assign n6019 = n6017 | n6018;
  // gpu:498
  assign n6024 = gpureg_we[38];
  // gpu:498
  assign n6025 = vidbas[15:8];
  // gpu:498
  assign n6026 = n6025 != reg_vidbash;
  // gpu:498
  assign n6027 = n6026 & n6024;
  // gpu:499
  assign n6028 = fpscountbcd[3:0];
  // gpu:499
  assign n6030 = $unsigned(n6028) < $unsigned(4'b1001);
  // gpu:500
  assign n6031 = fpscountbcd[3:0];
  // gpu:500
  assign n6033 = n6031 + 4'b0001;
  // gpu:502
  assign n6034 = fpscountbcd[7:4];
  // gpu:502
  assign n6036 = $unsigned(n6034) < $unsigned(4'b1001);
  // gpu:504
  assign n6038 = fpscountbcd[7:4];
  // gpu:504
  assign n6040 = n6038 + 4'b0001;
  // gpu:502
  assign n6041 = {n6040, 4'b0000};
  // gpu:502
  assign n6042 = n6036 ? n6041 : fpscountbcd;
  // gpu:502
  assign n6043 = n6042[3:0];
  // gpu:499
  assign n6044 = n6030 ? n6033 : n6043;
  // gpu:502
  assign n6045 = n6042[7:4];
  // gpu:372
  assign n6046 = fpscountbcd[7:4];
  // gpu:499
  assign n6047 = n6030 ? n6046 : n6045;
  // gpu:498
  assign n6048 = {n6047, n6044};
  // gpu:498
  assign n6049 = n6027 ? n6048 : fpscountbcd;
  // gpu:509
  assign n6050 = {6'b0, secondcounter};  // uext
  // gpu:509
  assign n6052 = $signed(n6050) < $signed(32'b00000011110100001000111111111111);
  // gpu:510
  assign n6053 = {6'b0, secondcounter};  // uext
  // gpu:510
  assign n6055 = n6053 + 32'b00000000000000000000000000000001;
  // gpu:510
  assign n6056 = n6055[25:0];  // trunc
  // gpu:509
  assign n6057 = n6052 ? n8810 : fpscountbcd;
  // gpu:509
  assign n6059 = n6052 ? n6056 : 26'b00000000000000000000000000;
  // gpu:509
  assign n6061 = n6052 ? n6049 : 8'b00000000;
  // gpu:520
  assign n6067 = ~linerequest;
  // gpu:520
  assign n6068 = n6067 ? controladdress : dataaddress;
  // gpu:521
  assign n6070 = ~linerequest;
  // gpu:521
  assign n6071 = n6070 ? controlwe : rampixelwrite;
  // gpu:522
  assign n6072 = ~linerequest;
  // gpu:522
  assign n6073 = n6072 ? controlwritedata : rampixeldata;
  // gpu:526
  assign n6076 = controlstate == 3'b000;
  // gpu:526
  assign n6077 = ~reg_cpusleep_written;
  // gpu:526
  assign n6078 = n6077 & n6076;
  // gpu:526
  assign n6079 = n6078 ? 1'b1 : 1'b0;
  // gpu:535
  assign n6084 = irqrequest_in | irqpending;
  // gpu:535
  assign n6085 = ~irqdisabled;
  // gpu:535
  assign n6086 = n6085 & n6084;
  // gpu:535
  assign n6088 = n6086 ? 1'b0 : cpu_sleep_intern;
  // gpu:539
  assign n6090 = controlstate != 3'b000;
  // gpu:539
  assign n6091 = n6090 & irqfinish;
  // gpu:539
  assign n6093 = n6091 ? 1'b1 : n6088;
  // gpu:543
  assign n6095 = controlstate == 3'b000;
  // gpu:545
  assign n6096 = ~load_savestate;
  // gpu:545
  assign n6098 = n6096 & 1'b1;
  // gpu:545
  assign n6099 = reg_cpusleep_written & n6098;
  // gpu:545
  assign n6100 = reg_suzybusen[0];
  // gpu:545
  assign n6101 = n6100 & n6099;
  // gpu:545
  assign n6102 = sprite_go & n6101;
  // gpu:545
  assign n6105 = n6102 ? 1'b1 : 1'b0;
  // gpu:543
  assign n6107 = n6095 ? n6105 : n6093;
  // gpu:533
  assign n6108 = ce ? n6107 : cpu_sleep_intern;
  // gpu:531
  assign n6110 = reset ? 1'b0 : n6108;
  // gpu:589
  assign n6123 = screen_h_start + 16'b0000000010100000;
  // gpu:590
  assign n6125 = screen_v_start + 16'b0000000001100110;
  // gpu:599
  assign n6126 = ss_gpuregs[335:320];
  // gpu:600
  assign n6127 = ss_gpuregs[351:336];
  // gpu:601
  assign n6128 = ss_gpuregs[367:352];
  // gpu:602
  assign n6129 = ss_gpuregs[383:368];
  // gpu:603
  assign n6130 = ss_gpuregs[271:256];
  // gpu:604
  assign n6131 = ss_gpuregs[287:272];
  // gpu:605
  assign n6132 = ss_gpuregs[303:288];
  // gpu:606
  assign n6133 = ss_gpuregs[319:304];
  // gpu:607
  assign n6134 = ss_gpuregs[207:192];
  // gpu:608
  assign n6135 = ss_gpuregs[223:208];
  // gpu:609
  assign n6136 = ss_gpuregs[239:224];
  // gpu:610
  assign n6137 = ss_gpuregs[255:240];
  // gpu:611
  assign n6138 = ss_gpuregs[143:128];
  // gpu:612
  assign n6139 = ss_gpuregs[159:144];
  // gpu:613
  assign n6140 = ss_gpuregs[175:160];
  // gpu:614
  assign n6141 = ss_gpuregs[191:176];
  // gpu:615
  assign n6142 = ss_gpuregs[79:64];
  // gpu:616
  assign n6143 = ss_gpuregs[95:80];
  // gpu:617
  assign n6144 = ss_gpuregs[111:96];
  // gpu:618
  assign n6145 = ss_gpuregs[127:112];
  // gpu:619
  assign n6146 = ss_gpuregs[15:0];
  // gpu:620
  assign n6147 = ss_gpuregs[31:16];
  // gpu:621
  assign n6148 = ss_gpuregs[47:32];
  // gpu:622
  assign n6149 = ss_gpuregs[63:48];
  // gpu:627
  assign n6150 = reg_sprgo[0];
  // gpu:626
  assign n6151 = reg_sprgo_written ? n6150 : sprite_go;
  // gpu:630
  assign n6152 = gpureg_we[47];
  // gpu:630
  assign n6154 = {8'b00000000, reg_tmpadrl};
  // gpu:630
  assign n6155 = n6152 ? n6154 : tmpadr;
  // gpu:630
  assign n6156 = gpureg_we[46];
  // gpu:116
  assign n6157 = n6155[15:8];
  // gpu:630
  assign n6158 = n6156 ? reg_tmpadrh : n6157;
  // gpu:116
  assign n6159 = n6155[7:0];
  // gpu:631
  assign n6160 = gpureg_we[45];
  // gpu:631
  assign n6162 = {8'b00000000, reg_tiltacuml};
  // gpu:631
  assign n6163 = n6160 ? n6162 : tiltacum;
  // gpu:631
  assign n6164 = gpureg_we[44];
  // gpu:117
  assign n6165 = n6163[15:8];
  // gpu:631
  assign n6166 = n6164 ? reg_tiltacumh : n6165;
  // gpu:117
  assign n6167 = n6163[7:0];
  // gpu:632
  assign n6168 = gpureg_we[43];
  // gpu:632
  assign n6170 = {8'b00000000, reg_hoffl};
  // gpu:632
  assign n6171 = n6168 ? n6170 : hoff;
  // gpu:632
  assign n6172 = gpureg_we[42];
  // gpu:118
  assign n6173 = n6171[15:8];
  // gpu:632
  assign n6174 = n6172 ? reg_hoffh : n6173;
  // gpu:118
  assign n6175 = n6171[7:0];
  // gpu:633
  assign n6176 = gpureg_we[41];
  // gpu:633
  assign n6178 = {8'b00000000, reg_voffl};
  // gpu:633
  assign n6179 = n6176 ? n6178 : voff;
  // gpu:633
  assign n6180 = gpureg_we[40];
  // gpu:119
  assign n6181 = n6179[15:8];
  // gpu:633
  assign n6182 = n6180 ? reg_voffh : n6181;
  // gpu:119
  assign n6183 = n6179[7:0];
  // gpu:634
  assign n6184 = gpureg_we[39];
  // gpu:634
  assign n6186 = {8'b00000000, reg_vidbasl};
  // gpu:634
  assign n6187 = n6184 ? n6186 : vidbas;
  // gpu:634
  assign n6188 = gpureg_we[38];
  // gpu:120
  assign n6189 = n6187[15:8];
  // gpu:634
  assign n6190 = n6188 ? reg_vidbash : n6189;
  // gpu:120
  assign n6191 = n6187[7:0];
  // gpu:635
  assign n6192 = gpureg_we[37];
  // gpu:635
  assign n6194 = {8'b00000000, reg_collbasl};
  // gpu:635
  assign n6195 = n6192 ? n6194 : collbas;
  // gpu:635
  assign n6196 = gpureg_we[36];
  // gpu:121
  assign n6197 = n6195[15:8];
  // gpu:635
  assign n6198 = n6196 ? reg_collbash : n6197;
  // gpu:121
  assign n6199 = n6195[7:0];
  // gpu:636
  assign n6200 = gpureg_we[35];
  // gpu:636
  assign n6202 = {8'b00000000, reg_vidadrl};
  // gpu:636
  assign n6203 = n6200 ? n6202 : vidadr;
  // gpu:636
  assign n6204 = gpureg_we[34];
  // gpu:122
  assign n6205 = n6203[15:8];
  // gpu:636
  assign n6206 = n6204 ? reg_vidadrh : n6205;
  // gpu:122
  assign n6207 = n6203[7:0];
  // gpu:637
  assign n6208 = gpureg_we[33];
  // gpu:637
  assign n6210 = {8'b00000000, reg_colladrl};
  // gpu:637
  assign n6211 = n6208 ? n6210 : colladr;
  // gpu:637
  assign n6212 = gpureg_we[32];
  // gpu:123
  assign n6213 = n6211[15:8];
  // gpu:637
  assign n6214 = n6212 ? reg_colladrh : n6213;
  // gpu:123
  assign n6215 = n6211[7:0];
  // gpu:638
  assign n6216 = gpureg_we[31];
  // gpu:638
  assign n6218 = {8'b00000000, reg_scbnextl};
  // gpu:638
  assign n6219 = n6216 ? n6218 : scbnext;
  // gpu:638
  assign n6220 = gpureg_we[30];
  // gpu:124
  assign n6221 = n6219[15:8];
  // gpu:638
  assign n6222 = n6220 ? reg_scbnexth : n6221;
  // gpu:124
  assign n6223 = n6219[7:0];
  // gpu:639
  assign n6224 = gpureg_we[29];
  // gpu:639
  assign n6226 = {8'b00000000, reg_sprdlinel};
  // gpu:639
  assign n6227 = n6224 ? n6226 : sprdline;
  // gpu:639
  assign n6228 = gpureg_we[28];
  // gpu:125
  assign n6229 = n6227[15:8];
  // gpu:639
  assign n6230 = n6228 ? reg_sprdlineh : n6229;
  // gpu:125
  assign n6231 = n6227[7:0];
  // gpu:640
  assign n6232 = gpureg_we[27];
  // gpu:640
  assign n6234 = {8'b00000000, reg_hposstrtl};
  // gpu:640
  assign n6235 = n6232 ? n6234 : hposstrt;
  // gpu:640
  assign n6236 = gpureg_we[26];
  // gpu:126
  assign n6237 = n6235[15:8];
  // gpu:640
  assign n6238 = n6236 ? reg_hposstrth : n6237;
  // gpu:126
  assign n6239 = n6235[7:0];
  // gpu:641
  assign n6240 = gpureg_we[25];
  // gpu:641
  assign n6242 = {8'b00000000, reg_vposstrtl};
  // gpu:641
  assign n6243 = n6240 ? n6242 : vposstrt;
  // gpu:641
  assign n6244 = gpureg_we[24];
  // gpu:127
  assign n6245 = n6243[15:8];
  // gpu:641
  assign n6246 = n6244 ? reg_vposstrth : n6245;
  // gpu:127
  assign n6247 = n6243[7:0];
  // gpu:642
  assign n6248 = gpureg_we[23];
  // gpu:642
  assign n6250 = {8'b00000000, reg_sprhsizl};
  // gpu:642
  assign n6251 = n6248 ? n6250 : sprhsiz;
  // gpu:642
  assign n6252 = gpureg_we[22];
  // gpu:128
  assign n6253 = n6251[15:8];
  // gpu:642
  assign n6254 = n6252 ? reg_sprhsizh : n6253;
  // gpu:128
  assign n6255 = n6251[7:0];
  // gpu:643
  assign n6256 = gpureg_we[21];
  // gpu:643
  assign n6258 = {8'b00000000, reg_sprvsizl};
  // gpu:643
  assign n6259 = n6256 ? n6258 : sprvsiz;
  // gpu:643
  assign n6260 = gpureg_we[20];
  // gpu:129
  assign n6261 = n6259[15:8];
  // gpu:643
  assign n6262 = n6260 ? reg_sprvsizh : n6261;
  // gpu:129
  assign n6263 = n6259[7:0];
  // gpu:644
  assign n6264 = gpureg_we[19];
  // gpu:644
  assign n6266 = {8'b00000000, reg_stretchl};
  // gpu:644
  assign n6267 = n6264 ? n6266 : stretch;
  // gpu:644
  assign n6268 = gpureg_we[18];
  // gpu:130
  assign n6269 = n6267[15:8];
  // gpu:644
  assign n6270 = n6268 ? reg_stretchh : n6269;
  // gpu:130
  assign n6271 = n6267[7:0];
  // gpu:645
  assign n6272 = gpureg_we[17];
  // gpu:645
  assign n6274 = {8'b00000000, reg_tiltl};
  // gpu:645
  assign n6275 = n6272 ? n6274 : tilt;
  // gpu:645
  assign n6276 = gpureg_we[16];
  // gpu:131
  assign n6277 = n6275[15:8];
  // gpu:645
  assign n6278 = n6276 ? reg_tilth : n6277;
  // gpu:131
  assign n6279 = n6275[7:0];
  // gpu:646
  assign n6280 = gpureg_we[15];
  // gpu:646
  assign n6282 = {8'b00000000, reg_sprdoffl};
  // gpu:646
  assign n6283 = n6280 ? n6282 : sprdoff;
  // gpu:646
  assign n6284 = gpureg_we[14];
  // gpu:132
  assign n6285 = n6283[15:8];
  // gpu:646
  assign n6286 = n6284 ? reg_sprdoffh : n6285;
  // gpu:132
  assign n6287 = n6283[7:0];
  // gpu:647
  assign n6288 = gpureg_we[13];
  // gpu:647
  assign n6290 = {8'b00000000, reg_sprvposl};
  // gpu:647
  assign n6291 = n6288 ? n6290 : sprvpos;
  // gpu:647
  assign n6292 = gpureg_we[12];
  // gpu:133
  assign n6293 = n6291[15:8];
  // gpu:647
  assign n6294 = n6292 ? reg_sprvposh : n6293;
  // gpu:133
  assign n6295 = n6291[7:0];
  // gpu:648
  assign n6296 = gpureg_we[11];
  // gpu:648
  assign n6298 = {8'b00000000, reg_colloffl};
  // gpu:648
  assign n6299 = n6296 ? n6298 : colloff;
  // gpu:648
  assign n6300 = gpureg_we[10];
  // gpu:134
  assign n6301 = n6299[15:8];
  // gpu:648
  assign n6302 = n6300 ? reg_colloffh : n6301;
  // gpu:134
  assign n6303 = n6299[7:0];
  // gpu:649
  assign n6304 = gpureg_we[9];
  // gpu:649
  assign n6306 = {8'b00000000, reg_vsizacuml};
  // gpu:649
  assign n6307 = n6304 ? n6306 : vsizacum;
  // gpu:649
  assign n6308 = gpureg_we[8];
  // gpu:135
  assign n6309 = n6307[15:8];
  // gpu:649
  assign n6310 = n6308 ? reg_vsizacumh : n6309;
  // gpu:135
  assign n6311 = n6307[7:0];
  // gpu:650
  assign n6312 = gpureg_we[7];
  // gpu:650
  assign n6314 = {8'b00000000, reg_hsizoffl};
  // gpu:650
  assign n6315 = n6312 ? n6314 : hsizoff;
  // gpu:650
  assign n6316 = gpureg_we[6];
  // gpu:136
  assign n6317 = n6315[15:8];
  // gpu:650
  assign n6318 = n6316 ? reg_hsizoffh : n6317;
  // gpu:136
  assign n6319 = n6315[7:0];
  // gpu:651
  assign n6320 = gpureg_we[5];
  // gpu:651
  assign n6322 = {8'b00000000, reg_vsizoffl};
  // gpu:651
  assign n6323 = n6320 ? n6322 : vsizoff;
  // gpu:651
  assign n6324 = gpureg_we[4];
  // gpu:137
  assign n6325 = n6323[15:8];
  // gpu:651
  assign n6326 = n6324 ? reg_vsizoffh : n6325;
  // gpu:137
  assign n6327 = n6323[7:0];
  // gpu:652
  assign n6328 = gpureg_we[3];
  // gpu:652
  assign n6330 = {8'b00000000, reg_scbadrl};
  // gpu:652
  assign n6331 = n6328 ? n6330 : scbadr;
  // gpu:652
  assign n6332 = gpureg_we[2];
  // gpu:138
  assign n6333 = n6331[15:8];
  // gpu:652
  assign n6334 = n6332 ? reg_scbadrh : n6333;
  // gpu:138
  assign n6335 = n6331[7:0];
  // gpu:653
  assign n6336 = gpureg_we[1];
  // gpu:653
  assign n6338 = {8'b00000000, reg_procadrl};
  // gpu:653
  assign n6339 = n6336 ? n6338 : procadr;
  // gpu:653
  assign n6340 = gpureg_we[0];
  // gpu:139
  assign n6341 = n6339[15:8];
  // gpu:653
  assign n6342 = n6340 ? reg_procadrh : n6341;
  // gpu:139
  assign n6343 = n6339[7:0];
  // gpu:655
  assign n6344 = sprctl0_written ? reg_sprctl0 : reg_sprctl0_int;
  // gpu:656
  assign n6345 = sprctl1_written ? reg_sprctl1 : reg_sprctl1_int;
  // gpu:657
  assign n6346 = sprcoll_written ? reg_sprcoll : reg_sprcoll_int;
  // gpu:669
  assign n6347 = ~dma_active;
  // gpu:669
  assign n6348 = cpu_idle & n6347;
  // gpu:669
  assign n6350 = n6348 ? 1'b0 : controlwe;
  // gpu:678
  assign n6351 = ~load_savestate;
  // gpu:678
  assign n6353 = n6351 & 1'b1;
  // gpu:678
  assign n6354 = reg_cpusleep_written & n6353;
  // gpu:678
  assign n6355 = reg_suzybusen[0];
  // gpu:678
  assign n6356 = n6355 & n6354;
  // gpu:678
  assign n6357 = sprite_go & n6356;
  // gpu:678
  assign n6359 = n6357 ? 3'b001 : controlstate;
  // gpu:676
  assign n6361 = controlstate == 3'b000;
  // gpu:686
  assign n6362 = scbnext[15:8];
  // gpu:686
  assign n6364 = n6362 == 8'b00000000;
  // gpu:686
  assign n6366 = n6364 ? 1'b0 : n6151;
  // gpu:686
  assign n6369 = n6364 ? 3'b000 : 3'b010;
  // gpu:686
  assign n6371 = n6364 ? controlstep : 4'b0000;
  // gpu:686
  assign n6373 = n6364 ? bytecount : 2'b00;
  // gpu:686
  assign n6375 = n6364 ? paletteindex : 3'b000;
  // gpu:682
  assign n6377 = controlstate == 3'b001;
  // gpu:696
  assign n6379 = controlstate == 3'b010;
  // gpu:700
  assign n6380 = ~dma_active_1;
  // gpu:700
  assign n6381 = cpu_idle_1 & n6380;
  // gpu:701
  assign n6382 = {30'b0, bytecount};  // uext
  // gpu:701
  assign n6384 = n6382 + 32'b00000000000000000000000000000001;
  // gpu:701
  assign n6385 = n6384[1:0];  // trunc
  // gpu:703
  assign n6387 = controladdress + 16'b0000000000000001;
  // gpu:700
  assign n6389 = n6381 ? 3'b100 : controlstate;
  // gpu:700
  assign n6390 = n6381 ? n6385 : bytecount;
  // gpu:700
  assign n6391 = n6381 ? n6387 : controladdress;
  // gpu:700
  assign n6392 = n6381 ? ram_dataread : controlreaddata;
  // gpu:699
  assign n6394 = controlstate == 3'b011;
  // gpu:709
  assign n6395 = {controlreaddata, lastreadbyte};
  // gpu:714
  assign n6397 = controlstep == 4'b0000;
  // gpu:719
  assign n6399 = controlstep == 4'b0001;
  // gpu:724
  assign n6401 = controlstep == 4'b0010;
  // gpu:730
  assign n6402 = {30'b0, bytecount};  // uext
  // gpu:730
  assign n6404 = n6402 == 32'b00000000000000000000000000000010;
  // gpu:733
  assign n6405 = ~sprctl1_skipsprite;
  // gpu:733
  assign n6408 = n6405 ? 3'b011 : 3'b001;
  // gpu:730
  assign n6410 = n6415 ? 4'b0100 : controlstep;
  // gpu:124
  assign n6411 = {n6222, n6223};
  // gpu:730
  assign n6412 = n6404 ? n6395 : n6411;
  // gpu:730
  assign n6414 = n6404 ? n6408 : 3'b011;
  // gpu:730
  assign n6415 = n6405 & n6404;
  // gpu:730
  assign n6417 = n6404 ? 2'b00 : bytecount;
  // gpu:729
  assign n6419 = controlstep == 4'b0011;
  // gpu:741
  assign n6420 = {30'b0, bytecount};  // uext
  // gpu:741
  assign n6422 = n6420 == 32'b00000000000000000000000000000010;
  // gpu:125
  assign n6423 = {n6230, n6231};
  // gpu:741
  assign n6424 = n6422 ? n6395 : n6423;
  // gpu:741
  assign n6426 = n6422 ? 4'b0101 : controlstep;
  // gpu:741
  assign n6428 = n6422 ? 2'b00 : bytecount;
  // gpu:740
  assign n6430 = controlstep == 4'b0100;
  // gpu:748
  assign n6431 = {30'b0, bytecount};  // uext
  // gpu:748
  assign n6433 = n6431 == 32'b00000000000000000000000000000010;
  // gpu:126
  assign n6434 = {n6238, n6239};
  // gpu:748
  assign n6435 = n6433 ? n6395 : n6434;
  // gpu:748
  assign n6437 = n6433 ? 4'b0110 : controlstep;
  // gpu:748
  assign n6439 = n6433 ? 2'b00 : bytecount;
  // gpu:747
  assign n6441 = controlstep == 4'b0101;
  // gpu:755
  assign n6442 = {30'b0, bytecount};  // uext
  // gpu:755
  assign n6444 = n6442 == 32'b00000000000000000000000000000010;
  // gpu:761
  assign n6446 = sprctl1_reloaddepth == 2'b00;
  // gpu:761
  assign n6449 = n6446 ? 4'b1011 : 4'b0111;
  // gpu:127
  assign n6450 = {n6246, n6247};
  // gpu:755
  assign n6451 = n6444 ? n6395 : n6450;
  // gpu:755
  assign n6452 = n6444 ? n6449 : controlstep;
  // gpu:755
  assign n6454 = n6444 ? 2'b00 : bytecount;
  // gpu:755
  assign n6456 = n6444 ? 1'b0 : enable_stretch;
  // gpu:755
  assign n6458 = n6444 ? 1'b0 : enable_tilt;
  // gpu:754
  assign n6460 = controlstep == 4'b0110;
  // gpu:769
  assign n6461 = {30'b0, bytecount};  // uext
  // gpu:769
  assign n6463 = n6461 == 32'b00000000000000000000000000000010;
  // gpu:128
  assign n6464 = {n6254, n6255};
  // gpu:769
  assign n6465 = n6463 ? n6395 : n6464;
  // gpu:769
  assign n6467 = n6463 ? 4'b1000 : controlstep;
  // gpu:769
  assign n6469 = n6463 ? 2'b00 : bytecount;
  // gpu:768
  assign n6471 = controlstep == 4'b0111;
  // gpu:777
  assign n6472 = {30'b0, bytecount};  // uext
  // gpu:777
  assign n6474 = n6472 == 32'b00000000000000000000000000000010;
  // gpu:780
  assign n6476 = sprctl1_reloaddepth == 2'b01;
  // gpu:780
  assign n6479 = n6476 ? 4'b1011 : 4'b1001;
  // gpu:129
  assign n6480 = {n6262, n6263};
  // gpu:777
  assign n6481 = n6474 ? n6395 : n6480;
  // gpu:777
  assign n6482 = n6474 ? n6479 : controlstep;
  // gpu:777
  assign n6484 = n6474 ? 2'b00 : bytecount;
  // gpu:776
  assign n6486 = controlstep == 4'b1000;
  // gpu:788
  assign n6487 = {30'b0, bytecount};  // uext
  // gpu:788
  assign n6489 = n6487 == 32'b00000000000000000000000000000010;
  // gpu:792
  assign n6491 = sprctl1_reloaddepth == 2'b10;
  // gpu:792
  assign n6494 = n6491 ? 4'b1011 : 4'b1010;
  // gpu:130
  assign n6495 = {n6270, n6271};
  // gpu:788
  assign n6496 = n6489 ? n6395 : n6495;
  // gpu:788
  assign n6497 = n6489 ? n6494 : controlstep;
  // gpu:788
  assign n6499 = n6489 ? 2'b00 : bytecount;
  // gpu:788
  assign n6501 = n6489 ? 1'b1 : enable_stretch;
  // gpu:787
  assign n6503 = controlstep == 4'b1001;
  // gpu:800
  assign n6504 = {30'b0, bytecount};  // uext
  // gpu:800
  assign n6506 = n6504 == 32'b00000000000000000000000000000010;
  // gpu:131
  assign n6507 = {n6278, n6279};
  // gpu:800
  assign n6508 = n6506 ? n6395 : n6507;
  // gpu:800
  assign n6510 = n6506 ? 4'b1011 : controlstep;
  // gpu:800
  assign n6512 = n6506 ? 2'b00 : bytecount;
  // gpu:800
  assign n6514 = n6506 ? 1'b1 : enable_tilt;
  // gpu:799
  assign n6516 = controlstep == 4'b1010;
  // gpu:808
  assign n6517 = ~sprctl1_reloadpalette;
  // gpu:810
  assign n6518 = {29'b0, paletteindex};  // uext
  // gpu:810
  assign n6520 = $signed(n6518) * $signed(32'b00000000000000000000000000000010); // smul
  // gpu:810
  assign n6522 = n6520 + 32'b00000000000000000000000000000000;
  // gpu:810
  assign n6523 = n6522[3:0];  // trunc
  // gpu:810
  assign n6525 = 4'b1111 - n6523;
  // gpu:810
  assign n6527 = controlreaddata[7:4];
  // gpu:811
  assign n6529 = {29'b0, paletteindex};  // uext
  // gpu:811
  assign n6531 = $signed(n6529) * $signed(32'b00000000000000000000000000000010); // smul
  // gpu:811
  assign n6533 = n6531 + 32'b00000000000000000000000000000001;
  // gpu:811
  assign n6534 = n6533[3:0];  // trunc
  // gpu:811
  assign n6536 = 4'b1111 - n6534;
  // gpu:811
  assign n6538 = controlreaddata[3:0];
  // gpu:812
  assign n6540 = {29'b0, paletteindex};  // uext
  // gpu:812
  assign n6542 = n6540 == 32'b00000000000000000000000000000111;
  // gpu:816
  assign n6543 = {29'b0, paletteindex};  // uext
  // gpu:816
  assign n6545 = n6543 + 32'b00000000000000000000000000000001;
  // gpu:816
  assign n6546 = n6545[2:0];  // trunc
  // gpu:812
  assign n6549 = n6542 ? 3'b101 : 3'b011;
  // gpu:812
  assign n6550 = n6542 ? paletteindex : n6546;
  // gpu:812
  assign n6552 = n6542 ? 5'b00001 : drawstate;
  // gpu:808
  assign n6554 = n6517 ? n6549 : 3'b101;
  // gpu:808
  assign n6556 = n6517 ? 2'b00 : bytecount;
  // gpu:808
  assign n6557 = n6517 ? n6550 : paletteindex;
  // gpu:808
  assign n6558 = n6517 ? n9057 : penindex;
  // gpu:808
  assign n6560 = n6517 ? n6552 : 5'b00001;
  // gpu:807
  assign n6562 = controlstep == 4'b1011;
  // gpu:713
  assign n6563 = {n6562, n6516, n6503, n6486, n6471, n6460, n6441, n6430, n6419, n6401, n6399, n6397};
  // gpu:124
  assign n6564 = {n6222, n6223};
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6566 = n6564;
      12'b010000000000: n6566 = n6564;
      12'b001000000000: n6566 = n6564;
      12'b000100000000: n6566 = n6564;
      12'b000010000000: n6566 = n6564;
      12'b000001000000: n6566 = n6564;
      12'b000000100000: n6566 = n6564;
      12'b000000010000: n6566 = n6564;
      12'b000000001000: n6566 = n6412;
      12'b000000000100: n6566 = n6564;
      12'b000000000010: n6566 = n6564;
      12'b000000000001: n6566 = n6564;
      default: n6566 = 16'bX;
    endcase
  // gpu:125
  assign n6567 = {n6230, n6231};
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6569 = n6567;
      12'b010000000000: n6569 = n6567;
      12'b001000000000: n6569 = n6567;
      12'b000100000000: n6569 = n6567;
      12'b000010000000: n6569 = n6567;
      12'b000001000000: n6569 = n6567;
      12'b000000100000: n6569 = n6567;
      12'b000000010000: n6569 = n6424;
      12'b000000001000: n6569 = n6567;
      12'b000000000100: n6569 = n6567;
      12'b000000000010: n6569 = n6567;
      12'b000000000001: n6569 = n6567;
      default: n6569 = 16'bX;
    endcase
  // gpu:126
  assign n6570 = {n6238, n6239};
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6572 = n6570;
      12'b010000000000: n6572 = n6570;
      12'b001000000000: n6572 = n6570;
      12'b000100000000: n6572 = n6570;
      12'b000010000000: n6572 = n6570;
      12'b000001000000: n6572 = n6570;
      12'b000000100000: n6572 = n6435;
      12'b000000010000: n6572 = n6570;
      12'b000000001000: n6572 = n6570;
      12'b000000000100: n6572 = n6570;
      12'b000000000010: n6572 = n6570;
      12'b000000000001: n6572 = n6570;
      default: n6572 = 16'bX;
    endcase
  // gpu:127
  assign n6573 = {n6246, n6247};
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6575 = n6573;
      12'b010000000000: n6575 = n6573;
      12'b001000000000: n6575 = n6573;
      12'b000100000000: n6575 = n6573;
      12'b000010000000: n6575 = n6573;
      12'b000001000000: n6575 = n6451;
      12'b000000100000: n6575 = n6573;
      12'b000000010000: n6575 = n6573;
      12'b000000001000: n6575 = n6573;
      12'b000000000100: n6575 = n6573;
      12'b000000000010: n6575 = n6573;
      12'b000000000001: n6575 = n6573;
      default: n6575 = 16'bX;
    endcase
  // gpu:128
  assign n6576 = {n6254, n6255};
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6578 = n6576;
      12'b010000000000: n6578 = n6576;
      12'b001000000000: n6578 = n6576;
      12'b000100000000: n6578 = n6576;
      12'b000010000000: n6578 = n6465;
      12'b000001000000: n6578 = n6576;
      12'b000000100000: n6578 = n6576;
      12'b000000010000: n6578 = n6576;
      12'b000000001000: n6578 = n6576;
      12'b000000000100: n6578 = n6576;
      12'b000000000010: n6578 = n6576;
      12'b000000000001: n6578 = n6576;
      default: n6578 = 16'bX;
    endcase
  // gpu:129
  assign n6579 = {n6262, n6263};
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6581 = n6579;
      12'b010000000000: n6581 = n6579;
      12'b001000000000: n6581 = n6579;
      12'b000100000000: n6581 = n6481;
      12'b000010000000: n6581 = n6579;
      12'b000001000000: n6581 = n6579;
      12'b000000100000: n6581 = n6579;
      12'b000000010000: n6581 = n6579;
      12'b000000001000: n6581 = n6579;
      12'b000000000100: n6581 = n6579;
      12'b000000000010: n6581 = n6579;
      12'b000000000001: n6581 = n6579;
      default: n6581 = 16'bX;
    endcase
  // gpu:130
  assign n6582 = {n6270, n6271};
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6584 = n6582;
      12'b010000000000: n6584 = n6582;
      12'b001000000000: n6584 = n6496;
      12'b000100000000: n6584 = n6582;
      12'b000010000000: n6584 = n6582;
      12'b000001000000: n6584 = n6582;
      12'b000000100000: n6584 = n6582;
      12'b000000010000: n6584 = n6582;
      12'b000000001000: n6584 = n6582;
      12'b000000000100: n6584 = n6582;
      12'b000000000010: n6584 = n6582;
      12'b000000000001: n6584 = n6582;
      default: n6584 = 16'bX;
    endcase
  // gpu:131
  assign n6585 = {n6278, n6279};
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6587 = n6585;
      12'b010000000000: n6587 = n6508;
      12'b001000000000: n6587 = n6585;
      12'b000100000000: n6587 = n6585;
      12'b000010000000: n6587 = n6585;
      12'b000001000000: n6587 = n6585;
      12'b000000100000: n6587 = n6585;
      12'b000000010000: n6587 = n6585;
      12'b000000001000: n6587 = n6585;
      12'b000000000100: n6587 = n6585;
      12'b000000000010: n6587 = n6585;
      12'b000000000001: n6587 = n6585;
      default: n6587 = 16'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6589 = n6344;
      12'b010000000000: n6589 = n6344;
      12'b001000000000: n6589 = n6344;
      12'b000100000000: n6589 = n6344;
      12'b000010000000: n6589 = n6344;
      12'b000001000000: n6589 = n6344;
      12'b000000100000: n6589 = n6344;
      12'b000000010000: n6589 = n6344;
      12'b000000001000: n6589 = n6344;
      12'b000000000100: n6589 = n6344;
      12'b000000000010: n6589 = n6344;
      12'b000000000001: n6589 = controlreaddata;
      default: n6589 = 8'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6591 = n6345;
      12'b010000000000: n6591 = n6345;
      12'b001000000000: n6591 = n6345;
      12'b000100000000: n6591 = n6345;
      12'b000010000000: n6591 = n6345;
      12'b000001000000: n6591 = n6345;
      12'b000000100000: n6591 = n6345;
      12'b000000010000: n6591 = n6345;
      12'b000000001000: n6591 = n6345;
      12'b000000000100: n6591 = n6345;
      12'b000000000010: n6591 = controlreaddata;
      12'b000000000001: n6591 = n6345;
      default: n6591 = 8'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6593 = n6346;
      12'b010000000000: n6593 = n6346;
      12'b001000000000: n6593 = n6346;
      12'b000100000000: n6593 = n6346;
      12'b000010000000: n6593 = n6346;
      12'b000001000000: n6593 = n6346;
      12'b000000100000: n6593 = n6346;
      12'b000000010000: n6593 = n6346;
      12'b000000001000: n6593 = n6346;
      12'b000000000100: n6593 = controlreaddata;
      12'b000000000010: n6593 = n6346;
      12'b000000000001: n6593 = n6346;
      default: n6593 = 8'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6596 = n6554;
      12'b010000000000: n6596 = 3'b011;
      12'b001000000000: n6596 = 3'b011;
      12'b000100000000: n6596 = 3'b011;
      12'b000010000000: n6596 = 3'b011;
      12'b000001000000: n6596 = 3'b011;
      12'b000000100000: n6596 = 3'b011;
      12'b000000010000: n6596 = 3'b011;
      12'b000000001000: n6596 = n6414;
      12'b000000000100: n6596 = 3'b011;
      12'b000000000010: n6596 = 3'b011;
      12'b000000000001: n6596 = 3'b011;
      default: n6596 = 3'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6602 = controlstep;
      12'b010000000000: n6602 = n6510;
      12'b001000000000: n6602 = n6497;
      12'b000100000000: n6602 = n6482;
      12'b000010000000: n6602 = n6467;
      12'b000001000000: n6602 = n6452;
      12'b000000100000: n6602 = n6437;
      12'b000000010000: n6602 = n6426;
      12'b000000001000: n6602 = n6410;
      12'b000000000100: n6602 = 4'b0011;
      12'b000000000010: n6602 = 4'b0010;
      12'b000000000001: n6602 = 4'b0001;
      default: n6602 = 4'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6607 = n6556;
      12'b010000000000: n6607 = n6512;
      12'b001000000000: n6607 = n6499;
      12'b000100000000: n6607 = n6484;
      12'b000010000000: n6607 = n6469;
      12'b000001000000: n6607 = n6454;
      12'b000000100000: n6607 = n6439;
      12'b000000010000: n6607 = n6428;
      12'b000000001000: n6607 = n6417;
      12'b000000000100: n6607 = 2'b00;
      12'b000000000010: n6607 = 2'b00;
      12'b000000000001: n6607 = 2'b00;
      default: n6607 = 2'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6609 = n6557;
      12'b010000000000: n6609 = paletteindex;
      12'b001000000000: n6609 = paletteindex;
      12'b000100000000: n6609 = paletteindex;
      12'b000010000000: n6609 = paletteindex;
      12'b000001000000: n6609 = paletteindex;
      12'b000000100000: n6609 = paletteindex;
      12'b000000010000: n6609 = paletteindex;
      12'b000000001000: n6609 = paletteindex;
      12'b000000000100: n6609 = paletteindex;
      12'b000000000010: n6609 = paletteindex;
      12'b000000000001: n6609 = paletteindex;
      default: n6609 = 3'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6611 = enable_stretch;
      12'b010000000000: n6611 = enable_stretch;
      12'b001000000000: n6611 = n6501;
      12'b000100000000: n6611 = enable_stretch;
      12'b000010000000: n6611 = enable_stretch;
      12'b000001000000: n6611 = n6456;
      12'b000000100000: n6611 = enable_stretch;
      12'b000000010000: n6611 = enable_stretch;
      12'b000000001000: n6611 = enable_stretch;
      12'b000000000100: n6611 = enable_stretch;
      12'b000000000010: n6611 = enable_stretch;
      12'b000000000001: n6611 = enable_stretch;
      default: n6611 = 1'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6613 = enable_tilt;
      12'b010000000000: n6613 = n6514;
      12'b001000000000: n6613 = enable_tilt;
      12'b000100000000: n6613 = enable_tilt;
      12'b000010000000: n6613 = enable_tilt;
      12'b000001000000: n6613 = n6458;
      12'b000000100000: n6613 = enable_tilt;
      12'b000000010000: n6613 = enable_tilt;
      12'b000000001000: n6613 = enable_tilt;
      12'b000000000100: n6613 = enable_tilt;
      12'b000000000010: n6613 = enable_tilt;
      12'b000000000001: n6613 = enable_tilt;
      default: n6613 = 1'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6615 = n6558;
      12'b010000000000: n6615 = penindex;
      12'b001000000000: n6615 = penindex;
      12'b000100000000: n6615 = penindex;
      12'b000010000000: n6615 = penindex;
      12'b000001000000: n6615 = penindex;
      12'b000000100000: n6615 = penindex;
      12'b000000010000: n6615 = penindex;
      12'b000000001000: n6615 = penindex;
      12'b000000000100: n6615 = penindex;
      12'b000000000010: n6615 = penindex;
      12'b000000000001: n6615 = penindex;
      default: n6615 = 64'bX;
    endcase
  // gpu:713
  always @*
    case (n6563)
      12'b100000000000: n6617 = n6560;
      12'b010000000000: n6617 = drawstate;
      12'b001000000000: n6617 = drawstate;
      12'b000100000000: n6617 = drawstate;
      12'b000010000000: n6617 = drawstate;
      12'b000001000000: n6617 = drawstate;
      12'b000000100000: n6617 = drawstate;
      12'b000000010000: n6617 = drawstate;
      12'b000000001000: n6617 = drawstate;
      12'b000000000100: n6617 = drawstate;
      12'b000000000010: n6617 = drawstate;
      12'b000000000001: n6617 = drawstate;
      default: n6617 = 5'bX;
    endcase
  // gpu:707
  assign n6619 = controlstate == 3'b100;
  // gpu:826
  assign n6621 = drawstate == 5'b00000;
  // gpu:826
  assign n6623 = n6621 ? 3'b001 : controlstate;
  // gpu:825
  assign n6625 = controlstate == 3'b101;
  // gpu:674
  assign n6626 = {n6625, n6619, n6394, n6379, n6377, n6361};
  // gpu:116
  assign n6627 = {n6158, n6159};
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6629 = n6627;
      6'b010000: n6629 = n6627;
      6'b001000: n6629 = n6627;
      6'b000100: n6629 = n6627;
      6'b000010: n6629 = scbnext;
      6'b000001: n6629 = n6627;
      default: n6629 = 16'bX;
    endcase
  // gpu:124
  assign n6630 = {n6222, n6223};
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6632 = n6630;
      6'b010000: n6632 = n6566;
      6'b001000: n6632 = n6630;
      6'b000100: n6632 = n6630;
      6'b000010: n6632 = n6630;
      6'b000001: n6632 = n6630;
      default: n6632 = 16'bX;
    endcase
  // gpu:125
  assign n6633 = {n6230, n6231};
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6635 = n6633;
      6'b010000: n6635 = n6569;
      6'b001000: n6635 = n6633;
      6'b000100: n6635 = n6633;
      6'b000010: n6635 = n6633;
      6'b000001: n6635 = n6633;
      default: n6635 = 16'bX;
    endcase
  // gpu:126
  assign n6636 = {n6238, n6239};
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6638 = n6636;
      6'b010000: n6638 = n6572;
      6'b001000: n6638 = n6636;
      6'b000100: n6638 = n6636;
      6'b000010: n6638 = n6636;
      6'b000001: n6638 = n6636;
      default: n6638 = 16'bX;
    endcase
  // gpu:127
  assign n6639 = {n6246, n6247};
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6641 = n6639;
      6'b010000: n6641 = n6575;
      6'b001000: n6641 = n6639;
      6'b000100: n6641 = n6639;
      6'b000010: n6641 = n6639;
      6'b000001: n6641 = n6639;
      default: n6641 = 16'bX;
    endcase
  // gpu:128
  assign n6642 = {n6254, n6255};
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6644 = n6642;
      6'b010000: n6644 = n6578;
      6'b001000: n6644 = n6642;
      6'b000100: n6644 = n6642;
      6'b000010: n6644 = n6642;
      6'b000001: n6644 = n6642;
      default: n6644 = 16'bX;
    endcase
  // gpu:129
  assign n6645 = {n6262, n6263};
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6647 = n6645;
      6'b010000: n6647 = n6581;
      6'b001000: n6647 = n6645;
      6'b000100: n6647 = n6645;
      6'b000010: n6647 = n6645;
      6'b000001: n6647 = n6645;
      default: n6647 = 16'bX;
    endcase
  // gpu:130
  assign n6648 = {n6270, n6271};
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6650 = n6648;
      6'b010000: n6650 = n6584;
      6'b001000: n6650 = n6648;
      6'b000100: n6650 = n6648;
      6'b000010: n6650 = n6648;
      6'b000001: n6650 = n6648;
      default: n6650 = 16'bX;
    endcase
  // gpu:131
  assign n6651 = {n6278, n6279};
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6653 = n6651;
      6'b010000: n6653 = n6587;
      6'b001000: n6653 = n6651;
      6'b000100: n6653 = n6651;
      6'b000010: n6653 = n6651;
      6'b000001: n6653 = n6651;
      default: n6653 = 16'bX;
    endcase
  // gpu:138
  assign n6654 = {n6334, n6335};
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6656 = n6654;
      6'b010000: n6656 = n6654;
      6'b001000: n6656 = n6654;
      6'b000100: n6656 = n6654;
      6'b000010: n6656 = scbnext;
      6'b000001: n6656 = n6654;
      default: n6656 = 16'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6658 = n6344;
      6'b010000: n6658 = n6589;
      6'b001000: n6658 = n6344;
      6'b000100: n6658 = n6344;
      6'b000010: n6658 = n6344;
      6'b000001: n6658 = n6344;
      default: n6658 = 8'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6660 = n6345;
      6'b010000: n6660 = n6591;
      6'b001000: n6660 = n6345;
      6'b000100: n6660 = n6345;
      6'b000010: n6660 = n6345;
      6'b000001: n6660 = n6345;
      default: n6660 = 8'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6662 = n6346;
      6'b010000: n6662 = n6593;
      6'b001000: n6662 = n6346;
      6'b000100: n6662 = n6346;
      6'b000010: n6662 = n6346;
      6'b000001: n6662 = n6346;
      default: n6662 = 8'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6664 = n6151;
      6'b010000: n6664 = n6151;
      6'b001000: n6664 = n6151;
      6'b000100: n6664 = n6151;
      6'b000010: n6664 = n6366;
      6'b000001: n6664 = n6151;
      default: n6664 = 1'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6667 = n6623;
      6'b010000: n6667 = n6596;
      6'b001000: n6667 = n6389;
      6'b000100: n6667 = 3'b011;
      6'b000010: n6667 = n6369;
      6'b000001: n6667 = n6359;
      default: n6667 = 3'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6669 = controlstep;
      6'b010000: n6669 = n6602;
      6'b001000: n6669 = controlstep;
      6'b000100: n6669 = controlstep;
      6'b000010: n6669 = n6371;
      6'b000001: n6669 = controlstep;
      default: n6669 = 4'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6671 = bytecount;
      6'b010000: n6671 = n6607;
      6'b001000: n6671 = n6390;
      6'b000100: n6671 = bytecount;
      6'b000010: n6671 = n6373;
      6'b000001: n6671 = bytecount;
      default: n6671 = 2'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6673 = controladdress;
      6'b010000: n6673 = controladdress;
      6'b001000: n6673 = n6391;
      6'b000100: n6673 = controladdress;
      6'b000010: n6673 = scbnext;
      6'b000001: n6673 = controladdress;
      default: n6673 = 16'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6675 = controlreaddata;
      6'b010000: n6675 = controlreaddata;
      6'b001000: n6675 = n6392;
      6'b000100: n6675 = controlreaddata;
      6'b000010: n6675 = controlreaddata;
      6'b000001: n6675 = controlreaddata;
      default: n6675 = 8'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6677 = lastreadbyte;
      6'b010000: n6677 = controlreaddata;
      6'b001000: n6677 = lastreadbyte;
      6'b000100: n6677 = lastreadbyte;
      6'b000010: n6677 = lastreadbyte;
      6'b000001: n6677 = lastreadbyte;
      default: n6677 = 8'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6679 = paletteindex;
      6'b010000: n6679 = n6609;
      6'b001000: n6679 = paletteindex;
      6'b000100: n6679 = paletteindex;
      6'b000010: n6679 = n6375;
      6'b000001: n6679 = paletteindex;
      default: n6679 = 3'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6682 = everonscreen;
      6'b010000: n6682 = everonscreen;
      6'b001000: n6682 = everonscreen;
      6'b000100: n6682 = everonscreen;
      6'b000010: n6682 = everonscreen;
      6'b000001: n6682 = 1'b0;
      default: n6682 = 1'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6684 = enable_stretch;
      6'b010000: n6684 = n6611;
      6'b001000: n6684 = enable_stretch;
      6'b000100: n6684 = enable_stretch;
      6'b000010: n6684 = enable_stretch;
      6'b000001: n6684 = enable_stretch;
      default: n6684 = 1'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6686 = enable_tilt;
      6'b010000: n6686 = n6613;
      6'b001000: n6686 = enable_tilt;
      6'b000100: n6686 = enable_tilt;
      6'b000010: n6686 = enable_tilt;
      6'b000001: n6686 = enable_tilt;
      default: n6686 = 1'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6688 = penindex;
      6'b010000: n6688 = n6615;
      6'b001000: n6688 = penindex;
      6'b000100: n6688 = penindex;
      6'b000010: n6688 = penindex;
      6'b000001: n6688 = penindex;
      default: n6688 = 64'bX;
    endcase
  // gpu:674
  always @*
    case (n6626)
      6'b100000: n6690 = drawstate;
      6'b010000: n6690 = n6617;
      6'b001000: n6690 = drawstate;
      6'b000100: n6690 = drawstate;
      6'b000010: n6690 = drawstate;
      6'b000001: n6690 = drawstate;
      default: n6690 = 5'bX;
    endcase
  // gpu:834
  assign n6694 = drawstate == 5'b00000;
  // gpu:844
  assign n6696 = screen_h_start + 16'b1000000000000000;
  // gpu:844
  assign n6698 = n6696 + 16'b0000000001010000;
  // gpu:845
  assign n6700 = screen_v_start + 16'b1000000000000000;
  // gpu:845
  assign n6702 = n6700 + 16'b0000000000110011;
  // gpu:850
  assign n6705 = sprctl1_startup ? 2'b10 : 2'b11;
  // gpu:852
  assign n6708 = sprctl1_startup ? 2'b01 : 2'b00;
  // gpu:849
  assign n6709 = sprctl1_startleft ? n6705 : n6708;
  // gpu:856
  assign n6710 = $signed(hposstrt) < $signed(screen_h_start);
  // gpu:856
  assign n6711 = $signed(hposstrt) >= $signed(screen_h_end);
  // gpu:856
  assign n6712 = n6710 | n6711;
  // gpu:856
  assign n6713 = $signed(vposstrt) < $signed(screen_v_start);
  // gpu:856
  assign n6714 = n6712 | n6713;
  // gpu:856
  assign n6715 = $signed(vposstrt) >= $signed(screen_v_end);
  // gpu:856
  assign n6716 = n6714 | n6715;
  // gpu:856
  assign n6719 = n6716 ? 1'b1 : 1'b0;
  // gpu:837
  assign n6722 = drawstate == 5'b00001;
  // gpu:864
  assign n6723 = {30'b0, quadrant};  // uext
  // gpu:864
  assign n6725 = n6723 == 32'b00000000000000000000000000000000;
  // gpu:864
  assign n6726 = {30'b0, quadrant};  // uext
  // gpu:864
  assign n6728 = n6726 == 32'b00000000000000000000000000000001;
  // gpu:864
  assign n6729 = n6725 | n6728;
  // gpu:865
  assign n6730 = ~sprctl0_hflip;
  // gpu:865
  assign n6733 = n6730 ? 2'b01 : 2'b11;
  // gpu:867
  assign n6734 = ~sprctl0_hflip;
  // gpu:867
  assign n6737 = n6734 ? 2'b11 : 2'b01;
  // gpu:864
  assign n6738 = n6729 ? n6733 : n6737;
  // gpu:870
  assign n6739 = {30'b0, quadrant};  // uext
  // gpu:870
  assign n6741 = n6739 == 32'b00000000000000000000000000000000;
  // gpu:870
  assign n6742 = {30'b0, quadrant};  // uext
  // gpu:870
  assign n6744 = n6742 == 32'b00000000000000000000000000000011;
  // gpu:870
  assign n6745 = n6741 | n6744;
  // gpu:871
  assign n6746 = ~sprctl0_vflip;
  // gpu:871
  assign n6749 = n6746 ? 2'b01 : 2'b11;
  // gpu:873
  assign n6750 = ~sprctl0_vflip;
  // gpu:873
  assign n6753 = n6750 ? 2'b11 : 2'b01;
  // gpu:870
  assign n6754 = n6745 ? n6749 : n6753;
  // gpu:880
  assign n6756 = quadrant == 2'b00;
  // gpu:881
  assign n6758 = quadrant == 2'b01;
  // gpu:882
  assign n6760 = quadrant == 2'b10;
  // gpu:883
  assign n6762 = quadrant == 2'b11;
  // gpu:879
  assign n6763 = {n6762, n6760, n6758, n6756};
  // gpu:879
  always @*
    case (n6763)
      4'b1000: n6769 = 2'b10;
      4'b0100: n6769 = 2'b11;
      4'b0010: n6769 = 2'b00;
      4'b0001: n6769 = 2'b01;
      default: n6769 = 2'bX;
    endcase
  // gpu:878
  assign n6770 = sprctl0_vflip ? n6769 : quadrant;
  // gpu:888
  assign n6772 = n6770 == 2'b00;
  // gpu:889
  assign n6774 = n6770 == 2'b01;
  // gpu:890
  assign n6776 = n6770 == 2'b10;
  // gpu:891
  assign n6778 = n6770 == 2'b11;
  // gpu:887
  assign n6779 = {n6778, n6776, n6774, n6772};
  // gpu:887
  always @*
    case (n6779)
      4'b1000: n6785 = 2'b00;
      4'b0100: n6785 = 2'b01;
      4'b0010: n6785 = 2'b10;
      4'b0001: n6785 = 2'b11;
      default: n6785 = 2'bX;
    endcase
  // gpu:886
  assign n6786 = sprctl0_hflip ? n6785 : n6770;
  // gpu:895
  assign n6787 = $signed(hposstrt) >= $signed(screen_h_start);
  // gpu:895
  assign n6788 = $signed(hposstrt) < $signed(world_h_mid);
  // gpu:895
  assign n6789 = n6787 | n6788;
  // gpu:895
  assign n6790 = $signed(vposstrt) < $signed(screen_v_end);
  // gpu:895
  assign n6791 = $signed(vposstrt) > $signed(world_v_mid);
  // gpu:895
  assign n6792 = n6790 | n6791;
  // gpu:895
  assign n6793 = n6792 & n6789;
  // gpu:895
  assign n6796 = n6793 ? 1'b1 : 1'b0;
  // gpu:895
  assign n6798 = n6786 == 2'b11;
  // gpu:896
  assign n6799 = $signed(hposstrt) >= $signed(screen_h_start);
  // gpu:896
  assign n6800 = $signed(hposstrt) < $signed(world_h_mid);
  // gpu:896
  assign n6801 = n6799 | n6800;
  // gpu:896
  assign n6802 = $signed(vposstrt) >= $signed(screen_v_start);
  // gpu:896
  assign n6803 = $signed(vposstrt) < $signed(world_v_mid);
  // gpu:896
  assign n6804 = n6802 | n6803;
  // gpu:896
  assign n6805 = n6804 & n6801;
  // gpu:896
  assign n6808 = n6805 ? 1'b1 : 1'b0;
  // gpu:896
  assign n6810 = n6786 == 2'b10;
  // gpu:897
  assign n6811 = $signed(hposstrt) < $signed(screen_h_end);
  // gpu:897
  assign n6812 = $signed(hposstrt) > $signed(world_h_mid);
  // gpu:897
  assign n6813 = n6811 | n6812;
  // gpu:897
  assign n6814 = $signed(vposstrt) >= $signed(screen_v_start);
  // gpu:897
  assign n6815 = $signed(vposstrt) < $signed(world_v_mid);
  // gpu:897
  assign n6816 = n6814 | n6815;
  // gpu:897
  assign n6817 = n6816 & n6813;
  // gpu:897
  assign n6820 = n6817 ? 1'b1 : 1'b0;
  // gpu:897
  assign n6822 = n6786 == 2'b01;
  // gpu:898
  assign n6823 = $signed(hposstrt) < $signed(screen_h_end);
  // gpu:898
  assign n6824 = $signed(hposstrt) > $signed(world_h_mid);
  // gpu:898
  assign n6825 = n6823 | n6824;
  // gpu:898
  assign n6826 = $signed(vposstrt) < $signed(screen_v_end);
  // gpu:898
  assign n6827 = $signed(vposstrt) > $signed(world_v_mid);
  // gpu:898
  assign n6828 = n6826 | n6827;
  // gpu:898
  assign n6829 = n6828 & n6825;
  // gpu:898
  assign n6832 = n6829 ? 1'b1 : 1'b0;
  // gpu:898
  assign n6834 = n6786 == 2'b00;
  // gpu:894
  assign n6835 = {n6834, n6822, n6810, n6798};
  // gpu:894
  always @*
    case (n6835)
      4'b1000: n6837 = n6832;
      4'b0100: n6837 = n6820;
      4'b0010: n6837 = n6808;
      4'b0001: n6837 = n6796;
      default: n6837 = 1'bX;
    endcase
  // gpu:876
  assign n6839 = superclip ? n6837 : 1'b1;
  // gpu:860
  assign n6843 = drawstate == 5'b00010;
  // gpu:908
  assign n6844 = ~lineinit;
  // gpu:908
  assign n6846 = linestate == 3'b100;
  // gpu:908
  assign n6847 = n6846 & n6844;
  // gpu:910
  assign n6848 = sprdline + sprdoff;
  // gpu:911
  assign n6850 = sprdoff == 16'b0000000000000001;
  // gpu:911
  assign n6852 = n6850 ? 5'b01100 : n6690;
  // gpu:912
  assign n6854 = sprdoff == 16'b0000000000000000;
  // gpu:912
  assign n6856 = n6854 ? 5'b01101 : n6852;
  // gpu:908
  assign n6857 = n6847 ? n6848 : n6635;
  // gpu:908
  assign n6858 = n6847 ? n6856 : n6690;
  // gpu:908
  assign n6861 = n6847 ? 1'b1 : 1'b0;
  // gpu:905
  assign n6862 = rendernext ? n6635 : n6857;
  // gpu:905
  assign n6864 = rendernext ? 5'b00100 : n6858;
  // gpu:905
  assign n6866 = rendernext ? 1'b0 : n6861;
  // gpu:904
  assign n6868 = drawstate == 5'b00011;
  // gpu:920
  assign n6869 = vposstrt - screen_v_start;
  // gpu:923
  assign n6870 = {{30{vsign[1]}}, vsign}; // sext
  // gpu:923
  assign n6872 = n6870 == 32'b00000000000000000000000000000001;
  // gpu:923
  assign n6874 = n6872 ? vsizoff : 16'b0000000000000000;
  // gpu:927
  assign n6876 = {29'b0, quadrantloop};  // uext
  // gpu:927
  assign n6878 = n6876 == 32'b00000000000000000000000000000000;
  // gpu:929
  assign n6879 = {{30{vsign[1]}}, vsign}; // sext
  // gpu:929
  assign n6880 = {{30{vquadoff[1]}}, vquadoff}; // sext
  // gpu:929
  assign n6881 = n6879 != n6880;
  // gpu:930
  assign n6882 = vposstrt - screen_v_start;
  // gpu:930
  assign n6884 = {{14{vsign[1]}}, vsign}; // sext
  // gpu:930
  assign n6885 = n6882 + n6884;
  // gpu:929
  assign n6886 = n6881 ? n6885 : n6869;
  // gpu:927
  assign n6887 = n6878 ? vsign : vquadoff;
  // gpu:927
  assign n6888 = n6878 ? n6869 : n6886;
  // gpu:918
  assign n6890 = drawstate == 5'b00100;
  // gpu:934
  assign n6891 = ~lineinit;
  // gpu:934
  assign n6892 = n6891 & lineinitdone;
  // gpu:937
  assign n6893 = vsizacum + sprvsiz;
  // gpu:937
  assign n6894 = {15'b0, n6893};  // uext
  // gpu:937
  assign n6895 = {1'b0, n6894};  // uext
  // gpu:937
  assign n6897 = $signed(n6895) / $signed(32'b00000000000000000000000100000000); // sdiv
  // gpu:937
  assign n6898 = n6897[7:0];  // trunc
  // gpu:938
  assign n6899 = vsizacum + sprvsiz;
  // gpu:938
  assign n6900 = {15'b0, n6899};  // uext
  // gpu:938
  assign n6902 = n6900 % 31'b0000000000000000000000100000000; // umod
  // gpu:938
  assign n6903 = n6902[15:0];  // trunc
  // gpu:940
  assign n6905 = sprdoff == 16'b0000000000000001;
  // gpu:941
  assign n6906 = sprdoff + sprdline;
  // gpu:934
  assign n6907 = n6921 ? n6906 : n6635;
  // gpu:940
  assign n6910 = n6905 ? 5'b01100 : 5'b00110;
  // gpu:940
  assign n6914 = n6905 ? 1'b1 : 1'b0;
  // gpu:946
  assign n6916 = sprdoff == 16'b0000000000000000;
  // gpu:946
  assign n6918 = n6916 ? 5'b01100 : n6910;
  // gpu:934
  assign n6920 = n6925 ? 3'b100 : quadrantloop;
  // gpu:934
  assign n6921 = n6905 & n6892;
  // gpu:135
  assign n6922 = {n6310, n6311};
  // gpu:934
  assign n6923 = n6892 ? n6903 : n6922;
  // gpu:934
  assign n6924 = n6892 ? n6918 : n6690;
  // gpu:934
  assign n6925 = n6916 & n6892;
  // gpu:934
  assign n6927 = n6892 ? 8'b00000000 : vloop;
  // gpu:934
  assign n6928 = n6892 ? n6898 : pixel_height;
  // gpu:934
  assign n6930 = n6892 ? n6914 : 1'b0;
  // gpu:933
  assign n6932 = drawstate == 5'b00101;
  // gpu:954
  assign n6934 = $unsigned(vloop) >= $unsigned(pixel_height);
  // gpu:954
  assign n6937 = n6934 ? 5'b00111 : 5'b01000;
  // gpu:955
  assign n6939 = {{30{vsign[1]}}, vsign}; // sext
  // gpu:955
  assign n6941 = n6939 == 32'b00000000000000000000000000000001;
  // gpu:955
  assign n6943 = $signed(voff_work) >= $signed(16'b0000000001100110);
  // gpu:955
  assign n6944 = n6943 & n6941;
  // gpu:955
  assign n6946 = n6944 ? 5'b00111 : n6937;
  // gpu:956
  assign n6947 = {{30{vsign[1]}}, vsign}; // sext
  // gpu:956
  assign n6949 = n6947 == 32'b11111111111111111111111111111111;
  // gpu:956
  assign n6951 = $signed(voff_work) < $signed(16'b0000000000000000);
  // gpu:956
  assign n6952 = n6951 & n6949;
  // gpu:956
  assign n6954 = n6952 ? 5'b00111 : n6946;
  // gpu:952
  assign n6956 = drawstate == 5'b00110;
  // gpu:961
  assign n6957 = {15'b0, stretch};  // uext
  // gpu:961
  assign n6958 = {1'b0, n6957};  // uext
  // gpu:961
  assign n6959 = {24'b0, pixel_height};  // uext
  // gpu:961
  assign n6960 = $signed(n6958) * $signed(n6959); // smul
  // gpu:961
  assign n6961 = n6960[30:0];  // trunc
  // gpu:961
  assign n6962 = n6961[15:0];  // trunc
  // gpu:961
  assign n6963 = sprvsiz + n6962;
  // gpu:960
  assign n6964 = sprsys_vstretch ? n6963 : n6647;
  // gpu:963
  assign n6965 = sprdline + sprdoff;
  // gpu:958
  assign n6967 = drawstate == 5'b00111;
  // gpu:967
  assign n6969 = $signed(voff_work) >= $signed(16'b0000000000000000);
  // gpu:967
  assign n6971 = $signed(voff_work) < $signed(16'b0000000001100110);
  // gpu:967
  assign n6972 = n6971 & n6969;
  // gpu:968
  assign n6973 = {15'b0, hposstrt};  // uext
  // gpu:968
  assign n6974 = {1'b0, n6973};  // uext
  // gpu:968
  assign n6975 = tiltacum[15:8];
  // gpu:968
  assign n6976 = {{24{n6975[7]}}, n6975}; // sext
  // gpu:968
  assign n6977 = n6974 + n6976;
  // gpu:969
  assign n6978 = n6977[30:0];  // trunc
  // gpu:969
  assign n6979 = n6978[15:0];  // trunc
  // gpu:971
  assign n6981 = n6977[15:0];  // trunc
  // gpu:971
  assign n6982 = n6981 - screen_h_start;
  // gpu:974
  assign n6983 = {{30{hsign[1]}}, hsign}; // sext
  // gpu:974
  assign n6985 = n6983 == 32'b00000000000000000000000000000001;
  // gpu:974
  assign n6987 = n6985 ? hsizoff : 16'b0000000000000000;
  // gpu:978
  assign n6989 = {29'b0, quadrantloop};  // uext
  // gpu:978
  assign n6991 = n6989 == 32'b00000000000000000000000000000000;
  // gpu:980
  assign n6992 = {{30{hsign[1]}}, hsign}; // sext
  // gpu:980
  assign n6993 = {{30{hquadoff[1]}}, hquadoff}; // sext
  // gpu:980
  assign n6994 = n6992 != n6993;
  // gpu:981
  assign n6995 = n6977[15:0];  // trunc
  // gpu:981
  assign n6996 = n6995 - screen_h_start;
  // gpu:981
  assign n6998 = {{14{hsign[1]}}, hsign}; // sext
  // gpu:981
  assign n6999 = n6996 + n6998;
  // gpu:980
  assign n7000 = n6994 ? n6999 : n6982;
  // gpu:967
  assign n7001 = n7010 ? hsign : hquadoff;
  // gpu:978
  assign n7002 = n6991 ? n6982 : n7000;
  // gpu:967
  assign n7003 = n6972 ? 8'b00000000 : n6166;
  // gpu:967
  assign n7004 = n6972 ? n6979 : n6638;
  // gpu:967
  assign n7007 = n6972 ? 5'b01010 : 5'b01001;
  // gpu:967
  assign n7009 = n6972 ? 1'b0 : onscreen;
  // gpu:967
  assign n7010 = n6991 & n6972;
  // gpu:967
  assign n7011 = n6972 ? n7002 : hoff_work;
  // gpu:967
  assign n7012 = n6972 ? n6987 : hsizacum;
  // gpu:967
  assign n7015 = n6972 ? 1'b1 : 1'b0;
  // gpu:966
  assign n7018 = drawstate == 5'b01000;
  // gpu:995
  assign n7020 = {{14{vsign[1]}}, vsign}; // sext
  // gpu:995
  assign n7021 = voff_work + n7020;
  // gpu:998
  assign n7022 = sprhsiz + stretch;
  // gpu:997
  assign n7023 = enable_stretch ? n7022 : n6644;
  // gpu:1002
  assign n7024 = tiltacum + tilt;
  // gpu:117
  assign n7025 = {n6166, n6167};
  // gpu:1001
  assign n7026 = enable_tilt ? n7024 : n7025;
  // gpu:1004
  assign n7028 = vloop + 8'b00000001;
  // gpu:991
  assign n7030 = drawstate == 5'b01001;
  // gpu:1007
  assign n7031 = ~lineinit;
  // gpu:1007
  assign n7033 = linestate == 3'b100;
  // gpu:1007
  assign n7034 = n7033 & n7031;
  // gpu:1007
  assign n7035 = ~linegetpixel;
  // gpu:1007
  assign n7036 = n7035 & n7034;
  // gpu:1012
  assign n7037 = lineshiftreg[11];
  // gpu:1012
  assign n7039 = sprctl0_pixelbits == 3'b001;
  // gpu:1013
  assign n7040 = lineshiftreg[11:10];
  // gpu:1013
  assign n7042 = sprctl0_pixelbits == 3'b010;
  // gpu:1014
  assign n7043 = lineshiftreg[11:9];
  // gpu:1014
  assign n7045 = sprctl0_pixelbits == 3'b011;
  // gpu:1015
  assign n7046 = lineshiftreg[11:8];
  // gpu:1015
  assign n7048 = sprctl0_pixelbits == 3'b100;
  // gpu:1011
  assign n7049 = {n7048, n7045, n7042, n7039};
  // gpu:1013
  assign n7050 = n7040[0];
  // gpu:1014
  assign n7051 = n7043[0];
  // gpu:1015
  assign n7052 = n7046[0];
  // gpu:1011
  always @*
    case (n7049)
      4'b1000: n7054 = n7052;
      4'b0100: n7054 = n7051;
      4'b0010: n7054 = n7050;
      4'b0001: n7054 = n7037;
      default: n7054 = 1'bX;
    endcase
  // gpu:1013
  assign n7055 = n7040[1];
  // gpu:1014
  assign n7056 = n7043[1];
  // gpu:1015
  assign n7057 = n7046[1];
  // gpu:1011
  always @*
    case (n7049)
      4'b1000: n7060 = n7057;
      4'b0100: n7060 = n7056;
      4'b0010: n7060 = n7055;
      4'b0001: n7060 = 1'b0;
      default: n7060 = 1'bX;
    endcase
  // gpu:1014
  assign n7061 = n7043[2];
  // gpu:1015
  assign n7062 = n7046[2];
  // gpu:1011
  always @*
    case (n7049)
      4'b1000: n7065 = n7062;
      4'b0100: n7065 = n7061;
      4'b0010: n7065 = 1'b0;
      4'b0001: n7065 = 1'b0;
      default: n7065 = 1'bX;
    endcase
  // gpu:1015
  assign n7066 = n7046[3];
  // gpu:1011
  always @*
    case (n7049)
      4'b1000: n7069 = n7066;
      4'b0100: n7069 = 1'b0;
      4'b0010: n7069 = 1'b0;
      4'b0001: n7069 = 1'b0;
      default: n7069 = 1'bX;
    endcase
  // gpu:1018
  assign n7074 = {30'b0, linetype};  // uext
  // gpu:1018
  assign n7076 = n7074 == 32'b00000000000000000000000000000001;
  // gpu:1018
  assign n7077 = {29'b0, sprctl0_pixelbits};  // uext
  // gpu:1018
  assign n7078 = {21'b0, linerepeatcount};  // uext
  // gpu:1018
  assign n7079 = $signed(n7077) >= $signed(n7078);
  // gpu:1018
  assign n7080 = n7079 & n7076;
  // gpu:582
  assign n7082 = {n7069, n7065, n7060, n7054};
  // gpu:1018
  assign n7083 = n7082 == 4'b0000;
  // gpu:1018
  assign n7084 = n7083 & n7080;
  // gpu:1018
  assign n7085 = line_end | n7084;
  // gpu:1023
  assign n7086 = hsizacum + sprhsiz;
  // gpu:1023
  assign n7087 = {15'b0, n7086};  // uext
  // gpu:1023
  assign n7089 = n7087 % 31'b0000000000000000000000100000000; // umod
  // gpu:1023
  assign n7090 = n7089[15:0];  // trunc
  // gpu:1024
  assign n7091 = hsizacum + sprhsiz;
  // gpu:1024
  assign n7092 = {15'b0, n7091};  // uext
  // gpu:1024
  assign n7093 = {1'b0, n7092};  // uext
  // gpu:1024
  assign n7095 = $signed(n7093) / $signed(32'b00000000000000000000000100000000); // sdiv
  // gpu:1024
  assign n7096 = n7095[7:0];  // trunc
  // gpu:1025
  assign n7097 = hsizacum + sprhsiz;
  // gpu:1025
  assign n7098 = {15'b0, n7097};  // uext
  // gpu:1025
  assign n7099 = {1'b0, n7098};  // uext
  // gpu:1025
  assign n7101 = $signed(n7099) / $signed(32'b00000000000000000000000100000000); // sdiv
  // gpu:1025
  assign n7103 = n7101 == 32'b00000000000000000000000000000000;
  // gpu:1025
  assign n7106 = n7103 ? 5'b01010 : 5'b01011;
  // gpu:1018
  assign n7109 = n7085 ? 5'b01001 : n7106;
  // gpu:1018
  assign n7111 = n7085 ? hloop : 8'b00000001;
  // gpu:1018
  assign n7112 = n7085 ? hsizacum : n7090;
  // gpu:1018
  assign n7113 = n7085 ? pixel_width : n7096;
  // gpu:1007
  assign n7114 = n7036 ? n7109 : n6690;
  // gpu:1007
  assign n7115 = n7036 ? n7111 : hloop;
  // gpu:1007
  assign n7116 = n7036 ? n7112 : hsizacum;
  // gpu:1007
  assign n7117 = n7036 ? n7113 : pixel_width;
  // gpu:1007
  assign n7120 = n7036 ? 1'b1 : 1'b0;
  // gpu:1006
  assign n7124 = drawstate == 5'b01010;
  // gpu:1032
  assign n7125 = ~writefifo_nearfull;
  // gpu:1033
  assign n7127 = $unsigned(hloop) >= $unsigned(pixel_width);
  // gpu:1033
  assign n7129 = n7127 ? 5'b01010 : n6690;
  // gpu:1037
  assign n7131 = $signed(hoff_work) >= $signed(16'b0000000000000000);
  // gpu:1037
  assign n7133 = $signed(hoff_work) < $signed(16'b0000000010100000);
  // gpu:1037
  assign n7134 = n7133 & n7131;
  // gpu:1042
  assign n7136 = onscreen ? 5'b01001 : n7129;
  // gpu:1032
  assign n7138 = n7151 ? 1'b1 : n6682;
  // gpu:1037
  assign n7139 = n7134 ? n7129 : n7136;
  // gpu:1032
  assign n7141 = n7153 ? 1'b1 : onscreen;
  // gpu:1032
  assign n7142 = n7155 ? hoff_work : hoff_write;
  // gpu:1037
  assign n7145 = n7134 ? 1'b1 : 1'b0;
  // gpu:1045
  assign n7147 = {{14{hsign[1]}}, hsign}; // sext
  // gpu:1045
  assign n7148 = hoff_work + n7147;
  // gpu:1046
  assign n7150 = hloop + 8'b00000001;
  // gpu:1032
  assign n7151 = n7134 & n7125;
  // gpu:1032
  assign n7152 = n7125 ? n7139 : n6690;
  // gpu:1032
  assign n7153 = n7134 & n7125;
  // gpu:1032
  assign n7154 = n7125 ? n7148 : hoff_work;
  // gpu:1032
  assign n7155 = n7134 & n7125;
  // gpu:1032
  assign n7156 = n7125 ? n7150 : hloop;
  // gpu:1032
  assign n7158 = n7125 ? n7145 : 1'b0;
  // gpu:1031
  assign n7160 = drawstate == 5'b01011;
  // gpu:1050
  assign n7161 = {29'b0, quadrantloop};  // uext
  // gpu:1050
  assign n7163 = $signed(n7161) < $signed(32'b00000000000000000000000000000011);
  // gpu:1051
  assign n7164 = {29'b0, quadrantloop};  // uext
  // gpu:1051
  assign n7166 = n7164 + 32'b00000000000000000000000000000001;
  // gpu:1051
  assign n7167 = n7166[2:0];  // trunc
  // gpu:1053
  assign n7168 = {30'b0, quadrant};  // uext
  // gpu:1053
  assign n7170 = $signed(n7168) < $signed(32'b00000000000000000000000000000011);
  // gpu:1054
  assign n7171 = {30'b0, quadrant};  // uext
  // gpu:1054
  assign n7173 = n7171 + 32'b00000000000000000000000000000001;
  // gpu:1054
  assign n7174 = n7173[1:0];  // trunc
  // gpu:1053
  assign n7176 = n7170 ? n7174 : 2'b00;
  // gpu:1050
  assign n7179 = n7163 ? 5'b00010 : 5'b01101;
  // gpu:1050
  assign n7180 = n7163 ? n7167 : quadrantloop;
  // gpu:1050
  assign n7181 = n7163 ? n7176 : quadrant;
  // gpu:1049
  assign n7183 = drawstate == 5'b01100;
  // gpu:1063
  assign n7185 = memstate == 3'b000;
  // gpu:1063
  assign n7186 = writefifo_empty & n7185;
  // gpu:1063
  assign n7187 = ~rampixelwrite;
  // gpu:1063
  assign n7188 = n7187 & n7186;
  // gpu:1066
  assign n7189 = scbadr + colloff;
  // gpu:1063
  assign n7190 = n7188 ? n7189 : n6673;
  // gpu:1063
  assign n7192 = n7188 ? 5'b01110 : n6690;
  // gpu:1063
  assign n7194 = n7188 ? 1'b0 : linerequest;
  // gpu:1062
  assign n7196 = drawstate == 5'b01101;
  // gpu:1069
  assign n7198 = drawstate == 5'b01110;
  // gpu:1073
  assign n7199 = ~dma_active_1;
  // gpu:1073
  assign n7200 = cpu_idle_1 & n7199;
  // gpu:1081
  assign n7201 = ~everonscreen;
  // gpu:219
  assign n7203 = controlreaddata[7];
  // gpu:1080
  assign n7204 = n7208 ? 1'b1 : n7203;
  // gpu:1080
  assign n7206 = ever_on ? 1'b1 : n6350;
  // gpu:1080
  assign n7208 = n7201 & ever_on;
  // gpu:219
  assign n7209 = controlreaddata[6:0];
  // gpu:1080
  assign n7212 = ever_on ? 5'b10000 : 5'b00000;
  // gpu:1087
  assign n7214 = ~sprcoll_collide;
  // gpu:1087
  assign n7215 = ~sprsys_nocollide;
  // gpu:1087
  assign n7216 = n7215 & n7214;
  // gpu:1088
  assign n7218 = sprctl0_type == 3'b010;
  // gpu:1088
  assign n7220 = sprctl0_type == 3'b011;
  // gpu:1088
  assign n7221 = n7218 | n7220;
  // gpu:1088
  assign n7223 = sprctl0_type == 3'b100;
  // gpu:1088
  assign n7224 = n7221 | n7223;
  // gpu:1088
  assign n7226 = sprctl0_type == 3'b110;
  // gpu:1088
  assign n7227 = n7224 | n7226;
  // gpu:1088
  assign n7229 = sprctl0_type == 3'b111;
  // gpu:1088
  assign n7230 = n7227 | n7229;
  // gpu:1091
  assign n7232 = ~everonscreen;
  // gpu:1091
  assign n7233 = n7232 & ever_on;
  // gpu:219
  assign n7235 = n7231[3];
  // gpu:1091
  assign n7236 = n7233 ? 1'b1 : n7235;
  // gpu:219
  assign n7237 = n7231[2:0];
  // gpu:1087
  assign n7239 = n7245 ? 1'b1 : n7206;
  // gpu:1088
  assign n7240 = {n7236, n7237, collision};
  // gpu:219
  assign n7241 = {n7204, n7209};
  // gpu:1088
  assign n7242 = n7230 ? n7240 : n7241;
  // gpu:1087
  assign n7244 = n7248 ? 5'b10000 : n7212;
  // gpu:1087
  assign n7245 = n7230 & n7216;
  // gpu:219
  assign n7246 = {n7204, n7209};
  // gpu:1087
  assign n7247 = n7216 ? n7242 : n7246;
  // gpu:1087
  assign n7248 = n7230 & n7216;
  // gpu:1073
  assign n7249 = n7200 ? n7239 : n6350;
  // gpu:1073
  assign n7250 = n7200 ? n7247 : controlwritedata;
  // gpu:1073
  assign n7251 = n7200 ? n7244 : n6690;
  // gpu:1072
  assign n7253 = drawstate == 5'b01111;
  // gpu:1102
  assign n7254 = ~controlwe;
  // gpu:1102
  assign n7255 = ~dma_active;
  // gpu:1102
  assign n7256 = cpu_idle & n7255;
  // gpu:1102
  assign n7257 = n7254 | n7256;
  // gpu:1102
  assign n7259 = n7257 ? 5'b00000 : n6690;
  // gpu:1101
  assign n7261 = drawstate == 5'b10000;
  // gpu:832
  assign n7262 = {n7261, n7253, n7198, n7196, n7183, n7160, n7124, n7030, n7018, n6967, n6956, n6932, n6890, n6868, n6843, n6722, n6694};
  // gpu:1001
  assign n7264 = n7026[7:0];
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7266 = n6167;
      17'b01000000000000000: n7266 = n6167;
      17'b00100000000000000: n7266 = n6167;
      17'b00010000000000000: n7266 = n6167;
      17'b00001000000000000: n7266 = n6167;
      17'b00000100000000000: n7266 = n6167;
      17'b00000010000000000: n7266 = n6167;
      17'b00000001000000000: n7266 = n7264;
      17'b00000000100000000: n7266 = n6167;
      17'b00000000010000000: n7266 = n6167;
      17'b00000000001000000: n7266 = n6167;
      17'b00000000000100000: n7266 = n6167;
      17'b00000000000010000: n7266 = 8'b00000000;
      17'b00000000000001000: n7266 = n6167;
      17'b00000000000000100: n7266 = n6167;
      17'b00000000000000010: n7266 = n6167;
      17'b00000000000000001: n7266 = n6167;
      default: n7266 = 8'bX;
    endcase
  // gpu:1001
  assign n7268 = n7026[15:8];
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7270 = n6166;
      17'b01000000000000000: n7270 = n6166;
      17'b00100000000000000: n7270 = n6166;
      17'b00010000000000000: n7270 = n6166;
      17'b00001000000000000: n7270 = n6166;
      17'b00000100000000000: n7270 = n6166;
      17'b00000010000000000: n7270 = n6166;
      17'b00000001000000000: n7270 = n7268;
      17'b00000000100000000: n7270 = n7003;
      17'b00000000010000000: n7270 = n6166;
      17'b00000000001000000: n7270 = n6166;
      17'b00000000000100000: n7270 = n6166;
      17'b00000000000010000: n7270 = 8'b00000000;
      17'b00000000000001000: n7270 = n6166;
      17'b00000000000000100: n7270 = n6166;
      17'b00000000000000010: n7270 = n6166;
      17'b00000000000000001: n7270 = n6166;
      default: n7270 = 8'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7272 = n6635;
      17'b01000000000000000: n7272 = n6635;
      17'b00100000000000000: n7272 = n6635;
      17'b00010000000000000: n7272 = n6635;
      17'b00001000000000000: n7272 = n6635;
      17'b00000100000000000: n7272 = n6635;
      17'b00000010000000000: n7272 = n6635;
      17'b00000001000000000: n7272 = n6635;
      17'b00000000100000000: n7272 = n6635;
      17'b00000000010000000: n7272 = n6965;
      17'b00000000001000000: n7272 = n6635;
      17'b00000000000100000: n7272 = n6907;
      17'b00000000000010000: n7272 = n6635;
      17'b00000000000001000: n7272 = n6862;
      17'b00000000000000100: n7272 = n6635;
      17'b00000000000000010: n7272 = n6635;
      17'b00000000000000001: n7272 = n6635;
      default: n7272 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7274 = n6638;
      17'b01000000000000000: n7274 = n6638;
      17'b00100000000000000: n7274 = n6638;
      17'b00010000000000000: n7274 = n6638;
      17'b00001000000000000: n7274 = n6638;
      17'b00000100000000000: n7274 = n6638;
      17'b00000010000000000: n7274 = n6638;
      17'b00000001000000000: n7274 = n6638;
      17'b00000000100000000: n7274 = n7004;
      17'b00000000010000000: n7274 = n6638;
      17'b00000000001000000: n7274 = n6638;
      17'b00000000000100000: n7274 = n6638;
      17'b00000000000010000: n7274 = n6638;
      17'b00000000000001000: n7274 = n6638;
      17'b00000000000000100: n7274 = n6638;
      17'b00000000000000010: n7274 = n6638;
      17'b00000000000000001: n7274 = n6638;
      default: n7274 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7276 = n6644;
      17'b01000000000000000: n7276 = n6644;
      17'b00100000000000000: n7276 = n6644;
      17'b00010000000000000: n7276 = n6644;
      17'b00001000000000000: n7276 = n6644;
      17'b00000100000000000: n7276 = n6644;
      17'b00000010000000000: n7276 = n6644;
      17'b00000001000000000: n7276 = n7023;
      17'b00000000100000000: n7276 = n6644;
      17'b00000000010000000: n7276 = n6644;
      17'b00000000001000000: n7276 = n6644;
      17'b00000000000100000: n7276 = n6644;
      17'b00000000000010000: n7276 = n6644;
      17'b00000000000001000: n7276 = n6644;
      17'b00000000000000100: n7276 = n6644;
      17'b00000000000000010: n7276 = n6644;
      17'b00000000000000001: n7276 = n6644;
      default: n7276 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7278 = n6647;
      17'b01000000000000000: n7278 = n6647;
      17'b00100000000000000: n7278 = n6647;
      17'b00010000000000000: n7278 = n6647;
      17'b00001000000000000: n7278 = n6647;
      17'b00000100000000000: n7278 = n6647;
      17'b00000010000000000: n7278 = n6647;
      17'b00000001000000000: n7278 = n6647;
      17'b00000000100000000: n7278 = n6647;
      17'b00000000010000000: n7278 = n6964;
      17'b00000000001000000: n7278 = n6647;
      17'b00000000000100000: n7278 = n6647;
      17'b00000000000010000: n7278 = n6647;
      17'b00000000000001000: n7278 = n6647;
      17'b00000000000000100: n7278 = n6647;
      17'b00000000000000010: n7278 = n6647;
      17'b00000000000000001: n7278 = n6647;
      default: n7278 = 16'bX;
    endcase
  // gpu:135
  assign n7279 = {n6310, n6311};
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7281 = n7279;
      17'b01000000000000000: n7281 = n7279;
      17'b00100000000000000: n7281 = n7279;
      17'b00010000000000000: n7281 = n7279;
      17'b00001000000000000: n7281 = n7279;
      17'b00000100000000000: n7281 = n7279;
      17'b00000010000000000: n7281 = n7279;
      17'b00000001000000000: n7281 = n7279;
      17'b00000000100000000: n7281 = n7279;
      17'b00000000010000000: n7281 = n7279;
      17'b00000000001000000: n7281 = n7279;
      17'b00000000000100000: n7281 = n6923;
      17'b00000000000010000: n7281 = n6874;
      17'b00000000000001000: n7281 = n7279;
      17'b00000000000000100: n7281 = n7279;
      17'b00000000000000010: n7281 = n7279;
      17'b00000000000000001: n7281 = n7279;
      default: n7281 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7283 = n6673;
      17'b01000000000000000: n7283 = n6673;
      17'b00100000000000000: n7283 = n6673;
      17'b00010000000000000: n7283 = n7190;
      17'b00001000000000000: n7283 = n6673;
      17'b00000100000000000: n7283 = n6673;
      17'b00000010000000000: n7283 = n6673;
      17'b00000001000000000: n7283 = n6673;
      17'b00000000100000000: n7283 = n6673;
      17'b00000000010000000: n7283 = n6673;
      17'b00000000001000000: n7283 = n6673;
      17'b00000000000100000: n7283 = n6673;
      17'b00000000000010000: n7283 = n6673;
      17'b00000000000001000: n7283 = n6673;
      17'b00000000000000100: n7283 = n6673;
      17'b00000000000000010: n7283 = n6673;
      17'b00000000000000001: n7283 = n6673;
      default: n7283 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7285 = n6350;
      17'b01000000000000000: n7285 = n7249;
      17'b00100000000000000: n7285 = n6350;
      17'b00010000000000000: n7285 = n6350;
      17'b00001000000000000: n7285 = n6350;
      17'b00000100000000000: n7285 = n6350;
      17'b00000010000000000: n7285 = n6350;
      17'b00000001000000000: n7285 = n6350;
      17'b00000000100000000: n7285 = n6350;
      17'b00000000010000000: n7285 = n6350;
      17'b00000000001000000: n7285 = n6350;
      17'b00000000000100000: n7285 = n6350;
      17'b00000000000010000: n7285 = n6350;
      17'b00000000000001000: n7285 = n6350;
      17'b00000000000000100: n7285 = n6350;
      17'b00000000000000010: n7285 = n6350;
      17'b00000000000000001: n7285 = n6350;
      default: n7285 = 1'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7287 = controlwritedata;
      17'b01000000000000000: n7287 = n7250;
      17'b00100000000000000: n7287 = controlwritedata;
      17'b00010000000000000: n7287 = controlwritedata;
      17'b00001000000000000: n7287 = controlwritedata;
      17'b00000100000000000: n7287 = controlwritedata;
      17'b00000010000000000: n7287 = controlwritedata;
      17'b00000001000000000: n7287 = controlwritedata;
      17'b00000000100000000: n7287 = controlwritedata;
      17'b00000000010000000: n7287 = controlwritedata;
      17'b00000000001000000: n7287 = controlwritedata;
      17'b00000000000100000: n7287 = controlwritedata;
      17'b00000000000010000: n7287 = controlwritedata;
      17'b00000000000001000: n7287 = controlwritedata;
      17'b00000000000000100: n7287 = controlwritedata;
      17'b00000000000000010: n7287 = controlwritedata;
      17'b00000000000000001: n7287 = controlwritedata;
      default: n7287 = 8'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7289 = n6682;
      17'b01000000000000000: n7289 = n6682;
      17'b00100000000000000: n7289 = n6682;
      17'b00010000000000000: n7289 = n6682;
      17'b00001000000000000: n7289 = n6682;
      17'b00000100000000000: n7289 = n7138;
      17'b00000010000000000: n7289 = n6682;
      17'b00000001000000000: n7289 = n6682;
      17'b00000000100000000: n7289 = n6682;
      17'b00000000010000000: n7289 = n6682;
      17'b00000000001000000: n7289 = n6682;
      17'b00000000000100000: n7289 = n6682;
      17'b00000000000010000: n7289 = n6682;
      17'b00000000000001000: n7289 = n6682;
      17'b00000000000000100: n7289 = n6682;
      17'b00000000000000010: n7289 = n6682;
      17'b00000000000000001: n7289 = n6682;
      default: n7289 = 1'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7297 = n7259;
      17'b01000000000000000: n7297 = n7251;
      17'b00100000000000000: n7297 = 5'b01111;
      17'b00010000000000000: n7297 = n7192;
      17'b00001000000000000: n7297 = n7179;
      17'b00000100000000000: n7297 = n7152;
      17'b00000010000000000: n7297 = n7114;
      17'b00000001000000000: n7297 = 5'b00110;
      17'b00000000100000000: n7297 = n7007;
      17'b00000000010000000: n7297 = 5'b00101;
      17'b00000000001000000: n7297 = n6954;
      17'b00000000000100000: n7297 = n6924;
      17'b00000000000010000: n7297 = 5'b00101;
      17'b00000000000001000: n7297 = n6864;
      17'b00000000000000100: n7297 = 5'b00011;
      17'b00000000000000010: n7297 = 5'b00010;
      17'b00000000000000001: n7297 = n6690;
      default: n7297 = 5'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7299 = world_h_mid;
      17'b01000000000000000: n7299 = world_h_mid;
      17'b00100000000000000: n7299 = world_h_mid;
      17'b00010000000000000: n7299 = world_h_mid;
      17'b00001000000000000: n7299 = world_h_mid;
      17'b00000100000000000: n7299 = world_h_mid;
      17'b00000010000000000: n7299 = world_h_mid;
      17'b00000001000000000: n7299 = world_h_mid;
      17'b00000000100000000: n7299 = world_h_mid;
      17'b00000000010000000: n7299 = world_h_mid;
      17'b00000000001000000: n7299 = world_h_mid;
      17'b00000000000100000: n7299 = world_h_mid;
      17'b00000000000010000: n7299 = world_h_mid;
      17'b00000000000001000: n7299 = world_h_mid;
      17'b00000000000000100: n7299 = world_h_mid;
      17'b00000000000000010: n7299 = n6698;
      17'b00000000000000001: n7299 = world_h_mid;
      default: n7299 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7301 = world_v_mid;
      17'b01000000000000000: n7301 = world_v_mid;
      17'b00100000000000000: n7301 = world_v_mid;
      17'b00010000000000000: n7301 = world_v_mid;
      17'b00001000000000000: n7301 = world_v_mid;
      17'b00000100000000000: n7301 = world_v_mid;
      17'b00000010000000000: n7301 = world_v_mid;
      17'b00000001000000000: n7301 = world_v_mid;
      17'b00000000100000000: n7301 = world_v_mid;
      17'b00000000010000000: n7301 = world_v_mid;
      17'b00000000001000000: n7301 = world_v_mid;
      17'b00000000000100000: n7301 = world_v_mid;
      17'b00000000000010000: n7301 = world_v_mid;
      17'b00000000000001000: n7301 = world_v_mid;
      17'b00000000000000100: n7301 = world_v_mid;
      17'b00000000000000010: n7301 = n6702;
      17'b00000000000000001: n7301 = world_v_mid;
      default: n7301 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7304 = quadrantloop;
      17'b01000000000000000: n7304 = quadrantloop;
      17'b00100000000000000: n7304 = quadrantloop;
      17'b00010000000000000: n7304 = quadrantloop;
      17'b00001000000000000: n7304 = n7180;
      17'b00000100000000000: n7304 = quadrantloop;
      17'b00000010000000000: n7304 = quadrantloop;
      17'b00000001000000000: n7304 = quadrantloop;
      17'b00000000100000000: n7304 = quadrantloop;
      17'b00000000010000000: n7304 = quadrantloop;
      17'b00000000001000000: n7304 = quadrantloop;
      17'b00000000000100000: n7304 = n6920;
      17'b00000000000010000: n7304 = quadrantloop;
      17'b00000000000001000: n7304 = quadrantloop;
      17'b00000000000000100: n7304 = quadrantloop;
      17'b00000000000000010: n7304 = 3'b000;
      17'b00000000000000001: n7304 = quadrantloop;
      default: n7304 = 3'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7306 = quadrant;
      17'b01000000000000000: n7306 = quadrant;
      17'b00100000000000000: n7306 = quadrant;
      17'b00010000000000000: n7306 = quadrant;
      17'b00001000000000000: n7306 = n7181;
      17'b00000100000000000: n7306 = quadrant;
      17'b00000010000000000: n7306 = quadrant;
      17'b00000001000000000: n7306 = quadrant;
      17'b00000000100000000: n7306 = quadrant;
      17'b00000000010000000: n7306 = quadrant;
      17'b00000000001000000: n7306 = quadrant;
      17'b00000000000100000: n7306 = quadrant;
      17'b00000000000010000: n7306 = quadrant;
      17'b00000000000001000: n7306 = quadrant;
      17'b00000000000000100: n7306 = quadrant;
      17'b00000000000000010: n7306 = n6709;
      17'b00000000000000001: n7306 = quadrant;
      default: n7306 = 2'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7308 = superclip;
      17'b01000000000000000: n7308 = superclip;
      17'b00100000000000000: n7308 = superclip;
      17'b00010000000000000: n7308 = superclip;
      17'b00001000000000000: n7308 = superclip;
      17'b00000100000000000: n7308 = superclip;
      17'b00000010000000000: n7308 = superclip;
      17'b00000001000000000: n7308 = superclip;
      17'b00000000100000000: n7308 = superclip;
      17'b00000000010000000: n7308 = superclip;
      17'b00000000001000000: n7308 = superclip;
      17'b00000000000100000: n7308 = superclip;
      17'b00000000000010000: n7308 = superclip;
      17'b00000000000001000: n7308 = superclip;
      17'b00000000000000100: n7308 = superclip;
      17'b00000000000000010: n7308 = n6719;
      17'b00000000000000001: n7308 = superclip;
      default: n7308 = 1'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7310 = rendernext;
      17'b01000000000000000: n7310 = rendernext;
      17'b00100000000000000: n7310 = rendernext;
      17'b00010000000000000: n7310 = rendernext;
      17'b00001000000000000: n7310 = rendernext;
      17'b00000100000000000: n7310 = rendernext;
      17'b00000010000000000: n7310 = rendernext;
      17'b00000001000000000: n7310 = rendernext;
      17'b00000000100000000: n7310 = rendernext;
      17'b00000000010000000: n7310 = rendernext;
      17'b00000000001000000: n7310 = rendernext;
      17'b00000000000100000: n7310 = rendernext;
      17'b00000000000010000: n7310 = rendernext;
      17'b00000000000001000: n7310 = rendernext;
      17'b00000000000000100: n7310 = n6839;
      17'b00000000000000010: n7310 = rendernext;
      17'b00000000000000001: n7310 = rendernext;
      default: n7310 = 1'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7312 = onscreen;
      17'b01000000000000000: n7312 = onscreen;
      17'b00100000000000000: n7312 = onscreen;
      17'b00010000000000000: n7312 = onscreen;
      17'b00001000000000000: n7312 = onscreen;
      17'b00000100000000000: n7312 = n7141;
      17'b00000010000000000: n7312 = onscreen;
      17'b00000001000000000: n7312 = onscreen;
      17'b00000000100000000: n7312 = n7009;
      17'b00000000010000000: n7312 = onscreen;
      17'b00000000001000000: n7312 = onscreen;
      17'b00000000000100000: n7312 = onscreen;
      17'b00000000000010000: n7312 = onscreen;
      17'b00000000000001000: n7312 = onscreen;
      17'b00000000000000100: n7312 = onscreen;
      17'b00000000000000010: n7312 = onscreen;
      17'b00000000000000001: n7312 = onscreen;
      default: n7312 = 1'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7314 = hsign;
      17'b01000000000000000: n7314 = hsign;
      17'b00100000000000000: n7314 = hsign;
      17'b00010000000000000: n7314 = hsign;
      17'b00001000000000000: n7314 = hsign;
      17'b00000100000000000: n7314 = hsign;
      17'b00000010000000000: n7314 = hsign;
      17'b00000001000000000: n7314 = hsign;
      17'b00000000100000000: n7314 = hsign;
      17'b00000000010000000: n7314 = hsign;
      17'b00000000001000000: n7314 = hsign;
      17'b00000000000100000: n7314 = hsign;
      17'b00000000000010000: n7314 = hsign;
      17'b00000000000001000: n7314 = hsign;
      17'b00000000000000100: n7314 = n6738;
      17'b00000000000000010: n7314 = hsign;
      17'b00000000000000001: n7314 = hsign;
      default: n7314 = 2'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7316 = vsign;
      17'b01000000000000000: n7316 = vsign;
      17'b00100000000000000: n7316 = vsign;
      17'b00010000000000000: n7316 = vsign;
      17'b00001000000000000: n7316 = vsign;
      17'b00000100000000000: n7316 = vsign;
      17'b00000010000000000: n7316 = vsign;
      17'b00000001000000000: n7316 = vsign;
      17'b00000000100000000: n7316 = vsign;
      17'b00000000010000000: n7316 = vsign;
      17'b00000000001000000: n7316 = vsign;
      17'b00000000000100000: n7316 = vsign;
      17'b00000000000010000: n7316 = vsign;
      17'b00000000000001000: n7316 = vsign;
      17'b00000000000000100: n7316 = n6754;
      17'b00000000000000010: n7316 = vsign;
      17'b00000000000000001: n7316 = vsign;
      default: n7316 = 2'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7318 = vquadoff;
      17'b01000000000000000: n7318 = vquadoff;
      17'b00100000000000000: n7318 = vquadoff;
      17'b00010000000000000: n7318 = vquadoff;
      17'b00001000000000000: n7318 = vquadoff;
      17'b00000100000000000: n7318 = vquadoff;
      17'b00000010000000000: n7318 = vquadoff;
      17'b00000001000000000: n7318 = vquadoff;
      17'b00000000100000000: n7318 = vquadoff;
      17'b00000000010000000: n7318 = vquadoff;
      17'b00000000001000000: n7318 = vquadoff;
      17'b00000000000100000: n7318 = vquadoff;
      17'b00000000000010000: n7318 = n6887;
      17'b00000000000001000: n7318 = vquadoff;
      17'b00000000000000100: n7318 = vquadoff;
      17'b00000000000000010: n7318 = vquadoff;
      17'b00000000000000001: n7318 = vquadoff;
      default: n7318 = 2'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7320 = hquadoff;
      17'b01000000000000000: n7320 = hquadoff;
      17'b00100000000000000: n7320 = hquadoff;
      17'b00010000000000000: n7320 = hquadoff;
      17'b00001000000000000: n7320 = hquadoff;
      17'b00000100000000000: n7320 = hquadoff;
      17'b00000010000000000: n7320 = hquadoff;
      17'b00000001000000000: n7320 = hquadoff;
      17'b00000000100000000: n7320 = n7001;
      17'b00000000010000000: n7320 = hquadoff;
      17'b00000000001000000: n7320 = hquadoff;
      17'b00000000000100000: n7320 = hquadoff;
      17'b00000000000010000: n7320 = hquadoff;
      17'b00000000000001000: n7320 = hquadoff;
      17'b00000000000000100: n7320 = hquadoff;
      17'b00000000000000010: n7320 = hquadoff;
      17'b00000000000000001: n7320 = hquadoff;
      default: n7320 = 2'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7322 = voff_work;
      17'b01000000000000000: n7322 = voff_work;
      17'b00100000000000000: n7322 = voff_work;
      17'b00010000000000000: n7322 = voff_work;
      17'b00001000000000000: n7322 = voff_work;
      17'b00000100000000000: n7322 = voff_work;
      17'b00000010000000000: n7322 = voff_work;
      17'b00000001000000000: n7322 = n7021;
      17'b00000000100000000: n7322 = voff_work;
      17'b00000000010000000: n7322 = voff_work;
      17'b00000000001000000: n7322 = voff_work;
      17'b00000000000100000: n7322 = voff_work;
      17'b00000000000010000: n7322 = n6888;
      17'b00000000000001000: n7322 = voff_work;
      17'b00000000000000100: n7322 = voff_work;
      17'b00000000000000010: n7322 = voff_work;
      17'b00000000000000001: n7322 = voff_work;
      default: n7322 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7324 = hoff_work;
      17'b01000000000000000: n7324 = hoff_work;
      17'b00100000000000000: n7324 = hoff_work;
      17'b00010000000000000: n7324 = hoff_work;
      17'b00001000000000000: n7324 = hoff_work;
      17'b00000100000000000: n7324 = n7154;
      17'b00000010000000000: n7324 = hoff_work;
      17'b00000001000000000: n7324 = hoff_work;
      17'b00000000100000000: n7324 = n7011;
      17'b00000000010000000: n7324 = hoff_work;
      17'b00000000001000000: n7324 = hoff_work;
      17'b00000000000100000: n7324 = hoff_work;
      17'b00000000000010000: n7324 = hoff_work;
      17'b00000000000001000: n7324 = hoff_work;
      17'b00000000000000100: n7324 = hoff_work;
      17'b00000000000000010: n7324 = hoff_work;
      17'b00000000000000001: n7324 = hoff_work;
      default: n7324 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7326 = hoff_write;
      17'b01000000000000000: n7326 = hoff_write;
      17'b00100000000000000: n7326 = hoff_write;
      17'b00010000000000000: n7326 = hoff_write;
      17'b00001000000000000: n7326 = hoff_write;
      17'b00000100000000000: n7326 = n7142;
      17'b00000010000000000: n7326 = hoff_write;
      17'b00000001000000000: n7326 = hoff_write;
      17'b00000000100000000: n7326 = hoff_write;
      17'b00000000010000000: n7326 = hoff_write;
      17'b00000000001000000: n7326 = hoff_write;
      17'b00000000000100000: n7326 = hoff_write;
      17'b00000000000010000: n7326 = hoff_write;
      17'b00000000000001000: n7326 = hoff_write;
      17'b00000000000000100: n7326 = hoff_write;
      17'b00000000000000010: n7326 = hoff_write;
      17'b00000000000000001: n7326 = hoff_write;
      default: n7326 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7328 = vloop;
      17'b01000000000000000: n7328 = vloop;
      17'b00100000000000000: n7328 = vloop;
      17'b00010000000000000: n7328 = vloop;
      17'b00001000000000000: n7328 = vloop;
      17'b00000100000000000: n7328 = vloop;
      17'b00000010000000000: n7328 = vloop;
      17'b00000001000000000: n7328 = n7028;
      17'b00000000100000000: n7328 = vloop;
      17'b00000000010000000: n7328 = vloop;
      17'b00000000001000000: n7328 = vloop;
      17'b00000000000100000: n7328 = n6927;
      17'b00000000000010000: n7328 = vloop;
      17'b00000000000001000: n7328 = vloop;
      17'b00000000000000100: n7328 = vloop;
      17'b00000000000000010: n7328 = vloop;
      17'b00000000000000001: n7328 = vloop;
      default: n7328 = 8'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7330 = hloop;
      17'b01000000000000000: n7330 = hloop;
      17'b00100000000000000: n7330 = hloop;
      17'b00010000000000000: n7330 = hloop;
      17'b00001000000000000: n7330 = hloop;
      17'b00000100000000000: n7330 = n7156;
      17'b00000010000000000: n7330 = n7115;
      17'b00000001000000000: n7330 = hloop;
      17'b00000000100000000: n7330 = hloop;
      17'b00000000010000000: n7330 = hloop;
      17'b00000000001000000: n7330 = hloop;
      17'b00000000000100000: n7330 = hloop;
      17'b00000000000010000: n7330 = hloop;
      17'b00000000000001000: n7330 = hloop;
      17'b00000000000000100: n7330 = hloop;
      17'b00000000000000010: n7330 = hloop;
      17'b00000000000000001: n7330 = hloop;
      default: n7330 = 8'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7332 = hsizacum;
      17'b01000000000000000: n7332 = hsizacum;
      17'b00100000000000000: n7332 = hsizacum;
      17'b00010000000000000: n7332 = hsizacum;
      17'b00001000000000000: n7332 = hsizacum;
      17'b00000100000000000: n7332 = hsizacum;
      17'b00000010000000000: n7332 = n7116;
      17'b00000001000000000: n7332 = hsizacum;
      17'b00000000100000000: n7332 = n7012;
      17'b00000000010000000: n7332 = hsizacum;
      17'b00000000001000000: n7332 = hsizacum;
      17'b00000000000100000: n7332 = hsizacum;
      17'b00000000000010000: n7332 = hsizacum;
      17'b00000000000001000: n7332 = hsizacum;
      17'b00000000000000100: n7332 = hsizacum;
      17'b00000000000000010: n7332 = hsizacum;
      17'b00000000000000001: n7332 = hsizacum;
      default: n7332 = 16'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7334 = pixel_height;
      17'b01000000000000000: n7334 = pixel_height;
      17'b00100000000000000: n7334 = pixel_height;
      17'b00010000000000000: n7334 = pixel_height;
      17'b00001000000000000: n7334 = pixel_height;
      17'b00000100000000000: n7334 = pixel_height;
      17'b00000010000000000: n7334 = pixel_height;
      17'b00000001000000000: n7334 = pixel_height;
      17'b00000000100000000: n7334 = pixel_height;
      17'b00000000010000000: n7334 = pixel_height;
      17'b00000000001000000: n7334 = pixel_height;
      17'b00000000000100000: n7334 = n6928;
      17'b00000000000010000: n7334 = pixel_height;
      17'b00000000000001000: n7334 = pixel_height;
      17'b00000000000000100: n7334 = pixel_height;
      17'b00000000000000010: n7334 = pixel_height;
      17'b00000000000000001: n7334 = pixel_height;
      default: n7334 = 8'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7336 = pixel_width;
      17'b01000000000000000: n7336 = pixel_width;
      17'b00100000000000000: n7336 = pixel_width;
      17'b00010000000000000: n7336 = pixel_width;
      17'b00001000000000000: n7336 = pixel_width;
      17'b00000100000000000: n7336 = pixel_width;
      17'b00000010000000000: n7336 = n7117;
      17'b00000001000000000: n7336 = pixel_width;
      17'b00000000100000000: n7336 = pixel_width;
      17'b00000000010000000: n7336 = pixel_width;
      17'b00000000001000000: n7336 = pixel_width;
      17'b00000000000100000: n7336 = pixel_width;
      17'b00000000000010000: n7336 = pixel_width;
      17'b00000000000001000: n7336 = pixel_width;
      17'b00000000000000100: n7336 = pixel_width;
      17'b00000000000000010: n7336 = pixel_width;
      17'b00000000000000001: n7336 = pixel_width;
      default: n7336 = 8'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7341 = 1'b0;
      17'b01000000000000000: n7341 = 1'b0;
      17'b00100000000000000: n7341 = 1'b0;
      17'b00010000000000000: n7341 = 1'b0;
      17'b00001000000000000: n7341 = 1'b0;
      17'b00000100000000000: n7341 = 1'b0;
      17'b00000010000000000: n7341 = 1'b0;
      17'b00000001000000000: n7341 = 1'b0;
      17'b00000000100000000: n7341 = n7015;
      17'b00000000010000000: n7341 = 1'b1;
      17'b00000000001000000: n7341 = 1'b0;
      17'b00000000000100000: n7341 = n6930;
      17'b00000000000010000: n7341 = 1'b0;
      17'b00000000000001000: n7341 = n6866;
      17'b00000000000000100: n7341 = 1'b0;
      17'b00000000000000010: n7341 = 1'b1;
      17'b00000000000000001: n7341 = 1'b0;
      default: n7341 = 1'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7345 = linerequest;
      17'b01000000000000000: n7345 = linerequest;
      17'b00100000000000000: n7345 = linerequest;
      17'b00010000000000000: n7345 = n7194;
      17'b00001000000000000: n7345 = linerequest;
      17'b00000100000000000: n7345 = linerequest;
      17'b00000010000000000: n7345 = linerequest;
      17'b00000001000000000: n7345 = linerequest;
      17'b00000000100000000: n7345 = linerequest;
      17'b00000000010000000: n7345 = linerequest;
      17'b00000000001000000: n7345 = linerequest;
      17'b00000000000100000: n7345 = linerequest;
      17'b00000000000010000: n7345 = linerequest;
      17'b00000000000001000: n7345 = linerequest;
      17'b00000000000000100: n7345 = linerequest;
      17'b00000000000000010: n7345 = 1'b1;
      17'b00000000000000001: n7345 = linerequest;
      default: n7345 = 1'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7348 = 1'b0;
      17'b01000000000000000: n7348 = 1'b0;
      17'b00100000000000000: n7348 = 1'b0;
      17'b00010000000000000: n7348 = 1'b0;
      17'b00001000000000000: n7348 = 1'b0;
      17'b00000100000000000: n7348 = 1'b0;
      17'b00000010000000000: n7348 = n7120;
      17'b00000001000000000: n7348 = 1'b0;
      17'b00000000100000000: n7348 = 1'b0;
      17'b00000000010000000: n7348 = 1'b0;
      17'b00000000001000000: n7348 = 1'b0;
      17'b00000000000100000: n7348 = 1'b0;
      17'b00000000000010000: n7348 = 1'b0;
      17'b00000000000001000: n7348 = 1'b0;
      17'b00000000000000100: n7348 = 1'b0;
      17'b00000000000000010: n7348 = 1'b0;
      17'b00000000000000001: n7348 = 1'b0;
      default: n7348 = 1'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7352 = 1'b0;
      17'b01000000000000000: n7352 = 1'b0;
      17'b00100000000000000: n7352 = 1'b0;
      17'b00010000000000000: n7352 = 1'b0;
      17'b00001000000000000: n7352 = 1'b0;
      17'b00000100000000000: n7352 = n7158;
      17'b00000010000000000: n7352 = 1'b0;
      17'b00000001000000000: n7352 = 1'b0;
      17'b00000000100000000: n7352 = 1'b0;
      17'b00000000010000000: n7352 = 1'b0;
      17'b00000000001000000: n7352 = 1'b0;
      17'b00000000000100000: n7352 = 1'b0;
      17'b00000000000010000: n7352 = 1'b0;
      17'b00000000000001000: n7352 = 1'b0;
      17'b00000000000000100: n7352 = 1'b0;
      17'b00000000000000010: n7352 = 1'b0;
      17'b00000000000000001: n7352 = 1'b0;
      default: n7352 = 1'bX;
    endcase
  // gpu:832
  always @*
    case (n7262)
      17'b10000000000000000: n7357 = 1'b0;
      17'b01000000000000000: n7357 = 1'b0;
      17'b00100000000000000: n7357 = 1'b0;
      17'b00010000000000000: n7357 = 1'b0;
      17'b00001000000000000: n7357 = 1'b0;
      17'b00000100000000000: n7357 = 1'b0;
      17'b00000010000000000: n7357 = 1'b0;
      17'b00000001000000000: n7357 = 1'b1;
      17'b00000000100000000: n7357 = 1'b0;
      17'b00000000010000000: n7357 = 1'b0;
      17'b00000000001000000: n7357 = 1'b0;
      17'b00000000000100000: n7357 = 1'b0;
      17'b00000000000010000: n7357 = 1'b0;
      17'b00000000000001000: n7357 = 1'b0;
      17'b00000000000000100: n7357 = 1'b0;
      17'b00000000000000010: n7357 = 1'b0;
      17'b00000000000000001: n7357 = 1'b0;
      default: n7357 = 1'bX;
    endcase
  // gpu:1120
  assign n7366 = linestate == 3'b000;
  // gpu:1124
  assign n7367 = ~readfifo_empty;
  // gpu:1126
  assign n7369 = {8'b00000000, readfifo_dout};
  // gpu:1127
  assign n7371 = readfifo_dout != 8'b00000000;
  // gpu:1128
  assign n7372 = {23'b0, readfifo_dout};  // uext
  // gpu:1128
  assign n7373 = {1'b0, n7372};  // uext
  // gpu:1128
  assign n7375 = n7373 - 32'b00000000000000000000000000000001;
  // gpu:1128
  assign n7377 = $signed(n7375) * $signed(32'b00000000000000000000000000001000); // smul
  // gpu:1128
  assign n7378 = n7377[10:0];  // trunc
  // gpu:1124
  assign n7379 = n7397 ? n7378 : linepacketbitsleft;
  // gpu:1133
  assign n7381 = readfifo_dout != 8'b00000000;
  // gpu:1134
  assign n7382 = {23'b0, readfifo_dout};  // uext
  // gpu:1134
  assign n7383 = {1'b0, n7382};  // uext
  // gpu:1134
  assign n7385 = n7383 - 32'b00000000000000000000000000000001;
  // gpu:1134
  assign n7387 = $signed(n7385) * $signed(32'b00000000000000000000000000001000); // smul
  // gpu:1134
  assign n7388 = n7387[10:0];  // trunc
  // gpu:1124
  assign n7389 = n7395 ? n7388 : linerepeatcount;
  // gpu:1131
  assign n7390 = n7381 & sprctl1_literal;
  // gpu:1124
  assign n7392 = n7396 ? 2'b01 : linetype;
  // gpu:132
  assign n7393 = {n6286, n6287};
  // gpu:1124
  assign n7394 = n7367 ? n7369 : n7393;
  // gpu:1124
  assign n7395 = n7390 & n7367;
  // gpu:1124
  assign n7396 = sprctl1_literal & n7367;
  // gpu:1124
  assign n7397 = n7371 & n7367;
  // gpu:1124
  assign n7399 = n7367 ? 1'b1 : lineinitdone;
  // gpu:1124
  assign n7401 = n7367 ? 3'b010 : linestate;
  // gpu:1123
  assign n7403 = linestate == 3'b001;
  // gpu:1140
  assign n7404 = ~readfifo_empty;
  // gpu:1142
  assign n7406 = {readfifo_dout, 4'b0000};
  // gpu:1142
  assign n7408 = lineshiftregcount == 4'b0000;
  // gpu:1143
  assign n7409 = lineshiftreg[11];
  // gpu:1143
  assign n7410 = {n7409, readfifo_dout};
  // gpu:1143
  assign n7412 = {n7410, 3'b000};
  // gpu:1143
  assign n7414 = lineshiftregcount == 4'b0001;
  // gpu:1144
  assign n7415 = lineshiftreg[11:10];
  // gpu:1144
  assign n7416 = {n7415, readfifo_dout};
  // gpu:1144
  assign n7418 = {n7416, 2'b00};
  // gpu:1144
  assign n7420 = lineshiftregcount == 4'b0010;
  // gpu:1145
  assign n7421 = lineshiftreg[11:9];
  // gpu:1145
  assign n7422 = {n7421, readfifo_dout};
  // gpu:1145
  assign n7424 = {n7422, 1'b0};
  // gpu:1145
  assign n7426 = lineshiftregcount == 4'b0011;
  // gpu:1146
  assign n7427 = lineshiftreg[11:8];
  // gpu:1146
  assign n7428 = {n7427, readfifo_dout};
  // gpu:1146
  assign n7430 = lineshiftregcount == 4'b0100;
  // gpu:1141
  assign n7431 = {n7430, n7426, n7420, n7414, n7408};
  // gpu:1141
  always @*
    case (n7431)
      5'b10000: n7432 = n7428;
      5'b01000: n7432 = n7424;
      5'b00100: n7432 = n7418;
      5'b00010: n7432 = n7412;
      5'b00001: n7432 = n7406;
      default: n7432 = lineshiftreg;
    endcase
  // gpu:1149
  assign n7433 = {28'b0, lineshiftregcount};  // uext
  // gpu:1149
  assign n7435 = n7433 + 32'b00000000000000000000000000001000;
  // gpu:1149
  assign n7436 = n7435[3:0];  // trunc
  // gpu:1150
  assign n7437 = {21'b0, linerepeatcount};  // uext
  // gpu:1150
  assign n7439 = n7437 == 32'b00000000000000000000000000000000;
  // gpu:1150
  assign n7442 = n7439 ? 3'b011 : 3'b100;
  // gpu:1140
  assign n7443 = n7404 ? n7432 : lineshiftreg;
  // gpu:1140
  assign n7444 = n7404 ? n7436 : lineshiftregcount;
  // gpu:1140
  assign n7445 = n7404 ? n7442 : linestate;
  // gpu:1139
  assign n7447 = linestate == 3'b010;
  // gpu:1158
  assign n7448 = {21'b0, linerepeatcount};  // uext
  // gpu:1158
  assign n7450 = n7448 == 32'b00000000000000000000000000000000;
  // gpu:1162
  assign n7451 = {30'b0, linetype};  // uext
  // gpu:1162
  assign n7453 = n7451 != 32'b00000000000000000000000000000001;
  // gpu:1163
  assign n7454 = lineshiftreg[11];
  // gpu:1163
  assign n7455 = {21'b0, linepacketbitsleft};  // uext
  // gpu:1163
  assign n7457 = $signed(n7455) > $signed(32'b00000000000000000000000000000000);
  // gpu:1163
  assign n7458 = n7457 & n7454;
  // gpu:1163
  assign n7461 = n7458 ? 2'b10 : 2'b11;
  // gpu:1162
  assign n7462 = n7453 ? n7461 : linetype;
  // gpu:1174
  assign n7463 = {30'b0, n7462};  // uext
  // gpu:1174
  assign n7465 = n7463 == 32'b00000000000000000000000000000010;
  // gpu:1174
  assign n7466 = {30'b0, n7462};  // uext
  // gpu:1174
  assign n7468 = n7466 == 32'b00000000000000000000000000000011;
  // gpu:1174
  assign n7469 = n7465 | n7468;
  // gpu:1175
  assign n7470 = {21'b0, linepacketbitsleft};  // uext
  // gpu:1175
  assign n7472 = $signed(n7470) > $signed(32'b00000000000000000000000000000100);
  // gpu:1176
  assign n7473 = lineshiftreg[10:7];
  // gpu:1176
  assign n7474 = {27'b0, n7473};  // uext
  // gpu:1176
  assign n7475 = {1'b0, n7474};  // uext
  // gpu:1176
  assign n7477 = n7475 + 32'b00000000000000000000000000000001;
  // gpu:1176
  assign n7478 = {29'b0, sprctl0_pixelbits};  // uext
  // gpu:1176
  assign n7479 = $signed(n7477) * $signed(n7478); // smul
  // gpu:1176
  assign n7480 = n7479[10:0];  // trunc
  // gpu:1177
  assign n7481 = lineshiftreg[6:0];
  // gpu:1177
  assign n7483 = {n7481, 5'b00000};
  // gpu:1178
  assign n7484 = {28'b0, lineshiftregcount};  // uext
  // gpu:1178
  assign n7486 = n7484 - 32'b00000000000000000000000000000101;
  // gpu:1178
  assign n7487 = n7486[3:0];  // trunc
  // gpu:1179
  assign n7488 = {21'b0, linepacketbitsleft};  // uext
  // gpu:1179
  assign n7490 = n7488 - 32'b00000000000000000000000000000101;
  // gpu:1179
  assign n7491 = n7490[10:0];  // trunc
  // gpu:1180
  assign n7492 = {28'b0, lineshiftregcount};  // uext
  // gpu:1180
  assign n7494 = n7492 - 32'b00000000000000000000000000000100;
  // gpu:1180
  assign n7496 = $signed(n7494) < $signed(32'b00000000000000000000000000000101);
  // gpu:1180
  assign n7499 = n7496 ? 3'b010 : 3'b100;
  // gpu:1158
  assign n7500 = n7549 ? n7483 : lineshiftreg;
  // gpu:1158
  assign n7501 = n7550 ? n7487 : lineshiftregcount;
  // gpu:1158
  assign n7502 = n7551 ? n7480 : linerepeatcount;
  // gpu:1158
  assign n7503 = n7554 ? n7491 : linepacketbitsleft;
  // gpu:1175
  assign n7505 = n7472 ? n7499 : 3'b100;
  // gpu:1174
  assign n7506 = n7472 & n7469;
  // gpu:1174
  assign n7507 = n7472 & n7469;
  // gpu:1174
  assign n7508 = n7472 & n7469;
  // gpu:1174
  assign n7509 = n7472 & n7469;
  // gpu:1174
  assign n7511 = n7469 ? n7505 : 3'b100;
  // gpu:1187
  assign n7514 = n7462 == 2'b00;
  // gpu:1190
  assign n7516 = n7462 == 2'b01;
  // gpu:1194
  assign n7518 = n7462 == 2'b10;
  // gpu:1197
  assign n7519 = lineshiftreg[10:7];
  // gpu:1197
  assign n7521 = n7519 == 4'b0000;
  // gpu:1197
  assign n7522 = {21'b0, linepacketbitsleft};  // uext
  // gpu:1197
  assign n7524 = $signed(n7522) < $signed(32'b00000000000000000000000000000100);
  // gpu:1197
  assign n7525 = n7521 | n7524;
  // gpu:1197
  assign n7527 = n7525 ? 1'b1 : line_end;
  // gpu:1197
  assign n7529 = n7525 ? linefetchtype3 : 1'b1;
  // gpu:1196
  assign n7531 = n7462 == 2'b11;
  // gpu:1186
  assign n7532 = {n7531, n7518, n7516, n7514};
  // gpu:1186
  always @*
    case (n7532)
      4'b1000: n7535 = n7527;
      4'b0100: n7535 = line_end;
      4'b0010: n7535 = 1'b1;
      4'b0001: n7535 = line_end;
      default: n7535 = 1'bX;
    endcase
  // gpu:1186
  always @*
    case (n7532)
      4'b1000: n7539 = linepixel;
      4'b0100: n7539 = linepixel;
      4'b0010: n7539 = 4'b0000;
      4'b0001: n7539 = 4'b0000;
      default: n7539 = 4'bX;
    endcase
  // gpu:1186
  always @*
    case (n7532)
      4'b1000: n7541 = n7529;
      4'b0100: n7541 = linefetchtype3;
      4'b0010: n7541 = linefetchtype3;
      4'b0001: n7541 = linefetchtype3;
      default: n7541 = 1'bX;
    endcase
  // gpu:1205
  assign n7542 = {28'b0, lineshiftregcount};  // uext
  // gpu:1205
  assign n7544 = $signed(n7542) < $signed(32'b00000000000000000000000000000101);
  // gpu:1205
  assign n7547 = n7544 ? 3'b010 : 3'b100;
  // gpu:1158
  assign n7548 = n7450 ? n7535 : line_end;
  // gpu:1158
  assign n7549 = n7506 & n7450;
  // gpu:1158
  assign n7550 = n7507 & n7450;
  // gpu:1158
  assign n7551 = n7508 & n7450;
  // gpu:1158
  assign n7552 = n7450 ? n7539 : linepixel;
  // gpu:1158
  assign n7553 = n7450 ? n7462 : linetype;
  // gpu:1158
  assign n7554 = n7509 & n7450;
  // gpu:1158
  assign n7555 = n7450 ? n7541 : linefetchtype3;
  // gpu:1158
  assign n7556 = n7450 ? n7511 : n7547;
  // gpu:1157
  assign n7559 = linestate == 3'b011;
  // gpu:1218
  assign n7560 = ~line_end;
  // gpu:1219
  assign n7561 = {21'b0, linerepeatcount};  // uext
  // gpu:1219
  assign n7562 = {29'b0, sprctl0_pixelbits};  // uext
  // gpu:1219
  assign n7563 = $signed(n7561) > $signed(n7562);
  // gpu:1220
  assign n7564 = {21'b0, linerepeatcount};  // uext
  // gpu:1220
  assign n7565 = {29'b0, sprctl0_pixelbits};  // uext
  // gpu:1220
  assign n7566 = n7564 - n7565;
  // gpu:1220
  assign n7567 = n7566[10:0];  // trunc
  // gpu:1219
  assign n7569 = n7563 ? n7567 : 11'b00000000000;
  // gpu:1219
  assign n7571 = n7563 ? linestate : 3'b011;
  // gpu:1226
  assign n7572 = {30'b0, linetype};  // uext
  // gpu:1226
  assign n7574 = n7572 == 32'b00000000000000000000000000000001;
  // gpu:1226
  assign n7575 = {30'b0, linetype};  // uext
  // gpu:1226
  assign n7577 = n7575 == 32'b00000000000000000000000000000010;
  // gpu:1226
  assign n7578 = n7574 | n7577;
  // gpu:1226
  assign n7579 = n7578 | linefetchtype3;
  // gpu:1228
  assign n7580 = lineshiftreg[10:0];
  // gpu:1228
  assign n7582 = {n7580, 1'b0};
  // gpu:1228
  assign n7584 = sprctl0_pixelbits == 3'b001;
  // gpu:1229
  assign n7585 = lineshiftreg[9:0];
  // gpu:1229
  assign n7587 = {n7585, 2'b00};
  // gpu:1229
  assign n7589 = sprctl0_pixelbits == 3'b010;
  // gpu:1230
  assign n7590 = lineshiftreg[8:0];
  // gpu:1230
  assign n7592 = {n7590, 3'b000};
  // gpu:1230
  assign n7594 = sprctl0_pixelbits == 3'b011;
  // gpu:1231
  assign n7595 = lineshiftreg[7:0];
  // gpu:1231
  assign n7597 = {n7595, 4'b0000};
  // gpu:1231
  assign n7599 = sprctl0_pixelbits == 3'b100;
  // gpu:1227
  assign n7600 = {n7599, n7594, n7589, n7584};
  // gpu:1227
  always @*
    case (n7600)
      4'b1000: n7602 = n7597;
      4'b0100: n7602 = n7592;
      4'b0010: n7602 = n7587;
      4'b0001: n7602 = n7582;
      default: n7602 = 12'bX;
    endcase
  // gpu:1233
  assign n7603 = {28'b0, lineshiftregcount};  // uext
  // gpu:1233
  assign n7604 = {29'b0, sprctl0_pixelbits};  // uext
  // gpu:1233
  assign n7605 = n7603 - n7604;
  // gpu:1233
  assign n7606 = n7605[3:0];  // trunc
  // gpu:1234
  assign n7607 = {21'b0, linepacketbitsleft};  // uext
  // gpu:1234
  assign n7608 = {29'b0, sprctl0_pixelbits};  // uext
  // gpu:1234
  assign n7609 = $signed(n7607) >= $signed(n7608);
  // gpu:1235
  assign n7610 = {21'b0, linepacketbitsleft};  // uext
  // gpu:1235
  assign n7611 = {29'b0, sprctl0_pixelbits};  // uext
  // gpu:1235
  assign n7612 = n7610 - n7611;
  // gpu:1235
  assign n7613 = n7612[10:0];  // trunc
  // gpu:1216
  assign n7614 = n7714 ? n7613 : linepacketbitsleft;
  // gpu:1237
  assign n7615 = {28'b0, lineshiftregcount};  // uext
  // gpu:1237
  assign n7616 = {29'b0, sprctl0_pixelbits};  // uext
  // gpu:1237
  assign n7617 = n7615 - n7616;
  // gpu:1237
  assign n7619 = $signed(n7617) < $signed(32'b00000000000000000000000000000101);
  // gpu:1226
  assign n7621 = n7625 ? 3'b010 : n7571;
  // gpu:1216
  assign n7622 = n7710 ? n7602 : lineshiftreg;
  // gpu:1216
  assign n7623 = n7711 ? n7606 : lineshiftregcount;
  // gpu:1226
  assign n7624 = n7609 & n7579;
  // gpu:1226
  assign n7625 = n7619 & n7579;
  // gpu:1244
  assign n7626 = lineshiftreg[11];
  // gpu:1244
  assign n7628 = sprctl0_pixelbits == 3'b001;
  // gpu:1245
  assign n7629 = lineshiftreg[11:10];
  // gpu:1245
  assign n7631 = sprctl0_pixelbits == 3'b010;
  // gpu:1246
  assign n7632 = lineshiftreg[11:9];
  // gpu:1246
  assign n7634 = sprctl0_pixelbits == 3'b011;
  // gpu:1247
  assign n7635 = lineshiftreg[11:8];
  // gpu:1247
  assign n7637 = sprctl0_pixelbits == 3'b100;
  // gpu:1243
  assign n7638 = {n7637, n7634, n7631, n7628};
  // gpu:1245
  assign n7639 = n7629[0];
  // gpu:1246
  assign n7640 = n7632[0];
  // gpu:1247
  assign n7641 = n7635[0];
  // gpu:1243
  always @*
    case (n7638)
      4'b1000: n7643 = n7641;
      4'b0100: n7643 = n7640;
      4'b0010: n7643 = n7639;
      4'b0001: n7643 = n7626;
      default: n7643 = 1'bX;
    endcase
  // gpu:1245
  assign n7644 = n7629[1];
  // gpu:1246
  assign n7645 = n7632[1];
  // gpu:1247
  assign n7646 = n7635[1];
  // gpu:1243
  always @*
    case (n7638)
      4'b1000: n7649 = n7646;
      4'b0100: n7649 = n7645;
      4'b0010: n7649 = n7644;
      4'b0001: n7649 = 1'b0;
      default: n7649 = 1'bX;
    endcase
  // gpu:1246
  assign n7650 = n7632[2];
  // gpu:1247
  assign n7651 = n7635[2];
  // gpu:1243
  always @*
    case (n7638)
      4'b1000: n7654 = n7651;
      4'b0100: n7654 = n7650;
      4'b0010: n7654 = 1'b0;
      4'b0001: n7654 = 1'b0;
      default: n7654 = 1'bX;
    endcase
  // gpu:1247
  assign n7655 = n7635[3];
  // gpu:1243
  always @*
    case (n7638)
      4'b1000: n7658 = n7655;
      4'b0100: n7658 = 1'b0;
      4'b0010: n7658 = 1'b0;
      4'b0001: n7658 = 1'b0;
      default: n7658 = 1'bX;
    endcase
  // gpu:1250
  assign n7663 = {30'b0, linetype};  // uext
  // gpu:1250
  assign n7665 = n7663 == 32'b00000000000000000000000000000001;
  // gpu:1252
  assign n7667 = {29'b0, sprctl0_pixelbits};  // uext
  // gpu:1252
  assign n7668 = {21'b0, linerepeatcount};  // uext
  // gpu:1252
  assign n7669 = $signed(n7667) >= $signed(n7668);
  // gpu:583
  assign n7671 = {n7658, n7654, n7649, n7643};
  // gpu:1252
  assign n7672 = n7671 == 4'b0000;
  // gpu:1252
  assign n7673 = n7672 & n7669;
  // gpu:583
  assign n7674 = {n7658, n7654, n7649, n7643};
  // gpu:1256
  assign n7677 = 4'b1111 - n7674;
  // gpu:1216
  assign n7681 = n7709 ? 1'b1 : line_end;
  // gpu:1252
  assign n7683 = n7673 ? 4'b0000 : n9058;
  // gpu:1258
  assign n7684 = {30'b0, linetype};  // uext
  // gpu:1258
  assign n7686 = n7684 == 32'b00000000000000000000000000000010;
  // gpu:1258
  assign n7687 = n7686 | linefetchtype3;
  // gpu:583
  assign n7688 = {n7658, n7654, n7649, n7643};
  // gpu:1259
  assign n7691 = 4'b1111 - n7688;
  // gpu:1258
  assign n7694 = n7687 ? n9059 : linepixel;
  // gpu:1250
  assign n7695 = n7673 & n7665;
  // gpu:1250
  assign n7696 = n7665 ? n7683 : n7694;
  // gpu:1216
  assign n7698 = n7715 ? 1'b0 : linefetchtype3;
  // gpu:1218
  assign n7699 = n7695 & n7560;
  // gpu:1218
  assign n7700 = n7579 & n7560;
  // gpu:1218
  assign n7701 = n7579 & n7560;
  // gpu:1216
  assign n7702 = n7712 ? n7569 : linerepeatcount;
  // gpu:1216
  assign n7703 = n7713 ? n7696 : linepixel;
  // gpu:1218
  assign n7704 = n7624 & n7560;
  // gpu:1218
  assign n7705 = linefetchtype3 & n7560;
  // gpu:1216
  assign n7706 = n7716 ? n7621 : linestate;
  // gpu:1216
  assign n7709 = n7699 & linegetpixel;
  // gpu:1216
  assign n7710 = n7700 & linegetpixel;
  // gpu:1216
  assign n7711 = n7701 & linegetpixel;
  // gpu:1216
  assign n7712 = n7560 & linegetpixel;
  // gpu:1216
  assign n7713 = n7560 & linegetpixel;
  // gpu:1216
  assign n7714 = n7704 & linegetpixel;
  // gpu:1216
  assign n7715 = n7705 & linegetpixel;
  // gpu:1216
  assign n7716 = n7560 & linegetpixel;
  // gpu:1215
  assign n7719 = linestate == 3'b100;
  // gpu:1118
  assign n7720 = {n7719, n7559, n7447, n7403, n7366};
  // gpu:132
  assign n7721 = {n6286, n6287};
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7723 = n7721;
      5'b01000: n7723 = n7721;
      5'b00100: n7723 = n7721;
      5'b00010: n7723 = n7394;
      5'b00001: n7723 = n7721;
      default: n7723 = 16'bX;
    endcase
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7725 = n7681;
      5'b01000: n7725 = n7548;
      5'b00100: n7725 = line_end;
      5'b00010: n7725 = line_end;
      5'b00001: n7725 = line_end;
      default: n7725 = 1'bX;
    endcase
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7727 = n7622;
      5'b01000: n7727 = n7500;
      5'b00100: n7727 = n7443;
      5'b00010: n7727 = lineshiftreg;
      5'b00001: n7727 = lineshiftreg;
      default: n7727 = 12'bX;
    endcase
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7729 = n7623;
      5'b01000: n7729 = n7501;
      5'b00100: n7729 = n7444;
      5'b00010: n7729 = lineshiftregcount;
      5'b00001: n7729 = lineshiftregcount;
      default: n7729 = 4'bX;
    endcase
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7731 = n7702;
      5'b01000: n7731 = n7502;
      5'b00100: n7731 = linerepeatcount;
      5'b00010: n7731 = n7389;
      5'b00001: n7731 = linerepeatcount;
      default: n7731 = 11'bX;
    endcase
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7733 = n7703;
      5'b01000: n7733 = n7552;
      5'b00100: n7733 = linepixel;
      5'b00010: n7733 = linepixel;
      5'b00001: n7733 = linepixel;
      default: n7733 = 4'bX;
    endcase
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7735 = linetype;
      5'b01000: n7735 = n7553;
      5'b00100: n7735 = linetype;
      5'b00010: n7735 = n7392;
      5'b00001: n7735 = linetype;
      default: n7735 = 2'bX;
    endcase
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7737 = n7614;
      5'b01000: n7737 = n7503;
      5'b00100: n7737 = linepacketbitsleft;
      5'b00010: n7737 = n7379;
      5'b00001: n7737 = linepacketbitsleft;
      default: n7737 = 11'bX;
    endcase
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7739 = n7698;
      5'b01000: n7739 = n7555;
      5'b00100: n7739 = linefetchtype3;
      5'b00010: n7739 = linefetchtype3;
      5'b00001: n7739 = linefetchtype3;
      default: n7739 = 1'bX;
    endcase
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7741 = lineinitdone;
      5'b01000: n7741 = lineinitdone;
      5'b00100: n7741 = lineinitdone;
      5'b00010: n7741 = n7399;
      5'b00001: n7741 = lineinitdone;
      default: n7741 = 1'bX;
    endcase
  // gpu:1118
  always @*
    case (n7720)
      5'b10000: n7744 = n7706;
      5'b01000: n7744 = n7556;
      5'b00100: n7744 = n7445;
      5'b00010: n7744 = n7401;
      5'b00001: n7744 = 3'b001;
      default: n7744 = 3'bX;
    endcase
  // gpu:132
  assign n7749 = {n6286, n6287};
  // gpu:1117
  assign n7750 = linerequest ? n7723 : n7749;
  // gpu:1117
  assign n7751 = linerequest ? n7725 : line_end;
  // gpu:1117
  assign n7752 = linerequest ? n7727 : lineshiftreg;
  // gpu:1117
  assign n7753 = linerequest ? n7729 : lineshiftregcount;
  // gpu:1117
  assign n7754 = linerequest ? n7731 : linerepeatcount;
  // gpu:1117
  assign n7755 = linerequest ? n7733 : linepixel;
  // gpu:1117
  assign n7756 = linerequest ? n7735 : linetype;
  // gpu:1117
  assign n7757 = linerequest ? n7737 : linepacketbitsleft;
  // gpu:1117
  assign n7758 = linerequest ? n7739 : linefetchtype3;
  // gpu:1117
  assign n7759 = linerequest ? n7741 : lineinitdone;
  // gpu:1117
  assign n7760 = linerequest ? n7744 : linestate;
  // gpu:132
  assign n7763 = {n6286, n6287};
  // gpu:1109
  assign n7764 = lineinit ? n7763 : n7750;
  // gpu:1109
  assign n7766 = lineinit ? 1'b0 : n7751;
  // gpu:1109
  assign n7767 = lineinit ? lineshiftreg : n7752;
  // gpu:1109
  assign n7769 = lineinit ? 4'b0000 : n7753;
  // gpu:1109
  assign n7771 = lineinit ? 11'b00000000000 : n7754;
  // gpu:1109
  assign n7773 = lineinit ? 4'b0000 : n7755;
  // gpu:1109
  assign n7775 = lineinit ? 2'b00 : n7756;
  // gpu:1109
  assign n7776 = lineinit ? linepacketbitsleft : n7757;
  // gpu:1109
  assign n7777 = lineinit ? linefetchtype3 : n7758;
  // gpu:1109
  assign n7779 = lineinit ? 1'b0 : n7759;
  // gpu:1109
  assign n7781 = lineinit ? 3'b000 : n7760;
  // gpu:1273
  assign n7784 = {15'b0, vidbas};  // uext
  // gpu:1273
  assign n7785 = {1'b0, n7784};  // uext
  // gpu:1273
  assign n7786 = {{16{voff_work[15]}}, voff_work}; // sext
  // gpu:1273
  assign n7788 = $signed(n7786) * $signed(32'b00000000000000000000000001010000); // smul
  // gpu:1273
  assign n7789 = n7785 + n7788;
  // gpu:1273
  assign n7790 = n7789[30:0];  // trunc
  // gpu:1273
  assign n7791 = {1'b0, n7790};  // uext
  // gpu:1273
  assign n7792 = n7791[15:0];
  // gpu:1274
  assign n7793 = {15'b0, collbas};  // uext
  // gpu:1274
  assign n7794 = {1'b0, n7793};  // uext
  // gpu:1274
  assign n7795 = {{16{voff_work[15]}}, voff_work}; // sext
  // gpu:1274
  assign n7797 = $signed(n7795) * $signed(32'b00000000000000000000000001010000); // smul
  // gpu:1274
  assign n7798 = n7794 + n7797;
  // gpu:1274
  assign n7800 = $signed(n7798) >= $signed(32'b00000000000000000000000000000000);
  // gpu:1275
  assign n7801 = {15'b0, collbas};  // uext
  // gpu:1275
  assign n7802 = {1'b0, n7801};  // uext
  // gpu:1275
  assign n7803 = {{16{voff_work[15]}}, voff_work}; // sext
  // gpu:1275
  assign n7805 = $signed(n7803) * $signed(32'b00000000000000000000000001010000); // smul
  // gpu:1275
  assign n7806 = n7802 + n7805;
  // gpu:1275
  assign n7807 = n7806[30:0];  // trunc
  // gpu:1275
  assign n7808 = {1'b0, n7807};  // uext
  // gpu:1275
  assign n7809 = n7808[15:0];
  // gpu:659
  assign n7810 = n8268 ? n7809 : linecollisionaddress;
  // gpu:1280
  assign n7812 = lineinit ? 1'b1 : ignorefirst;
  // gpu:1280
  assign n7814 = lineinit ? 8'b00000000 : pixelbyte;
  // gpu:1280
  assign n7816 = lineinit ? 2'b00 : pixelhlwe;
  // gpu:1280
  assign n7818 = lineinit ? 2'b00 : collihlwe;
  // gpu:1290
  assign n7819 = {15'b0, linebaseaddress};  // uext
  // gpu:1290
  assign n7820 = {1'b0, n7819};  // uext
  // gpu:1290
  assign n7821 = {15'b0, hoff_write};  // uext
  // gpu:1290
  assign n7822 = {1'b0, n7821};  // uext
  // gpu:1290
  assign n7824 = $signed(n7822) / $signed(32'b00000000000000000000000000000010); // sdiv
  // gpu:1290
  assign n7825 = n7820 + n7824;
  // gpu:1290
  assign n7826 = n7825[30:0];  // trunc
  // gpu:1290
  assign n7827 = n7826[15:0];  // trunc
  // gpu:1291
  assign n7828 = {15'b0, linecollisionaddress};  // uext
  // gpu:1291
  assign n7829 = {1'b0, n7828};  // uext
  // gpu:1291
  assign n7830 = {15'b0, hoff_write};  // uext
  // gpu:1291
  assign n7831 = {1'b0, n7830};  // uext
  // gpu:1291
  assign n7833 = $signed(n7831) / $signed(32'b00000000000000000000000000000010); // sdiv
  // gpu:1291
  assign n7834 = n7829 + n7833;
  // gpu:1291
  assign n7835 = n7834[30:0];  // trunc
  // gpu:1291
  assign n7836 = n7835[15:0];  // trunc
  // gpu:1296
  assign n7837 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1296
  assign n7839 = n7837 % 32'b00000000000000000000000000000010; // smod
  // gpu:1296
  assign n7840 = n7839[15:0];  // trunc
  // gpu:1296
  assign n7842 = n7840 == 16'b0000000000000001;
  // gpu:1296
  assign n7844 = n7842 ? linepixel : 4'b0000;
  // gpu:1296
  assign n7846 = n7842 ? 4'b0000 : linepixel;
  // gpu:1304
  assign n7849 = {28'b0, sprctl0_type};  // uext
  // gpu:1306
  assign n7850 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1306
  assign n7852 = n7850 % 32'b00000000000000000000000000000010; // smod
  // gpu:1306
  assign n7853 = n7852[15:0];  // trunc
  // gpu:1306
  assign n7854 = {{16{n7853[15]}}, n7853}; // sext
  // gpu:1306
  assign n7856 = 32'b00000000000000000000000000000001 - n7854;
  // gpu:1306
  assign n7857 = n7856[0];  // trunc
  // gpu:1307
  assign n7862 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1307
  assign n7864 = n7862 % 32'b00000000000000000000000000000010; // smod
  // gpu:1307
  assign n7865 = n7864[15:0];  // trunc
  // gpu:1307
  assign n7866 = {{16{n7865[15]}}, n7865}; // sext
  // gpu:1307
  assign n7868 = 32'b00000000000000000000000000000001 - n7866;
  // gpu:1307
  assign n7869 = n7868[0];  // trunc
  // gpu:1305
  assign n7875 = n7849 == 31'b0000000000000000000000000000000;
  // gpu:1310
  assign n7876 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1310
  assign n7878 = n7876 % 32'b00000000000000000000000000000010; // smod
  // gpu:1310
  assign n7879 = n7878[15:0];  // trunc
  // gpu:1310
  assign n7880 = {{16{n7879[15]}}, n7879}; // sext
  // gpu:1310
  assign n7882 = 32'b00000000000000000000000000000001 - n7880;
  // gpu:1310
  assign n7883 = n7882[0];  // trunc
  // gpu:1309
  assign n7889 = n7849 == 31'b0000000000000000000000000000001;
  // gpu:1313
  assign n7891 = linepixel != 4'b0000;
  // gpu:1313
  assign n7893 = linepixel != 4'b1110;
  // gpu:1313
  assign n7894 = n7893 & n7891;
  // gpu:1313
  assign n7896 = linepixel != 4'b1111;
  // gpu:1313
  assign n7897 = n7896 & n7894;
  // gpu:1314
  assign n7898 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1314
  assign n7900 = n7898 % 32'b00000000000000000000000000000010; // smod
  // gpu:1314
  assign n7901 = n7900[15:0];  // trunc
  // gpu:1314
  assign n7902 = {{16{n7901[15]}}, n7901}; // sext
  // gpu:1314
  assign n7904 = 32'b00000000000000000000000000000001 - n7902;
  // gpu:1314
  assign n7905 = n7904[0];  // trunc
  // gpu:1313
  assign n7911 = n7897 ? n9087 : 2'b00;
  // gpu:1316
  assign n7913 = linepixel != 4'b0000;
  // gpu:1316
  assign n7915 = linepixel != 4'b1110;
  // gpu:1316
  assign n7916 = n7915 & n7913;
  // gpu:1317
  assign n7917 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1317
  assign n7919 = n7917 % 32'b00000000000000000000000000000010; // smod
  // gpu:1317
  assign n7920 = n7919[15:0];  // trunc
  // gpu:1317
  assign n7921 = {{16{n7920[15]}}, n7920}; // sext
  // gpu:1317
  assign n7923 = 32'b00000000000000000000000000000001 - n7921;
  // gpu:1317
  assign n7924 = n7923[0];  // trunc
  // gpu:1316
  assign n7930 = n7916 ? n9094 : 2'b00;
  // gpu:1312
  assign n7932 = n7849 == 31'b0000000000000000000000000000010;
  // gpu:1321
  assign n7934 = linepixel != 4'b0000;
  // gpu:1321
  assign n7936 = linepixel != 4'b1111;
  // gpu:1321
  assign n7937 = n7936 & n7934;
  // gpu:1322
  assign n7938 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1322
  assign n7940 = n7938 % 32'b00000000000000000000000000000010; // smod
  // gpu:1322
  assign n7941 = n7940[15:0];  // trunc
  // gpu:1322
  assign n7942 = {{16{n7941[15]}}, n7941}; // sext
  // gpu:1322
  assign n7944 = 32'b00000000000000000000000000000001 - n7942;
  // gpu:1322
  assign n7945 = n7944[0];  // trunc
  // gpu:1321
  assign n7951 = n7937 ? n9101 : 2'b00;
  // gpu:1324
  assign n7953 = linepixel != 4'b0000;
  // gpu:1325
  assign n7954 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1325
  assign n7956 = n7954 % 32'b00000000000000000000000000000010; // smod
  // gpu:1325
  assign n7957 = n7956[15:0];  // trunc
  // gpu:1325
  assign n7958 = {{16{n7957[15]}}, n7957}; // sext
  // gpu:1325
  assign n7960 = 32'b00000000000000000000000000000001 - n7958;
  // gpu:1325
  assign n7961 = n7960[0];  // trunc
  // gpu:1324
  assign n7967 = n7953 ? n9108 : 2'b00;
  // gpu:1320
  assign n7969 = n7849 == 31'b0000000000000000000000000000011;
  // gpu:1329
  assign n7971 = linepixel != 4'b0000;
  // gpu:1330
  assign n7972 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1330
  assign n7974 = n7972 % 32'b00000000000000000000000000000010; // smod
  // gpu:1330
  assign n7975 = n7974[15:0];  // trunc
  // gpu:1330
  assign n7976 = {{16{n7975[15]}}, n7975}; // sext
  // gpu:1330
  assign n7978 = 32'b00000000000000000000000000000001 - n7976;
  // gpu:1330
  assign n7979 = n7978[0];  // trunc
  // gpu:1329
  assign n7985 = n7971 ? n9115 : 2'b00;
  // gpu:1332
  assign n7987 = linepixel != 4'b0000;
  // gpu:1333
  assign n7988 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1333
  assign n7990 = n7988 % 32'b00000000000000000000000000000010; // smod
  // gpu:1333
  assign n7991 = n7990[15:0];  // trunc
  // gpu:1333
  assign n7992 = {{16{n7991[15]}}, n7991}; // sext
  // gpu:1333
  assign n7994 = 32'b00000000000000000000000000000001 - n7992;
  // gpu:1333
  assign n7995 = n7994[0];  // trunc
  // gpu:1332
  assign n8001 = n7987 ? n9122 : 2'b00;
  // gpu:1328
  assign n8003 = n7849 == 31'b0000000000000000000000000000100;
  // gpu:1337
  assign n8005 = linepixel != 4'b0000;
  // gpu:1338
  assign n8006 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1338
  assign n8008 = n8006 % 32'b00000000000000000000000000000010; // smod
  // gpu:1338
  assign n8009 = n8008[15:0];  // trunc
  // gpu:1338
  assign n8010 = {{16{n8009[15]}}, n8009}; // sext
  // gpu:1338
  assign n8012 = 32'b00000000000000000000000000000001 - n8010;
  // gpu:1338
  assign n8013 = n8012[0];  // trunc
  // gpu:1337
  assign n8019 = n8005 ? n9129 : 2'b00;
  // gpu:1336
  assign n8021 = n7849 == 31'b0000000000000000000000000000101;
  // gpu:1342
  assign n8023 = linepixel != 4'b0000;
  // gpu:1343
  assign n8024 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1343
  assign n8026 = n8024 % 32'b00000000000000000000000000000010; // smod
  // gpu:1343
  assign n8027 = n8026[15:0];  // trunc
  // gpu:1343
  assign n8028 = {{16{n8027[15]}}, n8027}; // sext
  // gpu:1343
  assign n8030 = 32'b00000000000000000000000000000001 - n8028;
  // gpu:1343
  assign n8031 = n8030[0];  // trunc
  // gpu:1342
  assign n8037 = n8023 ? n9136 : 2'b00;
  // gpu:1346
  assign n8039 = linepixel != 4'b0000;
  // gpu:1346
  assign n8041 = linepixel != 4'b1110;
  // gpu:1346
  assign n8042 = n8041 & n8039;
  // gpu:1347
  assign n8043 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1347
  assign n8045 = n8043 % 32'b00000000000000000000000000000010; // smod
  // gpu:1347
  assign n8046 = n8045[15:0];  // trunc
  // gpu:1347
  assign n8047 = {{16{n8046[15]}}, n8046}; // sext
  // gpu:1347
  assign n8049 = 32'b00000000000000000000000000000001 - n8047;
  // gpu:1347
  assign n8050 = n8049[0];  // trunc
  // gpu:1346
  assign n8056 = n8042 ? n9143 : 2'b00;
  // gpu:1341
  assign n8058 = n7849 == 31'b0000000000000000000000000000110;
  // gpu:1351
  assign n8060 = linepixel != 4'b0000;
  // gpu:1352
  assign n8061 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1352
  assign n8063 = n8061 % 32'b00000000000000000000000000000010; // smod
  // gpu:1352
  assign n8064 = n8063[15:0];  // trunc
  // gpu:1352
  assign n8065 = {{16{n8064[15]}}, n8064}; // sext
  // gpu:1352
  assign n8067 = 32'b00000000000000000000000000000001 - n8065;
  // gpu:1352
  assign n8068 = n8067[0];  // trunc
  // gpu:1351
  assign n8074 = n8060 ? n9150 : 2'b00;
  // gpu:1354
  assign n8076 = linepixel != 4'b0000;
  // gpu:1354
  assign n8078 = linepixel != 4'b1110;
  // gpu:1354
  assign n8079 = n8078 & n8076;
  // gpu:1355
  assign n8080 = {{16{hoff_write[15]}}, hoff_write}; // sext
  // gpu:1355
  assign n8082 = n8080 % 32'b00000000000000000000000000000010; // smod
  // gpu:1355
  assign n8083 = n8082[15:0];  // trunc
  // gpu:1355
  assign n8084 = {{16{n8083[15]}}, n8083}; // sext
  // gpu:1355
  assign n8086 = 32'b00000000000000000000000000000001 - n8084;
  // gpu:1355
  assign n8087 = n8086[0];  // trunc
  // gpu:1354
  assign n8093 = n8079 ? n9157 : 2'b00;
  // gpu:1350
  assign n8095 = n7849 == 31'b0000000000000000000000000000111;
  // gpu:1304
  assign n8096 = {n8095, n8058, n8021, n8003, n7969, n7932, n7889, n7875};
  // gpu:1304
  always @*
    case (n8096)
      8'b10000000: n8098 = n8074;
      8'b01000000: n8098 = n8037;
      8'b00100000: n8098 = n8019;
      8'b00010000: n8098 = n7985;
      8'b00001000: n8098 = n7951;
      8'b00000100: n8098 = n7911;
      8'b00000010: n8098 = n9080;
      8'b00000001: n8098 = n9066;
      default: n8098 = 2'b00;
    endcase
  // gpu:1304
  always @*
    case (n8096)
      8'b10000000: n8101 = n8093;
      8'b01000000: n8101 = n8056;
      8'b00100000: n8101 = 2'b00;
      8'b00010000: n8101 = n8001;
      8'b00001000: n8101 = n7967;
      8'b00000100: n8101 = n7930;
      8'b00000010: n8101 = 2'b00;
      8'b00000001: n8101 = n9073;
      default: n8101 = 2'b00;
    endcase
  // gpu:1361
  assign n8103 = sprcoll_collide | sprsys_nocollide;
  // gpu:1361
  assign n8105 = n8103 ? 2'b00 : n8101;
  // gpu:1289
  assign n8106 = {n7846, n7844};
  // gpu:659
  assign n8107 = n8254 ? n8106 : pixelnewdata;
  // gpu:659
  assign n8108 = n8255 ? n7827 : pixelnewaddress;
  // gpu:659
  assign n8109 = n8256 ? pixelnewaddress : pixellastaddress;
  // gpu:659
  assign n8110 = n8257 ? n7836 : collinewaddress;
  // gpu:659
  assign n8111 = n8258 ? collinewaddress : collilastaddress;
  // gpu:659
  assign n8112 = n8259 ? n8098 : pixelnewhlwe;
  // gpu:659
  assign n8113 = n8260 ? n8105 : collinewhlwe;
  // gpu:1368
  assign n8114 = ~ignorefirst;
  // gpu:1368
  assign n8115 = n8114 & flushpixel;
  // gpu:1369
  assign n8117 = pixelhlwe != 2'b00;
  // gpu:1369
  assign n8119 = collinewhlwe != 2'b00;
  // gpu:1369
  assign n8120 = n8117 | n8119;
  // gpu:1374
  assign n8122 = sprctl0_type == 3'b110;
  // gpu:1374
  assign n8125 = n8122 ? 1'b1 : 1'b0;
  // gpu:1369
  assign n8126 = {collinewaddress, collihlwe, n8125, pixelhlwe, pixelbyte, pixelnewaddress};
  // gpu:1369
  assign n8127 = n8120 ? n8126 : writefifo_din;
  // gpu:1369
  assign n8130 = n8120 ? 1'b1 : 1'b0;
  // gpu:1379
  assign n8131 = pixelnewaddress != pixellastaddress;
  // gpu:1379
  assign n8132 = ~ignorefirst;
  // gpu:1379
  assign n8133 = n8132 & n8131;
  // gpu:1380
  assign n8135 = pixelhlwe != 2'b00;
  // gpu:1380
  assign n8137 = collihlwe != 2'b00;
  // gpu:1380
  assign n8138 = n8135 | n8137;
  // gpu:1385
  assign n8140 = sprctl0_type == 3'b110;
  // gpu:1385
  assign n8143 = n8140 ? 1'b1 : 1'b0;
  // gpu:1380
  assign n8144 = {collilastaddress, collihlwe, n8143, pixelhlwe, pixelbyte, pixellastaddress};
  // gpu:1378
  assign n8145 = n8164 ? n8144 : writefifo_din;
  // gpu:1380
  assign n8148 = n8138 ? 1'b1 : 1'b0;
  // gpu:1395
  assign n8149 = pixelbyte | pixelnewdata;
  // gpu:1396
  assign n8150 = pixelhlwe | pixelnewhlwe;
  // gpu:1397
  assign n8151 = collihlwe | collinewhlwe;
  // gpu:1379
  assign n8153 = n8133 ? n7812 : 1'b0;
  // gpu:1379
  assign n8154 = n8133 ? pixelnewdata : n8149;
  // gpu:1379
  assign n8155 = n8133 ? pixelnewhlwe : n8150;
  // gpu:1379
  assign n8156 = n8133 ? collinewhlwe : n8151;
  // gpu:1379
  assign n8157 = n8138 & n8133;
  // gpu:1379
  assign n8159 = n8133 ? n8148 : 1'b0;
  // gpu:1378
  assign n8160 = processpixel_1 ? n8153 : n7812;
  // gpu:1378
  assign n8161 = processpixel_1 ? n8154 : n7814;
  // gpu:1378
  assign n8162 = processpixel_1 ? n8155 : n7816;
  // gpu:1378
  assign n8163 = processpixel_1 ? n8156 : n7818;
  // gpu:1378
  assign n8164 = n8157 & processpixel_1;
  // gpu:1378
  assign n8166 = processpixel_1 ? n8159 : 1'b0;
  // gpu:1368
  assign n8167 = n8115 ? n7812 : n8160;
  // gpu:1368
  assign n8168 = n8115 ? n7814 : n8161;
  // gpu:1368
  assign n8169 = n8115 ? n7816 : n8162;
  // gpu:1368
  assign n8170 = n8115 ? n7818 : n8163;
  // gpu:1368
  assign n8171 = n8115 ? n8127 : n8145;
  // gpu:1368
  assign n8172 = n8115 ? n8130 : n8166;
  // gpu:116
  assign n8174 = {n6158, n6159};
  // gpu:659
  assign n8175 = ce ? n6629 : n8174;
  // gpu:659
  assign n8176 = {n7270, n7266};
  // gpu:117
  assign n8177 = {n6166, n6167};
  // gpu:659
  assign n8178 = ce ? n8176 : n8177;
  // gpu:124
  assign n8179 = {n6222, n6223};
  // gpu:659
  assign n8180 = ce ? n6632 : n8179;
  // gpu:125
  assign n8181 = {n6230, n6231};
  // gpu:659
  assign n8182 = ce ? n7272 : n8181;
  // gpu:126
  assign n8183 = {n6238, n6239};
  // gpu:659
  assign n8184 = ce ? n7274 : n8183;
  // gpu:127
  assign n8185 = {n6246, n6247};
  // gpu:659
  assign n8186 = ce ? n6641 : n8185;
  // gpu:128
  assign n8187 = {n6254, n6255};
  // gpu:659
  assign n8188 = ce ? n7276 : n8187;
  // gpu:129
  assign n8189 = {n6262, n6263};
  // gpu:659
  assign n8190 = ce ? n7278 : n8189;
  // gpu:130
  assign n8191 = {n6270, n6271};
  // gpu:659
  assign n8192 = ce ? n6650 : n8191;
  // gpu:131
  assign n8193 = {n6278, n6279};
  // gpu:659
  assign n8194 = ce ? n6653 : n8193;
  // gpu:132
  assign n8195 = {n6286, n6287};
  // gpu:659
  assign n8196 = ce ? n7764 : n8195;
  // gpu:135
  assign n8197 = {n6310, n6311};
  // gpu:659
  assign n8198 = ce ? n7281 : n8197;
  // gpu:138
  assign n8199 = {n6334, n6335};
  // gpu:659
  assign n8200 = ce ? n6656 : n8199;
  // gpu:659
  assign n8201 = ce ? n6658 : n6344;
  // gpu:659
  assign n8202 = ce ? n6660 : n6345;
  // gpu:659
  assign n8203 = ce ? n6662 : n6346;
  // gpu:659
  assign n8204 = ce ? n6664 : n6151;
  // gpu:659
  assign n8205 = ce ? n6667 : controlstate;
  // gpu:659
  assign n8206 = ce ? n6669 : controlstep;
  // gpu:659
  assign n8207 = ce ? n6671 : bytecount;
  // gpu:659
  assign n8208 = ce ? n7283 : controladdress;
  // gpu:659
  assign n8209 = ce ? n7285 : controlwe;
  // gpu:659
  assign n8210 = ce ? n7287 : controlwritedata;
  // gpu:659
  assign n8211 = ce ? n6675 : controlreaddata;
  // gpu:659
  assign n8212 = ce ? n6677 : lastreadbyte;
  // gpu:659
  assign n8213 = ce ? n6679 : paletteindex;
  // gpu:659
  assign n8214 = ce ? dma_active : dma_active_1;
  // gpu:659
  assign n8215 = ce ? cpu_idle : cpu_idle_1;
  // gpu:659
  assign n8216 = ce ? n7289 : everonscreen;
  // gpu:659
  assign n8217 = ce ? n6684 : enable_stretch;
  // gpu:659
  assign n8218 = ce ? n6686 : enable_tilt;
  // gpu:659
  assign n8219 = ce ? n6688 : penindex;
  // gpu:659
  assign n8220 = ce ? n7297 : drawstate;
  // gpu:659
  assign n8221 = ce ? n7299 : world_h_mid;
  // gpu:659
  assign n8222 = ce ? n7301 : world_v_mid;
  // gpu:659
  assign n8223 = ce ? n7304 : quadrantloop;
  // gpu:659
  assign n8224 = ce ? n7306 : quadrant;
  // gpu:659
  assign n8225 = ce ? n7308 : superclip;
  // gpu:659
  assign n8226 = ce ? n7310 : rendernext;
  // gpu:659
  assign n8227 = ce ? n7312 : onscreen;
  // gpu:659
  assign n8228 = ce ? n7314 : hsign;
  // gpu:659
  assign n8229 = ce ? n7316 : vsign;
  // gpu:659
  assign n8230 = ce ? n7318 : vquadoff;
  // gpu:659
  assign n8231 = ce ? n7320 : hquadoff;
  // gpu:659
  assign n8232 = ce ? n7322 : voff_work;
  // gpu:659
  assign n8233 = ce ? n7324 : hoff_work;
  // gpu:659
  assign n8234 = ce ? n7326 : hoff_write;
  // gpu:659
  assign n8235 = ce ? n7328 : vloop;
  // gpu:659
  assign n8236 = ce ? n7330 : hloop;
  // gpu:659
  assign n8237 = ce ? n7332 : hsizacum;
  // gpu:659
  assign n8238 = ce ? n7334 : pixel_height;
  // gpu:659
  assign n8239 = ce ? n7336 : pixel_width;
  // gpu:659
  assign n8240 = ce ? n7766 : line_end;
  // gpu:659
  assign n8241 = ce ? n7341 : lineinit;
  // gpu:659
  assign n8242 = ce ? n7345 : linerequest;
  // gpu:659
  assign n8243 = ce ? n7348 : linegetpixel;
  // gpu:659
  assign n8244 = ce ? n7767 : lineshiftreg;
  // gpu:659
  assign n8245 = ce ? n7769 : lineshiftregcount;
  // gpu:659
  assign n8246 = ce ? n7771 : linerepeatcount;
  // gpu:659
  assign n8247 = ce ? n7773 : linepixel;
  // gpu:659
  assign n8248 = ce ? n7775 : linetype;
  // gpu:659
  assign n8249 = ce ? n7776 : linepacketbitsleft;
  // gpu:659
  assign n8250 = ce ? n7777 : linefetchtype3;
  // gpu:659
  assign n8251 = ce ? n7779 : lineinitdone;
  // gpu:659
  assign n8252 = ce ? n7781 : linestate;
  // gpu:659
  assign n8253 = ce ? n7352 : processpixel;
  // gpu:659
  assign n8254 = processpixel & ce;
  // gpu:659
  assign n8255 = processpixel & ce;
  // gpu:659
  assign n8256 = processpixel & ce;
  // gpu:659
  assign n8257 = processpixel & ce;
  // gpu:659
  assign n8258 = processpixel & ce;
  // gpu:659
  assign n8259 = processpixel & ce;
  // gpu:659
  assign n8260 = processpixel & ce;
  // gpu:659
  assign n8261 = ce ? n8167 : ignorefirst;
  // gpu:659
  assign n8262 = ce ? n7357 : flushpixel;
  // gpu:659
  assign n8263 = ce ? processpixel : processpixel_1;
  // gpu:659
  assign n8264 = ce ? n8168 : pixelbyte;
  // gpu:659
  assign n8265 = ce ? n8169 : pixelhlwe;
  // gpu:659
  assign n8266 = ce ? n8170 : collihlwe;
  // gpu:659
  assign n8267 = ce ? n7792 : linebaseaddress;
  // gpu:659
  assign n8268 = n7800 & ce;
  // gpu:659
  assign n8269 = ce ? n8171 : writefifo_din;
  // gpu:659
  assign n8270 = ce ? n8172 : writefifo_wr;
  // gpu:592
  assign n8277 = reset ? n6126 : n8175;
  // gpu:592
  assign n8278 = reset ? n6127 : n8178;
  // gpu:592
  assign n8279 = {n6174, n6175};
  // gpu:592
  assign n8280 = reset ? n6128 : n8279;
  // gpu:592
  assign n8281 = {n6182, n6183};
  // gpu:592
  assign n8282 = reset ? n6129 : n8281;
  // gpu:592
  assign n8283 = {n6190, n6191};
  // gpu:592
  assign n8284 = reset ? n6130 : n8283;
  // gpu:592
  assign n8285 = {n6198, n6199};
  // gpu:592
  assign n8286 = reset ? n6131 : n8285;
  // gpu:592
  assign n8287 = {n6206, n6207};
  // gpu:592
  assign n8288 = reset ? n6132 : n8287;
  // gpu:592
  assign n8289 = {n6214, n6215};
  // gpu:592
  assign n8290 = reset ? n6133 : n8289;
  // gpu:592
  assign n8291 = reset ? n6134 : n8180;
  // gpu:592
  assign n8292 = reset ? n6135 : n8182;
  // gpu:592
  assign n8293 = reset ? n6136 : n8184;
  // gpu:592
  assign n8294 = reset ? n6137 : n8186;
  // gpu:592
  assign n8295 = reset ? n6138 : n8188;
  // gpu:592
  assign n8296 = reset ? n6139 : n8190;
  // gpu:592
  assign n8297 = reset ? n6140 : n8192;
  // gpu:592
  assign n8298 = reset ? n6141 : n8194;
  // gpu:592
  assign n8299 = reset ? n6142 : n8196;
  // gpu:592
  assign n8300 = {n6294, n6295};
  // gpu:592
  assign n8301 = reset ? n6143 : n8300;
  // gpu:592
  assign n8302 = {n6302, n6303};
  // gpu:592
  assign n8303 = reset ? n6144 : n8302;
  // gpu:592
  assign n8304 = reset ? n6145 : n8198;
  // gpu:592
  assign n8305 = {n6318, n6319};
  // gpu:592
  assign n8306 = reset ? n6146 : n8305;
  // gpu:592
  assign n8307 = {n6326, n6327};
  // gpu:592
  assign n8308 = reset ? n6147 : n8307;
  // gpu:592
  assign n8309 = reset ? n6148 : n8200;
  // gpu:592
  assign n8310 = {n6342, n6343};
  // gpu:592
  assign n8311 = reset ? n6149 : n8310;
  // gpu:592
  assign n8312 = reset ? reg_sprctl0_int : n8201;
  // gpu:592
  assign n8313 = reset ? reg_sprctl1_int : n8202;
  // gpu:592
  assign n8314 = reset ? reg_sprcoll_int : n8203;
  // gpu:592
  assign n8316 = reset ? 1'b0 : n8204;
  // gpu:592
  assign n8318 = reset ? 3'b000 : n8205;
  // gpu:592
  assign n8319 = reset ? controlstep : n8206;
  // gpu:592
  assign n8320 = reset ? bytecount : n8207;
  // gpu:592
  assign n8321 = reset ? controladdress : n8208;
  // gpu:592
  assign n8322 = reset ? controlwe : n8209;
  // gpu:592
  assign n8323 = reset ? controlwritedata : n8210;
  // gpu:592
  assign n8324 = reset ? controlreaddata : n8211;
  // gpu:592
  assign n8325 = reset ? lastreadbyte : n8212;
  // gpu:592
  assign n8326 = reset ? paletteindex : n8213;
  // gpu:592
  assign n8327 = reset ? dma_active_1 : n8214;
  // gpu:592
  assign n8328 = reset ? cpu_idle_1 : n8215;
  // gpu:592
  assign n8329 = reset ? everonscreen : n8216;
  // gpu:592
  assign n8330 = reset ? enable_stretch : n8217;
  // gpu:592
  assign n8331 = reset ? enable_tilt : n8218;
  // gpu:592
  assign n8332 = reset ? penindex : n8219;
  // gpu:592
  assign n8334 = reset ? 5'b00000 : n8220;
  // gpu:592
  assign n8335 = reset ? world_h_mid : n8221;
  // gpu:592
  assign n8336 = reset ? world_v_mid : n8222;
  // gpu:592
  assign n8337 = reset ? quadrantloop : n8223;
  // gpu:592
  assign n8338 = reset ? quadrant : n8224;
  // gpu:592
  assign n8339 = reset ? superclip : n8225;
  // gpu:592
  assign n8340 = reset ? rendernext : n8226;
  // gpu:592
  assign n8341 = reset ? onscreen : n8227;
  // gpu:592
  assign n8342 = reset ? hsign : n8228;
  // gpu:592
  assign n8343 = reset ? vsign : n8229;
  // gpu:592
  assign n8344 = reset ? vquadoff : n8230;
  // gpu:592
  assign n8345 = reset ? hquadoff : n8231;
  // gpu:592
  assign n8346 = reset ? voff_work : n8232;
  // gpu:592
  assign n8347 = reset ? hoff_work : n8233;
  // gpu:592
  assign n8348 = reset ? hoff_write : n8234;
  // gpu:592
  assign n8349 = reset ? vloop : n8235;
  // gpu:592
  assign n8350 = reset ? hloop : n8236;
  // gpu:592
  assign n8351 = reset ? hsizacum : n8237;
  // gpu:592
  assign n8352 = reset ? pixel_height : n8238;
  // gpu:592
  assign n8353 = reset ? pixel_width : n8239;
  // gpu:592
  assign n8354 = reset ? line_end : n8240;
  // gpu:592
  assign n8355 = reset ? lineinit : n8241;
  // gpu:592
  assign n8357 = reset ? 1'b0 : n8242;
  // gpu:592
  assign n8358 = reset ? linegetpixel : n8243;
  // gpu:592
  assign n8359 = reset ? lineshiftreg : n8244;
  // gpu:592
  assign n8360 = reset ? lineshiftregcount : n8245;
  // gpu:592
  assign n8361 = reset ? linerepeatcount : n8246;
  // gpu:592
  assign n8362 = reset ? linepixel : n8247;
  // gpu:592
  assign n8363 = reset ? linetype : n8248;
  // gpu:592
  assign n8364 = reset ? linepacketbitsleft : n8249;
  // gpu:592
  assign n8365 = reset ? linefetchtype3 : n8250;
  // gpu:592
  assign n8366 = reset ? lineinitdone : n8251;
  // gpu:592
  assign n8367 = reset ? linestate : n8252;
  // gpu:592
  assign n8368 = reset ? processpixel : n8253;
  // gpu:592
  assign n8369 = reset ? pixelnewdata : n8107;
  // gpu:592
  assign n8370 = reset ? pixelnewaddress : n8108;
  // gpu:592
  assign n8371 = reset ? pixellastaddress : n8109;
  // gpu:592
  assign n8372 = reset ? collinewaddress : n8110;
  // gpu:592
  assign n8373 = reset ? collilastaddress : n8111;
  // gpu:592
  assign n8374 = reset ? pixelnewhlwe : n8112;
  // gpu:592
  assign n8375 = reset ? collinewhlwe : n8113;
  // gpu:592
  assign n8376 = reset ? ignorefirst : n8261;
  // gpu:592
  assign n8377 = reset ? flushpixel : n8262;
  // gpu:592
  assign n8378 = reset ? processpixel_1 : n8263;
  // gpu:592
  assign n8379 = reset ? pixelbyte : n8264;
  // gpu:592
  assign n8380 = reset ? pixelhlwe : n8265;
  // gpu:592
  assign n8381 = reset ? collihlwe : n8266;
  // gpu:592
  assign n8382 = reset ? linebaseaddress : n8267;
  // gpu:592
  assign n8383 = reset ? linecollisionaddress : n7810;
  // gpu:592
  assign n8384 = reset ? writefifo_din : n8269;
  // gpu:592
  assign n8385 = reset ? writefifo_wr : n8270;
  // gpu:1407
  assign n8495 = ~readfifo_empty;
  // gpu:1407
  assign n8497 = linestate == 3'b001;
  // gpu:1407
  assign n8499 = linestate == 3'b010;
  // gpu:1407
  assign n8500 = n8497 | n8499;
  // gpu:1407
  assign n8501 = n8500 ? n8495 : 1'b0;
  // gpu:1409
  lynx_syncfifofallthrough_16_8_4 ireadfifo (
    .clk(clk),
    .ce(ce),
    .reset(lineinit),
    .din(readfifo_din),
    .wr(readfifo_wr),
    .rd(readfifo_rd),
    .full(),
    .nearfull(readfifo_nearfull),
    .dout(readfifo_dout),
    .empty(readfifo_empty));
  // gpu:1430
  lynx_syncfifofallthrough_8_45_4 iwritefifo (
    .clk(clk),
    .ce(ce),
    .reset(reset),
    .din(writefifo_din),
    .wr(writefifo_wr),
    .rd(writefifo_rd),
    .full(),
    .nearfull(writefifo_nearfull),
    .dout(writefifo_dout),
    .empty(writefifo_empty));
  // gpu:1451
  assign n8509 = writefifo_dout[15:0];
  // gpu:1452
  assign n8510 = writefifo_dout[23:16];
  // gpu:1453
  assign n8511 = writefifo_dout[25:24];
  // gpu:1454
  assign n8512 = writefifo_dout[26];
  // gpu:1455
  assign n8513 = writefifo_dout[28:27];
  // gpu:1456
  assign n8514 = writefifo_dout[44:29];
  // gpu:1472
  assign n8519 = lineinit ? sprdline : readaddress;
  // gpu:1476
  assign n8520 = ~dma_active;
  // gpu:1476
  assign n8521 = cpu_idle & n8520;
  // gpu:1476
  assign n8523 = n8521 ? 1'b0 : rampixelwrite;
  // gpu:1480
  assign n8525 = drawstate == 5'b00001;
  // gpu:1480
  assign n8527 = n8525 ? 4'b0000 : collision;
  // gpu:1487
  assign n8528 = ~rampixelwrite;
  // gpu:1487
  assign n8529 = ~dma_active;
  // gpu:1487
  assign n8530 = cpu_idle & n8529;
  // gpu:1487
  assign n8531 = n8528 | n8530;
  // gpu:1487
  assign n8532 = n8531 & linerequest;
  // gpu:1490
  assign n8533 = ~readfifo_nearfull;
  // gpu:1494
  assign n8534 = ~writefifo_empty;
  // gpu:1494
  assign n8535 = ~writefifo_rd;
  // gpu:1494
  assign n8536 = n8535 & n8534;
  // gpu:1496
  assign n8538 = wfifo_pixelwe == 2'b11;
  // gpu:1496
  assign n8539 = ~wfifo_pixelxor;
  // gpu:1496
  assign n8540 = n8539 & n8538;
  // gpu:1499
  assign n8542 = wfifo_colliwe == 2'b00;
  // gpu:1499
  assign n8545 = n8542 ? 1'b1 : 1'b0;
  // gpu:1499
  assign n8547 = n8542 ? memstate : 3'b101;
  // gpu:1504
  assign n8549 = wfifo_pixelwe == 2'b00;
  // gpu:1504
  assign n8551 = wfifo_colliwe != 2'b00;
  // gpu:1504
  assign n8552 = n8551 & n8549;
  // gpu:1506
  assign n8554 = sprctl0_type == 3'b000;
  // gpu:1506
  assign n8556 = wfifo_colliwe == 2'b11;
  // gpu:1506
  assign n8557 = n8556 & n8554;
  // gpu:1506
  assign n8560 = n8557 ? 3'b111 : 3'b110;
  // gpu:1504
  assign n8562 = n8552 ? n8560 : 3'b011;
  // gpu:1504
  assign n8563 = n8552 ? wfifo_colliaddr : wfifo_pixeladdr;
  // gpu:1496
  assign n8565 = n8540 ? n8545 : 1'b0;
  // gpu:1496
  assign n8566 = n8540 ? n8547 : n8562;
  // gpu:1496
  assign n8567 = n8540 ? wfifo_pixeladdr : n8563;
  // gpu:1494
  assign n8569 = n8575 ? 1'b1 : n8523;
  // gpu:1494
  assign n8570 = n8576 ? wfifo_pixeldata : rampixeldata;
  // gpu:1494
  assign n8572 = n8536 ? n8565 : 1'b0;
  // gpu:1494
  assign n8573 = n8536 ? n8566 : memstate;
  // gpu:1494
  assign n8574 = n8536 ? n8567 : dataaddress;
  // gpu:1494
  assign n8575 = n8540 & n8536;
  // gpu:1494
  assign n8576 = n8540 & n8536;
  // gpu:1490
  assign n8578 = n8533 ? 1'b0 : n8572;
  // gpu:1490
  assign n8580 = n8533 ? 3'b001 : n8573;
  // gpu:1490
  assign n8581 = n8533 ? readaddress : n8574;
  // gpu:1490
  assign n8583 = n8533 ? 2'b00 : readcounter;
  // gpu:1490
  assign n8584 = n8533 ? n8523 : n8569;
  // gpu:1490
  assign n8585 = n8533 ? rampixeldata : n8570;
  // gpu:1488
  assign n8587 = lineinit ? 1'b0 : n8578;
  // gpu:1488
  assign n8589 = lineinit ? 3'b000 : n8580;
  // gpu:1488
  assign n8590 = lineinit ? dataaddress : n8581;
  // gpu:1488
  assign n8591 = lineinit ? readcounter : n8583;
  // gpu:1488
  assign n8592 = lineinit ? n8523 : n8584;
  // gpu:1488
  assign n8593 = lineinit ? rampixeldata : n8585;
  // gpu:1487
  assign n8595 = n8532 ? n8587 : 1'b0;
  // gpu:1487
  assign n8596 = n8532 ? n8589 : memstate;
  // gpu:1487
  assign n8597 = n8532 ? n8590 : dataaddress;
  // gpu:1487
  assign n8598 = n8532 ? n8591 : readcounter;
  // gpu:1487
  assign n8599 = n8532 ? n8592 : n8523;
  // gpu:1487
  assign n8600 = n8532 ? n8593 : rampixeldata;
  // gpu:1486
  assign n8602 = memstate == 3'b000;
  // gpu:1519
  assign n8605 = lineinit ? 3'b000 : 3'b010;
  // gpu:1518
  assign n8607 = memstate == 3'b001;
  // gpu:1528
  assign n8608 = ~dma_active_1;
  // gpu:1528
  assign n8609 = cpu_idle_1 & n8608;
  // gpu:1531
  assign n8611 = dataaddress + 16'b0000000000000001;
  // gpu:1532
  assign n8613 = readaddress + 16'b0000000000000001;
  // gpu:1533
  assign n8614 = {30'b0, readcounter};  // uext
  // gpu:1533
  assign n8616 = $signed(n8614) < $signed(32'b00000000000000000000000000000011);
  // gpu:1535
  assign n8617 = {30'b0, readcounter};  // uext
  // gpu:1535
  assign n8619 = n8617 + 32'b00000000000000000000000000000001;
  // gpu:1535
  assign n8620 = n8619[1:0];  // trunc
  // gpu:1533
  assign n8623 = n8616 ? 3'b001 : 3'b000;
  // gpu:1528
  assign n8624 = n8632 ? n8620 : readcounter;
  // gpu:1528
  assign n8625 = n8609 ? ram_dataread : readfifo_din;
  // gpu:1528
  assign n8628 = n8609 ? 1'b1 : 1'b0;
  // gpu:1528
  assign n8629 = n8609 ? n8623 : memstate;
  // gpu:1528
  assign n8630 = n8609 ? n8611 : dataaddress;
  // gpu:1528
  assign n8631 = n8609 ? n8613 : n8519;
  // gpu:1528
  assign n8632 = n8616 & n8609;
  // gpu:1526
  assign n8633 = lineinit ? readfifo_din : n8625;
  // gpu:1526
  assign n8635 = lineinit ? 1'b0 : n8628;
  // gpu:1526
  assign n8637 = lineinit ? 3'b000 : n8629;
  // gpu:1526
  assign n8638 = lineinit ? dataaddress : n8630;
  // gpu:1526
  assign n8639 = lineinit ? n8519 : n8631;
  // gpu:1526
  assign n8640 = lineinit ? readcounter : n8624;
  // gpu:1525
  assign n8642 = memstate == 3'b010;
  // gpu:1541
  assign n8644 = memstate == 3'b011;
  // gpu:1545
  assign n8645 = ~dma_active_1;
  // gpu:1545
  assign n8646 = cpu_idle_1 & n8645;
  // gpu:1548
  assign n8647 = wfifo_pixelwe[0];
  // gpu:1548
  assign n8648 = wfifo_pixeldata[3:0];
  // gpu:1548
  assign n8649 = ram_dataread[3:0];
  // gpu:1548
  assign n8650 = n8648 ^ n8649;
  // gpu:367
  assign n8651 = ram_dataread[3:0];
  // gpu:1548
  assign n8652 = n8647 ? n8650 : n8651;
  // gpu:1549
  assign n8653 = wfifo_pixelwe[1];
  // gpu:1549
  assign n8654 = wfifo_pixeldata[7:4];
  // gpu:1549
  assign n8655 = ram_dataread[7:4];
  // gpu:1549
  assign n8656 = n8654 ^ n8655;
  // gpu:367
  assign n8657 = ram_dataread[7:4];
  // gpu:1549
  assign n8658 = n8653 ? n8656 : n8657;
  // gpu:1551
  assign n8659 = wfifo_pixelwe[0];
  // gpu:1551
  assign n8660 = wfifo_pixeldata[3:0];
  // gpu:367
  assign n8661 = ram_dataread[3:0];
  // gpu:1551
  assign n8662 = n8659 ? n8660 : n8661;
  // gpu:1552
  assign n8663 = wfifo_pixelwe[1];
  // gpu:1552
  assign n8664 = wfifo_pixeldata[7:4];
  // gpu:367
  assign n8665 = ram_dataread[7:4];
  // gpu:1552
  assign n8666 = n8663 ? n8664 : n8665;
  // gpu:1547
  assign n8667 = {n8666, n8662};
  // gpu:1547
  assign n8668 = {n8658, n8652};
  // gpu:1547
  assign n8669 = wfifo_pixelxor ? n8668 : n8667;
  // gpu:1555
  assign n8671 = wfifo_colliwe == 2'b00;
  // gpu:1555
  assign n8674 = n8671 ? 1'b1 : 1'b0;
  // gpu:1555
  assign n8677 = n8671 ? 3'b000 : 3'b101;
  // gpu:1545
  assign n8679 = n8646 ? n8674 : 1'b0;
  // gpu:1545
  assign n8680 = n8646 ? n8677 : memstate;
  // gpu:1545
  assign n8682 = n8646 ? 1'b1 : n8523;
  // gpu:1545
  assign n8683 = n8646 ? n8669 : rampixeldata;
  // gpu:1544
  assign n8685 = memstate == 3'b100;
  // gpu:1564
  assign n8686 = ~rampixelwrite;
  // gpu:1564
  assign n8687 = ~dma_active;
  // gpu:1564
  assign n8688 = cpu_idle & n8687;
  // gpu:1564
  assign n8689 = n8686 | n8688;
  // gpu:1566
  assign n8691 = sprctl0_type == 3'b000;
  // gpu:1566
  assign n8693 = wfifo_colliwe == 2'b11;
  // gpu:1566
  assign n8694 = n8693 & n8691;
  // gpu:1566
  assign n8697 = n8694 ? 3'b111 : 3'b110;
  // gpu:1564
  assign n8698 = n8689 ? n8697 : memstate;
  // gpu:1564
  assign n8699 = n8689 ? wfifo_colliaddr : dataaddress;
  // gpu:1563
  assign n8701 = memstate == 3'b101;
  // gpu:1573
  assign n8703 = memstate == 3'b110;
  // gpu:1577
  assign n8704 = ~dma_active_1;
  // gpu:1577
  assign n8705 = cpu_idle_1 & n8704;
  // gpu:1578
  assign n8707 = sprctl0_type != 3'b000;
  // gpu:1580
  assign n8708 = wfifo_colliwe[0];
  // gpu:1580
  assign n8709 = ram_dataread[3:0];
  // gpu:1580
  assign n8710 = $unsigned(n8709) > $unsigned(collision);
  // gpu:1580
  assign n8711 = n8710 & n8708;
  // gpu:1580
  assign n8712 = ram_dataread[3:0];
  // gpu:1580
  assign n8713 = n8711 ? n8712 : collision;
  // gpu:1581
  assign n8714 = wfifo_colliwe[1];
  // gpu:1581
  assign n8715 = ram_dataread[7:4];
  // gpu:1581
  assign n8716 = $unsigned(n8715) > $unsigned(n8713);
  // gpu:1581
  assign n8717 = n8716 & n8714;
  // gpu:1581
  assign n8718 = ram_dataread[7:4];
  // gpu:1581
  assign n8719 = n8717 ? n8718 : n8713;
  // gpu:1577
  assign n8720 = n8737 ? n8719 : n8527;
  // gpu:1585
  assign n8722 = wfifo_colliwe[0];
  // gpu:367
  assign n8723 = ram_dataread[3:0];
  // gpu:1585
  assign n8724 = n8722 ? sprcoll_number : n8723;
  // gpu:367
  assign n8725 = ram_dataread[7:4];
  // gpu:1586
  assign n8726 = wfifo_colliwe[1];
  // gpu:1586
  assign n8727 = n8726 ? sprcoll_number : n8725;
  // gpu:1577
  assign n8730 = n8705 ? 1'b1 : 1'b0;
  // gpu:1577
  assign n8732 = n8705 ? 3'b000 : memstate;
  // gpu:1577
  assign n8734 = n8705 ? 1'b1 : n8523;
  // gpu:1577
  assign n8735 = {n8727, n8724};
  // gpu:1577
  assign n8736 = n8705 ? n8735 : rampixeldata;
  // gpu:1577
  assign n8737 = n8707 & n8705;
  // gpu:1576
  assign n8740 = memstate == 3'b111;
  // gpu:1484
  assign n8741 = {n8740, n8703, n8701, n8685, n8644, n8642, n8607, n8602};
  // gpu:1484
  always @*
    case (n8741)
      8'b10000000: n8743 = readfifo_din;
      8'b01000000: n8743 = readfifo_din;
      8'b00100000: n8743 = readfifo_din;
      8'b00010000: n8743 = readfifo_din;
      8'b00001000: n8743 = readfifo_din;
      8'b00000100: n8743 = n8633;
      8'b00000010: n8743 = readfifo_din;
      8'b00000001: n8743 = readfifo_din;
      default: n8743 = 8'bX;
    endcase
  // gpu:1484
  always @*
    case (n8741)
      8'b10000000: n8746 = 1'b0;
      8'b01000000: n8746 = 1'b0;
      8'b00100000: n8746 = 1'b0;
      8'b00010000: n8746 = 1'b0;
      8'b00001000: n8746 = 1'b0;
      8'b00000100: n8746 = n8635;
      8'b00000010: n8746 = 1'b0;
      8'b00000001: n8746 = 1'b0;
      default: n8746 = 1'bX;
    endcase
  // gpu:1484
  always @*
    case (n8741)
      8'b10000000: n8750 = n8730;
      8'b01000000: n8750 = 1'b0;
      8'b00100000: n8750 = 1'b0;
      8'b00010000: n8750 = n8679;
      8'b00001000: n8750 = 1'b0;
      8'b00000100: n8750 = 1'b0;
      8'b00000010: n8750 = 1'b0;
      8'b00000001: n8750 = n8595;
      default: n8750 = 1'bX;
    endcase
  // gpu:1484
  always @*
    case (n8741)
      8'b10000000: n8755 = n8732;
      8'b01000000: n8755 = 3'b111;
      8'b00100000: n8755 = n8698;
      8'b00010000: n8755 = n8680;
      8'b00001000: n8755 = 3'b100;
      8'b00000100: n8755 = n8637;
      8'b00000010: n8755 = n8605;
      8'b00000001: n8755 = n8596;
      default: n8755 = 3'bX;
    endcase
  // gpu:1484
  always @*
    case (n8741)
      8'b10000000: n8757 = dataaddress;
      8'b01000000: n8757 = dataaddress;
      8'b00100000: n8757 = n8699;
      8'b00010000: n8757 = dataaddress;
      8'b00001000: n8757 = dataaddress;
      8'b00000100: n8757 = n8638;
      8'b00000010: n8757 = dataaddress;
      8'b00000001: n8757 = n8597;
      default: n8757 = 16'bX;
    endcase
  // gpu:1484
  always @*
    case (n8741)
      8'b10000000: n8759 = n8519;
      8'b01000000: n8759 = n8519;
      8'b00100000: n8759 = n8519;
      8'b00010000: n8759 = n8519;
      8'b00001000: n8759 = n8519;
      8'b00000100: n8759 = n8639;
      8'b00000010: n8759 = n8519;
      8'b00000001: n8759 = n8519;
      default: n8759 = 16'bX;
    endcase
  // gpu:1484
  always @*
    case (n8741)
      8'b10000000: n8761 = readcounter;
      8'b01000000: n8761 = readcounter;
      8'b00100000: n8761 = readcounter;
      8'b00010000: n8761 = readcounter;
      8'b00001000: n8761 = readcounter;
      8'b00000100: n8761 = n8640;
      8'b00000010: n8761 = readcounter;
      8'b00000001: n8761 = n8598;
      default: n8761 = 2'bX;
    endcase
  // gpu:1484
  always @*
    case (n8741)
      8'b10000000: n8763 = n8734;
      8'b01000000: n8763 = n8523;
      8'b00100000: n8763 = n8523;
      8'b00010000: n8763 = n8682;
      8'b00001000: n8763 = n8523;
      8'b00000100: n8763 = n8523;
      8'b00000010: n8763 = n8523;
      8'b00000001: n8763 = n8599;
      default: n8763 = 1'bX;
    endcase
  // gpu:1484
  always @*
    case (n8741)
      8'b10000000: n8765 = n8736;
      8'b01000000: n8765 = rampixeldata;
      8'b00100000: n8765 = rampixeldata;
      8'b00010000: n8765 = n8683;
      8'b00001000: n8765 = rampixeldata;
      8'b00000100: n8765 = rampixeldata;
      8'b00000010: n8765 = rampixeldata;
      8'b00000001: n8765 = n8600;
      default: n8765 = 8'bX;
    endcase
  // gpu:1484
  always @*
    case (n8741)
      8'b10000000: n8767 = n8720;
      8'b01000000: n8767 = n8527;
      8'b00100000: n8767 = n8527;
      8'b00010000: n8767 = n8527;
      8'b00001000: n8767 = n8527;
      8'b00000100: n8767 = n8527;
      8'b00000010: n8767 = n8527;
      8'b00000001: n8767 = n8527;
      default: n8767 = 4'bX;
    endcase
  // gpu:1467
  assign n8770 = ce ? n8743 : readfifo_din;
  // gpu:1467
  assign n8771 = ce ? n8746 : readfifo_wr;
  // gpu:1467
  assign n8772 = ce ? n8750 : writefifo_rd;
  // gpu:1467
  assign n8773 = ce ? n8755 : memstate;
  // gpu:1467
  assign n8774 = ce ? n8757 : dataaddress;
  // gpu:1467
  assign n8775 = ce ? n8759 : readaddress;
  // gpu:1467
  assign n8776 = ce ? n8761 : readcounter;
  // gpu:1467
  assign n8777 = ce ? n8763 : rampixelwrite;
  // gpu:1467
  assign n8778 = ce ? n8765 : rampixeldata;
  // gpu:1467
  assign n8779 = ce ? n8767 : collision;
  // gpu:1463
  assign n8781 = reset ? readfifo_din : n8770;
  // gpu:1463
  assign n8782 = reset ? readfifo_wr : n8771;
  // gpu:1463
  assign n8783 = reset ? writefifo_rd : n8772;
  // gpu:1463
  assign n8785 = reset ? 3'b000 : n8773;
  // gpu:1463
  assign n8786 = reset ? dataaddress : n8774;
  // gpu:1463
  assign n8787 = reset ? readaddress : n8775;
  // gpu:1463
  assign n8788 = reset ? readcounter : n8776;
  // gpu:1463
  assign n8789 = reset ? rampixelwrite : n8777;
  // gpu:1463
  assign n8790 = reset ? rampixeldata : n8778;
  // gpu:1463
  assign n8791 = reset ? collision : n8779;
  // gpu:114
  assign n8805 = {\ireg_tmpadrl.written , \ireg_tmpadrh.written , \ireg_tiltacuml.written , \ireg_tiltacumh.written , \ireg_hoffl.written , \ireg_hoffh.written , \ireg_voffl.written , \ireg_voffh.written , \ireg_vidbasl.written , \ireg_vidbash.written , \ireg_collbasl.written , \ireg_collbash.written , \ireg_vidadrl.written , \ireg_vidadrh.written , \ireg_colladrl.written , \ireg_colladrh.written , \ireg_scbnextl.written , \ireg_scbnexth.written , \ireg_sprdlinel.written , \ireg_sprdlineh.written , \ireg_hposstrtl.written , \ireg_hposstrth.written , \ireg_vposstrtl.written , \ireg_vposstrth.written , \ireg_sprhsizl.written , \ireg_sprhsizh.written , \ireg_sprvsizl.written , \ireg_sprvsizh.written , \ireg_stretchl.written , \ireg_stretchh.written , \ireg_tiltl.written , \ireg_tilth.written , \ireg_sprdoffl.written , \ireg_sprdoffh.written , \ireg_sprvposl.written , \ireg_sprvposh.written , \ireg_colloffl.written , \ireg_colloffh.written , \ireg_vsizacuml.written , \ireg_vsizacumh.written , \ireg_hsizoffl.written , \ireg_hsizoffh.written , \ireg_vsizoffl.written , \ireg_vsizoffh.written , \ireg_scbadrl.written , \ireg_scbadrh.written , \ireg_procadrl.written , \ireg_procadrh.written };
  // gpu:179
  assign n8806 = {\ireg_tmpadrl.bus_dout , \ireg_tmpadrh.bus_dout , \ireg_tiltacuml.bus_dout , \ireg_tiltacumh.bus_dout , \ireg_hoffl.bus_dout , \ireg_hoffh.bus_dout , \ireg_voffl.bus_dout , \ireg_voffh.bus_dout , \ireg_vidbasl.bus_dout , \ireg_vidbash.bus_dout , \ireg_collbasl.bus_dout , \ireg_collbash.bus_dout , \ireg_vidadrl.bus_dout , \ireg_vidadrh.bus_dout , \ireg_colladrl.bus_dout , \ireg_colladrh.bus_dout , \ireg_scbnextl.bus_dout , \ireg_scbnexth.bus_dout , \ireg_sprdlinel.bus_dout , \ireg_sprdlineh.bus_dout , \ireg_hposstrtl.bus_dout , \ireg_hposstrth.bus_dout , \ireg_vposstrtl.bus_dout , \ireg_vposstrth.bus_dout , \ireg_sprhsizl.bus_dout , \ireg_sprhsizh.bus_dout , \ireg_sprvsizl.bus_dout , \ireg_sprvsizh.bus_dout , \ireg_stretchl.bus_dout , \ireg_stretchh.bus_dout , \ireg_tiltl.bus_dout , \ireg_tilth.bus_dout , \ireg_sprdoffl.bus_dout , \ireg_sprdoffh.bus_dout , \ireg_sprvposl.bus_dout , \ireg_sprvposh.bus_dout , \ireg_colloffl.bus_dout , \ireg_colloffh.bus_dout , \ireg_vsizacuml.bus_dout , \ireg_vsizacumh.bus_dout , \ireg_hsizoffl.bus_dout , \ireg_hsizoffh.bus_dout , \ireg_vsizoffl.bus_dout , \ireg_vsizoffh.bus_dout , \ireg_scbadrl.bus_dout , \ireg_scbadrh.bus_dout , \ireg_procadrl.bus_dout , \ireg_procadrh.bus_dout , \ireg_sprctl0.bus_dout , \ireg_sprctl1.bus_dout , \ireg_sprcoll.bus_dout , \ireg_cpusleep.bus_dout , \ireg_sprgo.bus_dout , \ireg_suzybusen.bus_dout , \ireg_sprsys.bus_dout };
  // gpu:376
  assign n8807 = {\gss_gpuregs_n1_iss_gpuregs.bus_dout , \gss_gpuregs_n2_iss_gpuregs.bus_dout , \gss_gpuregs_n3_iss_gpuregs.bus_dout , \gss_gpuregs_n4_iss_gpuregs.bus_dout , \gss_gpuregs_n5_iss_gpuregs.bus_dout , \gss_gpuregs_n6_iss_gpuregs.bus_dout };
  // gpu:379
  assign n8808 = {\gss_gpuregs_n1_iss_gpuregs.dout , \gss_gpuregs_n2_iss_gpuregs.dout , \gss_gpuregs_n3_iss_gpuregs.dout , \gss_gpuregs_n4_iss_gpuregs.dout , \gss_gpuregs_n5_iss_gpuregs.dout , \gss_gpuregs_n6_iss_gpuregs.dout };
  // gpu:380
  assign n8809 = {voff, hoff, tiltacum, tmpadr, colladr, vidadr, collbas, vidbas, vposstrt, hposstrt, sprdline, scbnext, tilt, stretch, sprvsiz, sprhsiz, vsizacum, colloff, sprvpos, sprdoff, procadr, scbadr, vsizoff, hsizoff};
  // gpu:497
  always @(posedge clk)
    n8810 <= n6057;
  initial
    n8810 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8811 <= n8277;
  initial
    n8811 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8812 <= n8278;
  initial
    n8812 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8813 <= n8280;
  initial
    n8813 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8814 <= n8282;
  initial
    n8814 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8815 <= n8284;
  initial
    n8815 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8816 <= n8286;
  initial
    n8816 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8817 <= n8288;
  initial
    n8817 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8818 <= n8290;
  initial
    n8818 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8819 <= n8291;
  initial
    n8819 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8820 <= n8292;
  initial
    n8820 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8821 <= n8293;
  initial
    n8821 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8822 <= n8294;
  initial
    n8822 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8823 <= n8295;
  initial
    n8823 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8824 <= n8296;
  initial
    n8824 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8825 <= n8297;
  initial
    n8825 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8826 <= n8298;
  initial
    n8826 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8827 <= n8299;
  initial
    n8827 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8828 <= n8301;
  initial
    n8828 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8829 <= n8303;
  initial
    n8829 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8830 <= n8304;
  initial
    n8830 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8831 <= n8306;
  initial
    n8831 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8832 <= n8308;
  initial
    n8832 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8833 <= n8309;
  initial
    n8833 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8834 <= n8311;
  initial
    n8834 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8835 <= n8312;
  initial
    n8835 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8836 <= n8313;
  initial
    n8836 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8837 <= n8314;
  initial
    n8837 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8838 <= n8316;
  initial
    n8838 = 1'b0;
  // gpu:530
  always @(posedge clk)
    n8839 <= n6110;
  initial
    n8839 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8840 <= n8318;
  // gpu:586
  always @(posedge clk)
    n8841 <= n8319;
  // gpu:586
  always @(posedge clk)
    n8842 <= n8320;
  // gpu:586
  always @(posedge clk)
    n8843 <= n8321;
  initial
    n8843 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8844 <= n8322;
  initial
    n8844 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8845 <= n8323;
  initial
    n8845 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8846 <= n8324;
  initial
    n8846 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8847 <= n8325;
  initial
    n8847 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8848 <= n8326;
  // gpu:586
  always @(posedge clk)
    n8849 <= n8327;
  initial
    n8849 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8850 <= n8328;
  initial
    n8850 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8851 <= n8329;
  initial
    n8851 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8852 <= n8330;
  initial
    n8852 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8853 <= n8331;
  initial
    n8853 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8854 <= n8332;
  initial
    n8854 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  // gpu:586
  always @(posedge clk)
    n8855 <= n8334;
  // gpu:586
  always @(posedge clk)
    n8856 <= n6123;
  initial
    n8856 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8857 <= n6125;
  initial
    n8857 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8858 <= n8335;
  initial
    n8858 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8859 <= n8336;
  initial
    n8859 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8860 <= n8337;
  // gpu:586
  always @(posedge clk)
    n8861 <= n8338;
  // gpu:586
  always @(posedge clk)
    n8862 <= n8339;
  initial
    n8862 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8863 <= n8340;
  initial
    n8863 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8864 <= n8341;
  initial
    n8864 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8865 <= n8342;
  // gpu:586
  always @(posedge clk)
    n8866 <= n8343;
  // gpu:586
  always @(posedge clk)
    n8867 <= n8344;
  // gpu:586
  always @(posedge clk)
    n8868 <= n8345;
  // gpu:586
  always @(posedge clk)
    n8869 <= n8346;
  initial
    n8869 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8870 <= n8347;
  initial
    n8870 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8871 <= n8348;
  initial
    n8871 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8872 <= n8349;
  initial
    n8872 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8873 <= n8350;
  initial
    n8873 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8874 <= n8351;
  initial
    n8874 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8875 <= n8352;
  // gpu:586
  always @(posedge clk)
    n8876 <= n8353;
  // gpu:586
  always @(posedge clk)
    n8877 <= n8354;
  initial
    n8877 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8878 <= n8355;
  initial
    n8878 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8879 <= n8357;
  initial
    n8879 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8880 <= n8358;
  initial
    n8880 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8881 <= n8359;
  initial
    n8881 = 12'b000000000000;
  // gpu:586
  always @(posedge clk)
    n8882 <= n8360;
  // gpu:586
  always @(posedge clk)
    n8883 <= n8361;
  // gpu:586
  always @(posedge clk)
    n8884 <= n8362;
  initial
    n8884 = 4'b0000;
  // gpu:586
  always @(posedge clk)
    n8885 <= n8363;
  // gpu:586
  always @(posedge clk)
    n8886 <= n8364;
  // gpu:586
  always @(posedge clk)
    n8887 <= n8365;
  initial
    n8887 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8888 <= n8366;
  initial
    n8888 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8889 <= n8367;
  // gpu:586
  always @(posedge clk)
    n8890 <= n8368;
  initial
    n8890 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8891 <= n8369;
  initial
    n8891 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8892 <= n8370;
  initial
    n8892 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8893 <= n8371;
  initial
    n8893 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8894 <= n8372;
  initial
    n8894 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8895 <= n8373;
  initial
    n8895 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8896 <= n8374;
  initial
    n8896 = 2'b00;
  // gpu:586
  always @(posedge clk)
    n8897 <= n8375;
  initial
    n8897 = 2'b00;
  // gpu:586
  always @(posedge clk)
    n8898 <= n8376;
  initial
    n8898 = 1'b1;
  // gpu:586
  always @(posedge clk)
    n8899 <= n8377;
  initial
    n8899 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8900 <= n8378;
  initial
    n8900 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8901 <= n8379;
  initial
    n8901 = 8'b00000000;
  // gpu:586
  always @(posedge clk)
    n8902 <= n8380;
  initial
    n8902 = 2'b00;
  // gpu:586
  always @(posedge clk)
    n8903 <= n8381;
  initial
    n8903 = 2'b00;
  // gpu:586
  always @(posedge clk)
    n8904 <= n8382;
  initial
    n8904 = 16'b0000000000000000;
  // gpu:586
  always @(posedge clk)
    n8905 <= n8383;
  initial
    n8905 = 16'b0000000000000000;
  // gpu:1461
  always @(posedge clk)
    n8906 <= n8781;
  initial
    n8906 = 8'b00000000;
  // gpu:1461
  always @(posedge clk)
    n8907 <= n8782;
  initial
    n8907 = 1'b0;
  // gpu:586
  always @(posedge clk)
    n8908 <= n8384;
  initial
    n8908 = 45'b000000000000000000000000000000000000000000000;
  // gpu:586
  always @(posedge clk)
    n8909 <= n8385;
  initial
    n8909 = 1'b0;
  // gpu:1461
  always @(posedge clk)
    n8910 <= n8783;
  initial
    n8910 = 1'b0;
  // gpu:1461
  always @(posedge clk)
    n8911 <= n8785;
  // gpu:1461
  always @(posedge clk)
    n8912 <= n8786;
  initial
    n8912 = 16'b0000000000000000;
  // gpu:1461
  always @(posedge clk)
    n8913 <= n8787;
  initial
    n8913 = 16'b0000000000000000;
  // gpu:1461
  always @(posedge clk)
    n8914 <= n8788;
  // gpu:1461
  always @(posedge clk)
    n8915 <= n8789;
  initial
    n8915 = 1'b0;
  // gpu:1461
  always @(posedge clk)
    n8916 <= n8790;
  initial
    n8916 = 8'b00000000;
  // gpu:1461
  always @(posedge clk)
    n8917 <= n8791;
  initial
    n8917 = 4'b0000;
  // gpu:497
  always @(posedge clk)
    n8918 <= n6059;
  initial
    n8918 = 26'b00000000000000000000000000;
  // gpu:497
  always @(posedge clk)
    n8919 <= n6061;
  initial
    n8919 = 8'b00000000;
  // gpu:810
  assign n8920 = n6525[3];
  // gpu:810
  assign n8921 = ~n8920;
  // gpu:810
  assign n8922 = n6525[2];
  // gpu:810
  assign n8923 = ~n8922;
  // gpu:810
  assign n8924 = n8921 & n8923;
  // gpu:810
  assign n8925 = n8921 & n8922;
  // gpu:810
  assign n8926 = n8920 & n8923;
  // gpu:810
  assign n8927 = n8920 & n8922;
  // gpu:810
  assign n8928 = n6525[1];
  // gpu:810
  assign n8929 = ~n8928;
  // gpu:810
  assign n8930 = n8924 & n8929;
  // gpu:810
  assign n8931 = n8924 & n8928;
  // gpu:810
  assign n8932 = n8925 & n8929;
  // gpu:810
  assign n8933 = n8925 & n8928;
  // gpu:810
  assign n8934 = n8926 & n8929;
  // gpu:810
  assign n8935 = n8926 & n8928;
  // gpu:810
  assign n8936 = n8927 & n8929;
  // gpu:810
  assign n8937 = n8927 & n8928;
  // gpu:810
  assign n8938 = n6525[0];
  // gpu:810
  assign n8939 = ~n8938;
  // gpu:810
  assign n8940 = n8930 & n8939;
  // gpu:810
  assign n8941 = n8930 & n8938;
  // gpu:810
  assign n8942 = n8931 & n8939;
  // gpu:810
  assign n8943 = n8931 & n8938;
  // gpu:810
  assign n8944 = n8932 & n8939;
  // gpu:810
  assign n8945 = n8932 & n8938;
  // gpu:810
  assign n8946 = n8933 & n8939;
  // gpu:810
  assign n8947 = n8933 & n8938;
  // gpu:810
  assign n8948 = n8934 & n8939;
  // gpu:810
  assign n8949 = n8934 & n8938;
  // gpu:810
  assign n8950 = n8935 & n8939;
  // gpu:810
  assign n8951 = n8935 & n8938;
  // gpu:810
  assign n8952 = n8936 & n8939;
  // gpu:810
  assign n8953 = n8936 & n8938;
  // gpu:810
  assign n8954 = n8937 & n8939;
  // gpu:810
  assign n8955 = n8937 & n8938;
  // gpu:810
  assign n8956 = penindex[3:0];
  // gpu:810
  assign n8957 = n8940 ? n6527 : n8956;
  // gpu:810
  assign n8958 = penindex[7:4];
  // gpu:810
  assign n8959 = n8941 ? n6527 : n8958;
  // gpu:810
  assign n8960 = penindex[11:8];
  // gpu:810
  assign n8961 = n8942 ? n6527 : n8960;
  // gpu:810
  assign n8962 = penindex[15:12];
  // gpu:810
  assign n8963 = n8943 ? n6527 : n8962;
  // gpu:810
  assign n8964 = penindex[19:16];
  // gpu:810
  assign n8965 = n8944 ? n6527 : n8964;
  // gpu:810
  assign n8966 = penindex[23:20];
  // gpu:810
  assign n8967 = n8945 ? n6527 : n8966;
  // gpu:810
  assign n8968 = penindex[27:24];
  // gpu:810
  assign n8969 = n8946 ? n6527 : n8968;
  // gpu:810
  assign n8970 = penindex[31:28];
  // gpu:810
  assign n8971 = n8947 ? n6527 : n8970;
  // gpu:810
  assign n8972 = penindex[35:32];
  // gpu:810
  assign n8973 = n8948 ? n6527 : n8972;
  // gpu:810
  assign n8974 = penindex[39:36];
  // gpu:810
  assign n8975 = n8949 ? n6527 : n8974;
  // gpu:810
  assign n8976 = penindex[43:40];
  // gpu:810
  assign n8977 = n8950 ? n6527 : n8976;
  // gpu:810
  assign n8978 = penindex[47:44];
  // gpu:810
  assign n8979 = n8951 ? n6527 : n8978;
  // gpu:810
  assign n8980 = penindex[51:48];
  // gpu:810
  assign n8981 = n8952 ? n6527 : n8980;
  // gpu:810
  assign n8982 = penindex[55:52];
  // gpu:810
  assign n8983 = n8953 ? n6527 : n8982;
  // gpu:810
  assign n8984 = penindex[59:56];
  // gpu:810
  assign n8985 = n8954 ? n6527 : n8984;
  // gpu:810
  assign n8986 = penindex[63:60];
  // gpu:810
  assign n8987 = n8955 ? n6527 : n8986;
  // gpu:810
  assign n8988 = {n8987, n8985, n8983, n8981, n8979, n8977, n8975, n8973, n8971, n8969, n8967, n8965, n8963, n8961, n8959, n8957};
  // gpu:811
  assign n8989 = n6536[3];
  // gpu:811
  assign n8990 = ~n8989;
  // gpu:811
  assign n8991 = n6536[2];
  // gpu:811
  assign n8992 = ~n8991;
  // gpu:811
  assign n8993 = n8990 & n8992;
  // gpu:811
  assign n8994 = n8990 & n8991;
  // gpu:811
  assign n8995 = n8989 & n8992;
  // gpu:811
  assign n8996 = n8989 & n8991;
  // gpu:811
  assign n8997 = n6536[1];
  // gpu:811
  assign n8998 = ~n8997;
  // gpu:811
  assign n8999 = n8993 & n8998;
  // gpu:811
  assign n9000 = n8993 & n8997;
  // gpu:811
  assign n9001 = n8994 & n8998;
  // gpu:811
  assign n9002 = n8994 & n8997;
  // gpu:811
  assign n9003 = n8995 & n8998;
  // gpu:811
  assign n9004 = n8995 & n8997;
  // gpu:811
  assign n9005 = n8996 & n8998;
  // gpu:811
  assign n9006 = n8996 & n8997;
  // gpu:811
  assign n9007 = n6536[0];
  // gpu:811
  assign n9008 = ~n9007;
  // gpu:811
  assign n9009 = n8999 & n9008;
  // gpu:811
  assign n9010 = n8999 & n9007;
  // gpu:811
  assign n9011 = n9000 & n9008;
  // gpu:811
  assign n9012 = n9000 & n9007;
  // gpu:811
  assign n9013 = n9001 & n9008;
  // gpu:811
  assign n9014 = n9001 & n9007;
  // gpu:811
  assign n9015 = n9002 & n9008;
  // gpu:811
  assign n9016 = n9002 & n9007;
  // gpu:811
  assign n9017 = n9003 & n9008;
  // gpu:811
  assign n9018 = n9003 & n9007;
  // gpu:811
  assign n9019 = n9004 & n9008;
  // gpu:811
  assign n9020 = n9004 & n9007;
  // gpu:811
  assign n9021 = n9005 & n9008;
  // gpu:811
  assign n9022 = n9005 & n9007;
  // gpu:811
  assign n9023 = n9006 & n9008;
  // gpu:811
  assign n9024 = n9006 & n9007;
  // gpu:811
  assign n9025 = n8988[3:0];
  // gpu:811
  assign n9026 = n9009 ? n6538 : n9025;
  // gpu:811
  assign n9027 = n8988[7:4];
  // gpu:811
  assign n9028 = n9010 ? n6538 : n9027;
  // gpu:811
  assign n9029 = n8988[11:8];
  // gpu:811
  assign n9030 = n9011 ? n6538 : n9029;
  // gpu:811
  assign n9031 = n8988[15:12];
  // gpu:811
  assign n9032 = n9012 ? n6538 : n9031;
  // gpu:811
  assign n9033 = n8988[19:16];
  // gpu:811
  assign n9034 = n9013 ? n6538 : n9033;
  // gpu:811
  assign n9035 = n8988[23:20];
  // gpu:811
  assign n9036 = n9014 ? n6538 : n9035;
  // gpu:811
  assign n9037 = n8988[27:24];
  // gpu:811
  assign n9038 = n9015 ? n6538 : n9037;
  // gpu:811
  assign n9039 = n8988[31:28];
  // gpu:811
  assign n9040 = n9016 ? n6538 : n9039;
  // gpu:811
  assign n9041 = n8988[35:32];
  // gpu:811
  assign n9042 = n9017 ? n6538 : n9041;
  // gpu:811
  assign n9043 = n8988[39:36];
  // gpu:811
  assign n9044 = n9018 ? n6538 : n9043;
  // gpu:811
  assign n9045 = n8988[43:40];
  // gpu:811
  assign n9046 = n9019 ? n6538 : n9045;
  // gpu:811
  assign n9047 = n8988[47:44];
  // gpu:811
  assign n9048 = n9020 ? n6538 : n9047;
  // gpu:811
  assign n9049 = n8988[51:48];
  // gpu:811
  assign n9050 = n9021 ? n6538 : n9049;
  // gpu:811
  assign n9051 = n8988[55:52];
  // gpu:811
  assign n9052 = n9022 ? n6538 : n9051;
  // gpu:811
  assign n9053 = n8988[59:56];
  // gpu:811
  assign n9054 = n9023 ? n6538 : n9053;
  // gpu:811
  assign n9055 = n8988[63:60];
  // gpu:811
  assign n9056 = n9024 ? n6538 : n9055;
  // gpu:811
  assign n9057 = {n9056, n9054, n9052, n9050, n9048, n9046, n9044, n9042, n9040, n9038, n9036, n9034, n9032, n9030, n9028, n9026};
  // gpu:1256
  assign n9058 = penindex[n7677 * 4 +: 4]; //(Bmux)
  // gpu:1259
  assign n9059 = penindex[n7691 * 4 +: 4]; //(Bmux)
  // gpu:1306
  assign n9060 = n7857;
  // gpu:1306
  assign n9061 = ~n9060;
  // gpu:1306
  assign n9062 = n7859[0];
  // gpu:1306
  assign n9063 = n9061 ? 1'b1 : n9062;
  // gpu:1306
  assign n9064 = n7859[1];
  // gpu:1306
  assign n9065 = n9060 ? 1'b1 : n9064;
  // gpu:1306
  assign n9066 = {n9065, n9063};
  // gpu:1307
  assign n9067 = n7869;
  // gpu:1307
  assign n9068 = ~n9067;
  // gpu:1307
  assign n9069 = n7871[0];
  // gpu:1307
  assign n9070 = n9068 ? 1'b1 : n9069;
  // gpu:1307
  assign n9071 = n7871[1];
  // gpu:1307
  assign n9072 = n9067 ? 1'b1 : n9071;
  // gpu:1307
  assign n9073 = {n9072, n9070};
  // gpu:1310
  assign n9074 = n7883;
  // gpu:1310
  assign n9075 = ~n9074;
  // gpu:1310
  assign n9076 = n7885[0];
  // gpu:1310
  assign n9077 = n9075 ? 1'b1 : n9076;
  // gpu:1310
  assign n9078 = n7885[1];
  // gpu:1310
  assign n9079 = n9074 ? 1'b1 : n9078;
  // gpu:1310
  assign n9080 = {n9079, n9077};
  // gpu:1314
  assign n9081 = n7905;
  // gpu:1314
  assign n9082 = ~n9081;
  // gpu:1314
  assign n9083 = n7907[0];
  // gpu:1314
  assign n9084 = n9082 ? 1'b1 : n9083;
  // gpu:1314
  assign n9085 = n7907[1];
  // gpu:1314
  assign n9086 = n9081 ? 1'b1 : n9085;
  // gpu:1314
  assign n9087 = {n9086, n9084};
  // gpu:1317
  assign n9088 = n7924;
  // gpu:1317
  assign n9089 = ~n9088;
  // gpu:1317
  assign n9090 = n7926[0];
  // gpu:1317
  assign n9091 = n9089 ? 1'b1 : n9090;
  // gpu:1317
  assign n9092 = n7926[1];
  // gpu:1317
  assign n9093 = n9088 ? 1'b1 : n9092;
  // gpu:1317
  assign n9094 = {n9093, n9091};
  // gpu:1322
  assign n9095 = n7945;
  // gpu:1322
  assign n9096 = ~n9095;
  // gpu:1322
  assign n9097 = n7947[0];
  // gpu:1322
  assign n9098 = n9096 ? 1'b1 : n9097;
  // gpu:1322
  assign n9099 = n7947[1];
  // gpu:1322
  assign n9100 = n9095 ? 1'b1 : n9099;
  // gpu:1322
  assign n9101 = {n9100, n9098};
  // gpu:1325
  assign n9102 = n7961;
  // gpu:1325
  assign n9103 = ~n9102;
  // gpu:1325
  assign n9104 = n7963[0];
  // gpu:1325
  assign n9105 = n9103 ? 1'b1 : n9104;
  // gpu:1325
  assign n9106 = n7963[1];
  // gpu:1325
  assign n9107 = n9102 ? 1'b1 : n9106;
  // gpu:1325
  assign n9108 = {n9107, n9105};
  // gpu:1330
  assign n9109 = n7979;
  // gpu:1330
  assign n9110 = ~n9109;
  // gpu:1330
  assign n9111 = n7981[0];
  // gpu:1330
  assign n9112 = n9110 ? 1'b1 : n9111;
  // gpu:1330
  assign n9113 = n7981[1];
  // gpu:1330
  assign n9114 = n9109 ? 1'b1 : n9113;
  // gpu:1330
  assign n9115 = {n9114, n9112};
  // gpu:1333
  assign n9116 = n7995;
  // gpu:1333
  assign n9117 = ~n9116;
  // gpu:1333
  assign n9118 = n7997[0];
  // gpu:1333
  assign n9119 = n9117 ? 1'b1 : n9118;
  // gpu:1333
  assign n9120 = n7997[1];
  // gpu:1333
  assign n9121 = n9116 ? 1'b1 : n9120;
  // gpu:1333
  assign n9122 = {n9121, n9119};
  // gpu:1338
  assign n9123 = n8013;
  // gpu:1338
  assign n9124 = ~n9123;
  // gpu:1338
  assign n9125 = n8015[0];
  // gpu:1338
  assign n9126 = n9124 ? 1'b1 : n9125;
  // gpu:1338
  assign n9127 = n8015[1];
  // gpu:1338
  assign n9128 = n9123 ? 1'b1 : n9127;
  // gpu:1338
  assign n9129 = {n9128, n9126};
  // gpu:1343
  assign n9130 = n8031;
  // gpu:1343
  assign n9131 = ~n9130;
  // gpu:1343
  assign n9132 = n8033[0];
  // gpu:1343
  assign n9133 = n9131 ? 1'b1 : n9132;
  // gpu:1343
  assign n9134 = n8033[1];
  // gpu:1343
  assign n9135 = n9130 ? 1'b1 : n9134;
  // gpu:1343
  assign n9136 = {n9135, n9133};
  // gpu:1347
  assign n9137 = n8050;
  // gpu:1347
  assign n9138 = ~n9137;
  // gpu:1347
  assign n9139 = n8052[0];
  // gpu:1347
  assign n9140 = n9138 ? 1'b1 : n9139;
  // gpu:1347
  assign n9141 = n8052[1];
  // gpu:1347
  assign n9142 = n9137 ? 1'b1 : n9141;
  // gpu:1347
  assign n9143 = {n9142, n9140};
  // gpu:1352
  assign n9144 = n8068;
  // gpu:1352
  assign n9145 = ~n9144;
  // gpu:1352
  assign n9146 = n8070[0];
  // gpu:1352
  assign n9147 = n9145 ? 1'b1 : n9146;
  // gpu:1352
  assign n9148 = n8070[1];
  // gpu:1352
  assign n9149 = n9144 ? 1'b1 : n9148;
  // gpu:1352
  assign n9150 = {n9149, n9147};
  // gpu:1355
  assign n9151 = n8087;
  // gpu:1355
  assign n9152 = ~n9151;
  // gpu:1355
  assign n9153 = n8089[0];
  // gpu:1355
  assign n9154 = n9152 ? 1'b1 : n9153;
  // gpu:1355
  assign n9155 = n8089[1];
  // gpu:1355
  assign n9156 = n9151 ? 1'b1 : n9155;
  // gpu:1355
  assign n9157 = {n9156, n9154};
endmodule
