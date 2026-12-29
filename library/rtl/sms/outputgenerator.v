// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module outputgenerator_Brtl
  (input  clk,
   input  reset,
   input  clkena,
   input  [4:0] slot,
   input  [1:0] stage,
   input  rhythm,
   input  [13:0] opout,
   input  [3:0] faddr,
   output \fdata[sign] ,
   output [8:0] \fdata[value] ,
   input  [4:0] maddr,
   output \mdata[sign] ,
   output [8:0] \mdata[value] ,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire n12648;
  wire [8:0] n12649;
  wire n12651;
  wire [8:0] n12652;
  wire fb_wr;
  wire mo_wr;
  wire [3:0] fb_addr;
  wire [4:0] mo_addr;
  wire [9:0] li_data;
  wire [9:0] fb_wdata;
  wire [9:0] mo_wdata;
  wire [9:0] mo_rdata;
  wire [31:0] ss_local_data;
  wire [31:0] ss_fmem_data;
  wire ss_fmem_ready;
  wire [31:0] ss_mmem_data;
  wire ss_mmem_ready;
  wire [9:0] fmem_n12656;
  wire [31:0] fmem_n12657;
  wire fmem_n12658;
  wire \fmem.rdata[sign] ;
  wire [8:0] \fmem.rdata[value] ;
  wire n12659;
  wire [8:0] n12660;
  wire [9:0] n12661;
  wire [9:0] mmem_n12668;
  wire [9:0] mmem_n12669;
  wire [31:0] mmem_n12670;
  wire mmem_n12671;
  wire \mmem.rdata[sign] ;
  wire [8:0] \mmem.rdata[value] ;
  wire \mmem.rdata2[sign] ;
  wire [8:0] \mmem.rdata2[value] ;
  wire n12672;
  wire [8:0] n12673;
  wire [9:0] n12674;
  wire [9:0] n12676;
  wire [9:0] ltbl_n12684;
  wire \ltbl.data[sign] ;
  wire [8:0] \ltbl.data[value] ;
  wire [9:0] n12685;
  wire n12698;
  wire n12699;
  wire n12706;
  wire [8:0] n12707;
  wire [9:0] n12708;
  wire n12714;
  wire [8:0] n12715;
  wire [9:0] n12716;
  wire [31:0] n12717;
  wire n12719;
  reg n12721;
  reg n12723;
  reg [3:0] n12725;
  reg [4:0] n12727;
  reg [9:0] n12729;
  reg [9:0] n12731;
  wire [30:0] n12732;
  wire [30:0] n12734;
  wire [31:0] n12735;
  wire n12736;
  wire n12737;
  wire [3:0] n12738;
  wire [4:0] n12740;
  wire n12747;
  wire [8:0] n12748;
  wire [9:0] n12749;
  wire n12756;
  wire [8:0] n12757;
  wire [9:0] n12758;
  wire n12760;
  reg n12761;
  reg n12762;
  reg [3:0] n12763;
  reg [4:0] n12764;
  reg [9:0] n12765;
  reg [9:0] n12766;
  wire n12773;
  wire n12774;
  wire [3:0] n12775;
  wire [4:0] n12776;
  wire [9:0] n12777;
  wire [9:0] n12778;
  wire n12785;
  wire n12786;
  wire n12787;
  wire n12788;
  wire n12789;
  wire n12790;
  wire [30:0] n12798;
  localparam [31:0] n12799 = 32'b00000000000000000000000000000000;
  wire n12800;
  wire [31:0] n12801;
  wire n12802;
  wire n12804;
  wire n12806;
  wire n12808;
  wire n12810;
  wire n12811;
  wire n12812;
  wire [31:0] n12813;
  wire [31:0] n12815;
  wire [3:0] n12816;
  wire n12824;
  wire n12825;
  wire [8:0] n12826;
  wire [10:0] n12828;
  wire [8:0] n12829;
  wire [10:0] n12831;
  wire [10:0] n12832;
  wire [10:0] n12835;
  wire [10:0] n12836;
  wire n12838;
  wire n12839;
  wire [8:0] n12840;
  wire [10:0] n12842;
  wire [8:0] n12843;
  wire [10:0] n12845;
  wire [10:0] n12846;
  wire [10:0] n12849;
  wire [10:0] n12850;
  wire [10:0] n12852;
  wire n12853;
  wire n12854;
  wire [8:0] n12855;
  wire [9:0] n12857;
  wire [10:0] n12860;
  wire [10:0] n12861;
  wire [8:0] n12862;
  wire [9:0] n12864;
  wire [9:0] n12865;
  wire n12868;
  wire [3:0] n12869;
  wire [9:0] n12870;
  wire n12871;
  wire n12873;
  wire n12874;
  wire n12875;
  wire [9:0] n12876;
  wire n12877;
  wire n12878;
  wire [3:0] n12879;
  wire [9:0] n12880;
  wire [9:0] n12881;
  wire n12882;
  wire n12883;
  wire [3:0] n12884;
  wire [9:0] n12885;
  wire [9:0] n12886;
  wire n12888;
  wire n12890;
  wire [3:0] n12891;
  wire [9:0] n12892;
  wire [9:0] n12893;
  wire n12894;
  wire n12895;
  wire [3:0] n12896;
  wire [4:0] n12897;
  wire [9:0] n12898;
  wire [9:0] n12899;
  wire n12900;
  wire n12901;
  wire n12902;
  wire n12903;
  wire n12904;
  wire n12905;
  wire [31:0] n12939;
  wire [31:0] n12940;
  wire n12942;
  wire n12943;
  reg n12944;
  reg n12945;
  wire n12946;
  wire [3:0] n12947;
  reg [3:0] n12948;
  wire n12949;
  wire [4:0] n12950;
  reg [4:0] n12951;
  wire n12952;
  wire [9:0] n12953;
  reg [9:0] n12954;
  wire n12955;
  wire [9:0] n12956;
  reg [9:0] n12957;
  reg [31:0] n12958;
  assign \fdata[sign]  = n12648; //(module output)
  assign \fdata[value]  = n12649; //(module output)
  assign \mdata[sign]  = n12651; //(module output)
  assign \mdata[value]  = n12652; //(module output)
  assign ss_rdata = n12940; //(module output)
  assign ss_initialized = n12943; //(module output)
  // upstream/rtl/VM2413/outputgenerator:37
  assign n12648 = fmem_n12656[0]; // extract
  // upstream/rtl/VM2413/outputgenerator:37
  assign n12649 = fmem_n12656[9:1]; // extract
  // upstream/rtl/VM2413/outputgenerator:37
  assign n12651 = mmem_n12669[0]; // extract
  // upstream/rtl/VM2413/outputgenerator:37
  assign n12652 = mmem_n12669[9:1]; // extract
  // upstream/rtl/VM2413/outputgenerator:147
  assign fb_wr = n12944; // (signal)
  // upstream/rtl/VM2413/outputgenerator:147
  assign mo_wr = n12945; // (signal)
  // upstream/rtl/VM2413/outputgenerator:148
  assign fb_addr = n12948; // (signal)
  // upstream/rtl/VM2413/outputgenerator:149
  assign mo_addr = n12951; // (signal)
  // upstream/rtl/VM2413/outputgenerator:150
  assign li_data = ltbl_n12684; // (signal)
  // upstream/rtl/VM2413/outputgenerator:150
  assign fb_wdata = n12954; // (signal)
  // upstream/rtl/VM2413/outputgenerator:150
  assign mo_wdata = n12957; // (signal)
  // upstream/rtl/VM2413/outputgenerator:150
  assign mo_rdata = mmem_n12668; // (signal)
  // upstream/rtl/VM2413/outputgenerator:151
  assign ss_local_data = n12958;
  initial
    n12958 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/outputgenerator:152
  assign ss_fmem_data = fmem_n12657; // (signal)
  // upstream/rtl/VM2413/outputgenerator:153
  assign ss_fmem_ready = fmem_n12658; // (signal)
  // upstream/rtl/VM2413/outputgenerator:154
  assign ss_mmem_data = mmem_n12670; // (signal)
  // upstream/rtl/VM2413/outputgenerator:155
  assign ss_mmem_ready = mmem_n12671; // (signal)
  // upstream/rtl/VM2413/outputgenerator:166
  assign fmem_n12656 = n12661; // (signal)
  // upstream/rtl/VM2413/outputgenerator:159
  feedbackmemory_Brtl fmem (
    .clk(clk),
    .reset(reset),
    .wr(fb_wr),
    .waddr(fb_addr),
    .\wdata[sign] (n12659),
    .\wdata[value] (n12660),
    .raddr(faddr),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .\rdata[sign] (\fmem.rdata[sign] ),
    .\rdata[value] (\fmem.rdata[value] ),
    .ss_rdata(fmem_n12657),
    .ss_initialized(fmem_n12658));
  // upstream/rtl/VM2413/outputgenerator:159
  assign n12659 = fb_wdata[0]; // extract
  // upstream/rtl/VM2413/outputgenerator:159
  assign n12660 = fb_wdata[9:1]; // extract
  // upstream/rtl/VM2413/outputgenerator:159
  assign n12661 = {\fmem.rdata[value] , \fmem.rdata[sign] };
  // upstream/rtl/VM2413/outputgenerator:176
  assign mmem_n12668 = n12674; // (signal)
  // upstream/rtl/VM2413/outputgenerator:178
  assign mmem_n12669 = n12676; // (signal)
  // upstream/rtl/VM2413/outputgenerator:170
  outputmemory_Brtl mmem (
    .clk(clk),
    .reset(reset),
    .wr(mo_wr),
    .addr(mo_addr),
    .\wdata[sign] (n12672),
    .\wdata[value] (n12673),
    .addr2(maddr),
    .ss_hold(ss_hold),
    .ss_addr(ss_addr),
    .ss_read(ss_read),
    .ss_write(ss_write),
    .ss_wdata(ss_wdata),
    .\rdata[sign] (\mmem.rdata[sign] ),
    .\rdata[value] (\mmem.rdata[value] ),
    .\rdata2[sign] (\mmem.rdata2[sign] ),
    .\rdata2[value] (\mmem.rdata2[value] ),
    .ss_rdata(mmem_n12670),
    .ss_initialized(mmem_n12671));
  // upstream/rtl/VM2413/outputgenerator:170
  assign n12672 = mo_wdata[0]; // extract
  // upstream/rtl/VM2413/outputgenerator:170
  assign n12673 = mo_wdata[9:1]; // extract
  // upstream/rtl/VM2413/outputgenerator:170
  assign n12674 = {\mmem.rdata[value] , \mmem.rdata[sign] };
  // upstream/rtl/VM2413/outputgenerator:170
  assign n12676 = {\mmem.rdata2[value] , \mmem.rdata2[sign] };
  // upstream/rtl/VM2413/outputgenerator:186
  assign ltbl_n12684 = n12685; // (signal)
  // upstream/rtl/VM2413/outputgenerator:182
  lineartable_Brtl ltbl (
    .clk(clk),
    .reset(reset),
    .addr(opout),
    .\data[sign] (\ltbl.data[sign] ),
    .\data[value] (\ltbl.data[value] ));
  // upstream/rtl/VM2413/outputgenerator:182
  assign n12685 = {\ltbl.data[value] , \ltbl.data[sign] };
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12698 = ss_read | ss_write;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12699 = n12698 & ss_hold;
  // upstream/rtl/VM2413/vm2413:195
  assign n12706 = fb_wdata[0]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n12707 = fb_wdata[9:1]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n12708 = {n12706, n12707};
  // upstream/rtl/VM2413/vm2413:195
  assign n12714 = mo_wdata[0]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n12715 = mo_wdata[9:1]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n12716 = {n12714, n12715};
  // upstream/rtl/VM2413/outputgenerator:218
  assign n12717 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/outputgenerator:219
  assign n12719 = n12717 == 32'b00000000000000000000000001001111;
  // upstream/rtl/VM2413/outputgenerator:218
  always @*
    case (n12719)
      1'b1: n12721 = fb_wr;
      default: n12721 = 1'b0;
    endcase
  // upstream/rtl/VM2413/outputgenerator:218
  always @*
    case (n12719)
      1'b1: n12723 = mo_wr;
      default: n12723 = 1'b0;
    endcase
  // upstream/rtl/VM2413/outputgenerator:218
  always @*
    case (n12719)
      1'b1: n12725 = fb_addr;
      default: n12725 = 4'b0000;
    endcase
  // upstream/rtl/VM2413/outputgenerator:218
  always @*
    case (n12719)
      1'b1: n12727 = mo_addr;
      default: n12727 = 5'b00000;
    endcase
  // upstream/rtl/VM2413/outputgenerator:218
  always @*
    case (n12719)
      1'b1: n12729 = n12708;
      default: n12729 = 10'b0000000000;
    endcase
  // upstream/rtl/VM2413/outputgenerator:218
  always @*
    case (n12719)
      1'b1: n12731 = n12716;
      default: n12731 = 10'b0000000000;
    endcase
  // upstream/rtl/VM2413/outputgenerator:217
  assign n12732 = {n12731, n12729, n12727, n12725, n12723, n12721};
  // upstream/rtl/VM2413/outputgenerator:217
  assign n12734 = ss_read ? n12732 : 31'b0000000000000000000000000000000;
  // upstream/rtl/VM2413/outputgenerator:229
  assign n12735 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/outputgenerator:231
  assign n12736 = ss_wdata[0]; // extract
  // upstream/rtl/VM2413/outputgenerator:233
  assign n12737 = ss_wdata[1]; // extract
  // upstream/rtl/VM2413/outputgenerator:235
  assign n12738 = ss_wdata[5:2]; // extract
  // upstream/rtl/VM2413/outputgenerator:237
  assign n12740 = ss_wdata[10:6]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n12747 = ss_wdata[20]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n12748 = ss_wdata[19:11]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n12749 = {n12748, n12747};
  // upstream/rtl/VM2413/vm2413:200
  assign n12756 = ss_wdata[30]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n12757 = ss_wdata[29:21]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n12758 = {n12757, n12756};
  // upstream/rtl/VM2413/outputgenerator:230
  assign n12760 = n12735 == 32'b00000000000000000000000001001111;
  // upstream/rtl/VM2413/outputgenerator:229
  always @*
    case (n12760)
      1'b1: n12761 = n12736;
      default: n12761 = fb_wr;
    endcase
  // upstream/rtl/VM2413/outputgenerator:229
  always @*
    case (n12760)
      1'b1: n12762 = n12737;
      default: n12762 = mo_wr;
    endcase
  // upstream/rtl/VM2413/outputgenerator:229
  always @*
    case (n12760)
      1'b1: n12763 = n12738;
      default: n12763 = fb_addr;
    endcase
  // upstream/rtl/VM2413/outputgenerator:229
  always @*
    case (n12760)
      1'b1: n12764 = n12740;
      default: n12764 = mo_addr;
    endcase
  // upstream/rtl/VM2413/outputgenerator:229
  always @*
    case (n12760)
      1'b1: n12765 = n12749;
      default: n12765 = fb_wdata;
    endcase
  // upstream/rtl/VM2413/outputgenerator:229
  always @*
    case (n12760)
      1'b1: n12766 = n12758;
      default: n12766 = mo_wdata;
    endcase
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12773 = n12785 ? n12761 : fb_wr;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12774 = n12786 ? n12762 : mo_wr;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12775 = n12787 ? n12763 : fb_addr;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12776 = n12788 ? n12764 : mo_addr;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12777 = n12789 ? n12765 : fb_wdata;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12778 = n12790 ? n12766 : mo_wdata;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12785 = ss_write & n12699;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12786 = ss_write & n12699;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12787 = ss_write & n12699;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12788 = ss_write & n12699;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12789 = ss_write & n12699;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12790 = ss_write & n12699;
  // upstream/rtl/VM2413/outputgenerator:209
  assign n12798 = n12699 ? n12734 : 31'b0000000000000000000000000000000;
  // upstream/rtl/VM2413/outputgenerator:198
  assign n12800 = n12799[31]; // extract
  // upstream/rtl/VM2413/outputgenerator:198
  assign n12801 = {n12800, n12798};
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12802 = ~ss_hold;
  // upstream/rtl/VM2413/outputgenerator:253
  assign n12804 = stage == 2'b00;
  // upstream/rtl/VM2413/outputgenerator:257
  assign n12806 = stage == 2'b01;
  // upstream/rtl/VM2413/outputgenerator:259
  assign n12808 = stage == 2'b10;
  // upstream/rtl/VM2413/outputgenerator:261
  assign n12810 = stage == 2'b11;
  // upstream/rtl/VM2413/outputgenerator:263
  assign n12811 = slot[0]; // extract
  // upstream/rtl/VM2413/outputgenerator:263
  assign n12812 = ~n12811;
  // upstream/rtl/VM2413/outputgenerator:265
  assign n12813 = {27'b0, slot};  // uext
  // upstream/rtl/VM2413/outputgenerator:265
  assign n12815 = $signed(n12813) / $signed(32'b00000000000000000000000000000010); // sdiv
  // upstream/rtl/VM2413/outputgenerator:265
  assign n12816 = n12815[3:0];  // trunc
  // upstream/rtl/VM2413/outputgenerator:124
  assign n12824 = mo_rdata[0]; // extract
  // upstream/rtl/VM2413/outputgenerator:124
  assign n12825 = ~n12824;
  // upstream/rtl/VM2413/outputgenerator:125
  assign n12826 = mo_rdata[9:1]; // extract
  // upstream/rtl/VM2413/outputgenerator:125
  assign n12828 = {2'b00, n12826};
  // upstream/rtl/VM2413/outputgenerator:127
  assign n12829 = mo_rdata[9:1]; // extract
  // upstream/rtl/VM2413/outputgenerator:127
  assign n12831 = {2'b00, n12829};
  // upstream/rtl/VM2413/outputgenerator:127
  assign n12832 = ~n12831;
  // upstream/rtl/VM2413/outputgenerator:127
  assign n12835 = n12832 + 11'b00000000001;
  // upstream/rtl/VM2413/outputgenerator:124
  assign n12836 = n12825 ? n12828 : n12835;
  // upstream/rtl/VM2413/outputgenerator:129
  assign n12838 = li_data[0]; // extract
  // upstream/rtl/VM2413/outputgenerator:129
  assign n12839 = ~n12838;
  // upstream/rtl/VM2413/outputgenerator:130
  assign n12840 = li_data[9:1]; // extract
  // upstream/rtl/VM2413/outputgenerator:130
  assign n12842 = {2'b00, n12840};
  // upstream/rtl/VM2413/outputgenerator:132
  assign n12843 = li_data[9:1]; // extract
  // upstream/rtl/VM2413/outputgenerator:132
  assign n12845 = {2'b00, n12843};
  // upstream/rtl/VM2413/outputgenerator:132
  assign n12846 = ~n12845;
  // upstream/rtl/VM2413/outputgenerator:132
  assign n12849 = n12846 + 11'b00000000001;
  // upstream/rtl/VM2413/outputgenerator:129
  assign n12850 = n12839 ? n12842 : n12849;
  // upstream/rtl/VM2413/outputgenerator:135
  assign n12852 = n12836 + n12850;
  // upstream/rtl/VM2413/outputgenerator:138
  assign n12853 = n12852[10]; // extract
  // upstream/rtl/VM2413/outputgenerator:138
  assign n12854 = ~n12853;
  // upstream/rtl/VM2413/outputgenerator:139
  assign n12855 = n12852[9:1]; // extract
  // upstream/rtl/VM2413/outputgenerator:139
  assign n12857 = {n12855, 1'b0};
  // upstream/rtl/VM2413/outputgenerator:141
  assign n12860 = n12852 - 11'b00000000001;
  // upstream/rtl/VM2413/outputgenerator:141
  assign n12861 = ~n12860;
  // upstream/rtl/VM2413/outputgenerator:142
  assign n12862 = n12861[9:1]; // extract
  // upstream/rtl/VM2413/outputgenerator:142
  assign n12864 = {n12862, 1'b1};
  // upstream/rtl/VM2413/outputgenerator:138
  assign n12865 = n12854 ? n12857 : n12864;
  // upstream/rtl/VM2413/outputgenerator:261
  assign n12868 = n12871 ? 1'b1 : n12773;
  // upstream/rtl/VM2413/outputgenerator:261
  assign n12869 = n12874 ? n12816 : n12775;
  // upstream/rtl/VM2413/outputgenerator:261
  assign n12870 = n12875 ? n12865 : n12777;
  // upstream/rtl/VM2413/outputgenerator:261
  assign n12871 = n12812 & n12810;
  // upstream/rtl/VM2413/outputgenerator:261
  assign n12873 = n12810 ? 1'b1 : n12774;
  // upstream/rtl/VM2413/outputgenerator:261
  assign n12874 = n12812 & n12810;
  // upstream/rtl/VM2413/outputgenerator:261
  assign n12875 = n12812 & n12810;
  // upstream/rtl/VM2413/outputgenerator:261
  assign n12876 = n12810 ? li_data : n12778;
  // upstream/rtl/VM2413/outputgenerator:259
  assign n12877 = n12808 ? n12773 : n12868;
  // upstream/rtl/VM2413/outputgenerator:259
  assign n12878 = n12808 ? n12774 : n12873;
  // upstream/rtl/VM2413/outputgenerator:259
  assign n12879 = n12808 ? n12775 : n12869;
  // upstream/rtl/VM2413/outputgenerator:259
  assign n12880 = n12808 ? n12777 : n12870;
  // upstream/rtl/VM2413/outputgenerator:259
  assign n12881 = n12808 ? n12778 : n12876;
  // upstream/rtl/VM2413/outputgenerator:257
  assign n12882 = n12806 ? n12773 : n12877;
  // upstream/rtl/VM2413/outputgenerator:257
  assign n12883 = n12806 ? n12774 : n12878;
  // upstream/rtl/VM2413/outputgenerator:257
  assign n12884 = n12806 ? n12775 : n12879;
  // upstream/rtl/VM2413/outputgenerator:257
  assign n12885 = n12806 ? n12777 : n12880;
  // upstream/rtl/VM2413/outputgenerator:257
  assign n12886 = n12806 ? n12778 : n12881;
  // upstream/rtl/VM2413/outputgenerator:253
  assign n12888 = n12804 ? 1'b0 : n12882;
  // upstream/rtl/VM2413/outputgenerator:253
  assign n12890 = n12804 ? 1'b0 : n12883;
  // upstream/rtl/VM2413/outputgenerator:253
  assign n12891 = n12804 ? n12775 : n12884;
  // upstream/rtl/VM2413/outputgenerator:253
  assign n12892 = n12804 ? n12777 : n12885;
  // upstream/rtl/VM2413/outputgenerator:253
  assign n12893 = n12804 ? n12778 : n12886;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12894 = n12900 ? n12888 : n12773;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12895 = n12901 ? n12890 : n12774;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12896 = n12902 ? n12891 : n12775;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12897 = n12903 ? slot : n12776;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12898 = n12904 ? n12892 : n12777;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12899 = n12905 ? n12893 : n12778;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12900 = clkena & n12802;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12901 = clkena & n12802;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12902 = clkena & n12802;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12903 = clkena & n12802;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12904 = clkena & n12802;
  // upstream/rtl/VM2413/outputgenerator:248
  assign n12905 = clkena & n12802;
  // upstream/rtl/VM2413/outputgenerator:281
  assign n12939 = ss_local_data | ss_fmem_data;
  // upstream/rtl/VM2413/outputgenerator:281
  assign n12940 = n12939 | ss_mmem_data;
  // upstream/rtl/VM2413/outputgenerator:282
  assign n12942 = 1'b1 & ss_fmem_ready;
  // upstream/rtl/VM2413/outputgenerator:282
  assign n12943 = n12942 & ss_mmem_ready;
  // upstream/rtl/VM2413/outputgenerator:206
  always @(posedge clk or posedge reset)
    if (reset)
      n12944 <= 1'b0;
    else
      n12944 <= n12894;
  // upstream/rtl/VM2413/outputgenerator:206
  always @(posedge clk or posedge reset)
    if (reset)
      n12945 <= 1'b0;
    else
      n12945 <= n12895;
  // upstream/rtl/VM2413/outputgenerator:148
  assign n12946 = ~reset;
  // upstream/rtl/VM2413/outputgenerator:206
  assign n12947 = n12946 ? n12896 : fb_addr;
  // upstream/rtl/VM2413/outputgenerator:206
  always @(posedge clk)
    n12948 <= n12947;
  // upstream/rtl/VM2413/outputgenerator:149
  assign n12949 = ~reset;
  // upstream/rtl/VM2413/outputgenerator:206
  assign n12950 = n12949 ? n12897 : mo_addr;
  // upstream/rtl/VM2413/outputgenerator:206
  always @(posedge clk)
    n12951 <= n12950;
  // upstream/rtl/VM2413/outputgenerator:150
  assign n12952 = ~reset;
  // upstream/rtl/VM2413/outputgenerator:206
  assign n12953 = n12952 ? n12898 : fb_wdata;
  // upstream/rtl/VM2413/outputgenerator:206
  always @(posedge clk)
    n12954 <= n12953;
  // upstream/rtl/VM2413/outputgenerator:150
  assign n12955 = ~reset;
  // upstream/rtl/VM2413/outputgenerator:206
  assign n12956 = n12955 ? n12899 : mo_wdata;
  // upstream/rtl/VM2413/outputgenerator:206
  always @(posedge clk)
    n12957 <= n12956;
  // upstream/rtl/VM2413/outputgenerator:206
  always @(posedge clk or posedge reset)
    if (reset)
      n12958 <= 32'b00000000000000000000000000000000;
    else
      n12958 <= n12801;
endmodule
