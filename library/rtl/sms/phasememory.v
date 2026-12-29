// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module phasememory_Brtl
  (input  clk,
   input  reset,
   input  [4:0] slot,
   input  memwr,
   output [17:0] memout,
   input  [17:0] memin,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [323:0] phase_array;
  wire [31:0] ss_local_data;
  wire ss_mem_active;
  wire [4:0] ss_mem_index;
  wire ss_mem_ready;
  wire [17:0] ss_mem_vector;
  wire [4:0] n23680_init_slot;
  wire [31:0] n23684;
  wire n23686;
  wire n23689;
  wire n23691;
  wire [31:0] n23692;
  wire n23694;
  wire [4:0] n23696;
  wire [31:0] n23700;
  wire [31:0] n23702;
  wire [4:0] n23703;
  wire [4:0] n23706;
  wire [323:0] n23709;
  wire [323:0] n23710;
  wire n23712;
  wire [4:0] n23714;
  wire [17:0] n23716;
  wire [323:0] n23718;
  wire [323:0] n23719;
  wire n23720;
  wire [4:0] n23722;
  wire [4:0] n23727;
  wire [17:0] n23730;
  wire [31:0] n23743;
  wire n23745;
  wire n23746;
  wire [31:0] n23747;
  wire n23749;
  wire n23750;
  wire n23751;
  wire [31:0] n23753;
  wire [31:0] n23755;
  wire [4:0] n23756;
  wire [31:0] n23757;
  wire n23759;
  wire [31:0] n23760;
  wire n23762;
  wire n23763;
  wire [4:0] n23764;
  wire [31:0] n23767;
  wire [31:0] n23768;
  wire n23770;
  wire [17:0] n23771;
  reg [17:0] n23772;
  wire n23773;
  wire [323:0] n23774;
  reg [323:0] n23775;
  reg n23776;
  wire [4:0] n23777;
  reg [4:0] n23778;
  wire n23779;
  wire n23780;
  wire n23781;
  wire n23782;
  wire n23783;
  wire n23784;
  wire n23785;
  wire n23786;
  wire n23787;
  wire n23788;
  wire n23789;
  wire n23790;
  wire n23791;
  wire n23792;
  wire n23793;
  wire n23794;
  wire n23795;
  wire n23796;
  wire n23797;
  wire n23798;
  wire n23799;
  wire n23800;
  wire n23801;
  wire n23802;
  wire n23803;
  wire n23804;
  wire n23805;
  wire n23806;
  wire n23807;
  wire n23808;
  wire n23809;
  wire n23810;
  wire n23811;
  wire n23812;
  wire n23813;
  wire n23814;
  wire n23815;
  wire n23816;
  wire n23817;
  wire n23818;
  wire n23819;
  wire n23820;
  wire n23821;
  wire n23822;
  wire n23823;
  wire [17:0] n23824;
  wire [17:0] n23825;
  wire [17:0] n23826;
  wire [17:0] n23827;
  wire [17:0] n23828;
  wire [17:0] n23829;
  wire [17:0] n23830;
  wire [17:0] n23831;
  wire [17:0] n23832;
  wire [17:0] n23833;
  wire [17:0] n23834;
  wire [17:0] n23835;
  wire [17:0] n23836;
  wire [17:0] n23837;
  wire [17:0] n23838;
  wire [17:0] n23839;
  wire [17:0] n23840;
  wire [17:0] n23841;
  wire [17:0] n23842;
  wire [17:0] n23843;
  wire [17:0] n23844;
  wire [17:0] n23845;
  wire [17:0] n23846;
  wire [17:0] n23847;
  wire [17:0] n23848;
  wire [17:0] n23849;
  wire [17:0] n23850;
  wire [17:0] n23851;
  wire [17:0] n23852;
  wire [17:0] n23853;
  wire [17:0] n23854;
  wire [17:0] n23855;
  wire [17:0] n23856;
  wire [17:0] n23857;
  wire [17:0] n23858;
  wire [17:0] n23859;
  wire [323:0] n23860;
  wire n23861;
  wire n23862;
  wire n23863;
  wire n23864;
  wire n23865;
  wire n23866;
  wire n23867;
  wire n23868;
  wire n23869;
  wire n23870;
  wire n23871;
  wire n23872;
  wire n23873;
  wire n23874;
  wire n23875;
  wire n23876;
  wire n23877;
  wire n23878;
  wire n23879;
  wire n23880;
  wire n23881;
  wire n23882;
  wire n23883;
  wire n23884;
  wire n23885;
  wire n23886;
  wire n23887;
  wire n23888;
  wire n23889;
  wire n23890;
  wire n23891;
  wire n23892;
  wire n23893;
  wire n23894;
  wire n23895;
  wire n23896;
  wire n23897;
  wire n23898;
  wire n23899;
  wire n23900;
  wire n23901;
  wire n23902;
  wire n23903;
  wire n23904;
  wire n23905;
  wire [17:0] n23906;
  wire [17:0] n23907;
  wire [17:0] n23908;
  wire [17:0] n23909;
  wire [17:0] n23910;
  wire [17:0] n23911;
  wire [17:0] n23912;
  wire [17:0] n23913;
  wire [17:0] n23914;
  wire [17:0] n23915;
  wire [17:0] n23916;
  wire [17:0] n23917;
  wire [17:0] n23918;
  wire [17:0] n23919;
  wire [17:0] n23920;
  wire [17:0] n23921;
  wire [17:0] n23922;
  wire [17:0] n23923;
  wire [17:0] n23924;
  wire [17:0] n23925;
  wire [17:0] n23926;
  wire [17:0] n23927;
  wire [17:0] n23928;
  wire [17:0] n23929;
  wire [17:0] n23930;
  wire [17:0] n23931;
  wire [17:0] n23932;
  wire [17:0] n23933;
  wire [17:0] n23934;
  wire [17:0] n23935;
  wire [17:0] n23936;
  wire [17:0] n23937;
  wire [17:0] n23938;
  wire [17:0] n23939;
  wire [17:0] n23940;
  wire [17:0] n23941;
  wire [323:0] n23942;
  wire n23943;
  wire n23944;
  wire n23945;
  wire n23946;
  wire n23947;
  wire n23948;
  wire n23949;
  wire n23950;
  wire n23951;
  wire n23952;
  wire n23953;
  wire n23954;
  wire n23955;
  wire n23956;
  wire n23957;
  wire n23958;
  wire n23959;
  wire n23960;
  wire n23961;
  wire n23962;
  wire n23963;
  wire n23964;
  wire n23965;
  wire n23966;
  wire n23967;
  wire n23968;
  wire n23969;
  wire n23970;
  wire n23971;
  wire n23972;
  wire n23973;
  wire n23974;
  wire n23975;
  wire n23976;
  wire n23977;
  wire n23978;
  wire n23979;
  wire n23980;
  wire n23981;
  wire n23982;
  wire n23983;
  wire n23984;
  wire n23985;
  wire n23986;
  wire n23987;
  wire [17:0] n23988;
  wire [17:0] n23989;
  wire [17:0] n23990;
  wire [17:0] n23991;
  wire [17:0] n23992;
  wire [17:0] n23993;
  wire [17:0] n23994;
  wire [17:0] n23995;
  wire [17:0] n23996;
  wire [17:0] n23997;
  wire [17:0] n23998;
  wire [17:0] n23999;
  wire [17:0] n24000;
  wire [17:0] n24001;
  wire [17:0] n24002;
  wire [17:0] n24003;
  wire [17:0] n24004;
  wire [17:0] n24005;
  wire [17:0] n24006;
  wire [17:0] n24007;
  wire [17:0] n24008;
  wire [17:0] n24009;
  wire [17:0] n24010;
  wire [17:0] n24011;
  wire [17:0] n24012;
  wire [17:0] n24013;
  wire [17:0] n24014;
  wire [17:0] n24015;
  wire [17:0] n24016;
  wire [17:0] n24017;
  wire [17:0] n24018;
  wire [17:0] n24019;
  wire [17:0] n24020;
  wire [17:0] n24021;
  wire [17:0] n24022;
  wire [17:0] n24023;
  wire [323:0] n24024;
  wire [575:0] n24026;
  wire [17:0] n24027;
  wire [575:0] n24029;
  wire [17:0] n24030;
  assign memout = n23772; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = ss_mem_ready; //(module output)
  // upstream/rtl/VM2413/phasememory:60
  assign phase_array = n23775; // (signal)
  // upstream/rtl/VM2413/phasememory:63
  assign ss_local_data = n23768;
  // upstream/rtl/VM2413/phasememory:64
  assign ss_mem_active = n23751; // (signal)
  // upstream/rtl/VM2413/phasememory:65
  assign ss_mem_index = n23764; // (signal)
  // upstream/rtl/VM2413/phasememory:66
  assign ss_mem_ready = n23776;
  initial
    n23776 = 1'b0;
  // upstream/rtl/VM2413/phasememory:67
  assign ss_mem_vector = n23772; // (signal)
  // upstream/rtl/VM2413/phasememory:73
  assign n23680_init_slot = n23778;
  initial
    n23778 = 5'b00000;
  // upstream/rtl/VM2413/phasememory:84
  assign n23684 = {27'b0, n23680_init_slot};  // uext
  // upstream/rtl/VM2413/phasememory:84
  assign n23686 = n23684 == 32'b00000000000000000000000000010010;
  // upstream/rtl/VM2413/phasememory:84
  assign n23689 = n23686 ? 1'b1 : 1'b0;
  // upstream/rtl/VM2413/phasememory:85
  assign n23691 = ~ss_hold;
  // upstream/rtl/VM2413/phasememory:86
  assign n23692 = {27'b0, n23680_init_slot};  // uext
  // upstream/rtl/VM2413/phasememory:86
  assign n23694 = n23692 != 32'b00000000000000000000000000010010;
  // upstream/rtl/VM2413/phasememory:88
  assign n23696 = 5'b10001 - n23680_init_slot;
  // upstream/rtl/VM2413/phasememory:89
  assign n23700 = {27'b0, n23680_init_slot};  // uext
  // upstream/rtl/VM2413/phasememory:89
  assign n23702 = n23700 + 32'b00000000000000000000000000000001;
  // upstream/rtl/VM2413/phasememory:89
  assign n23703 = n23702[4:0];  // trunc
  // upstream/rtl/VM2413/phasememory:93
  assign n23706 = 5'b10001 - slot;
  // upstream/rtl/VM2413/phasememory:91
  assign n23709 = memwr ? n23942 : phase_array;
  // upstream/rtl/VM2413/phasememory:86
  assign n23710 = n23694 ? n23860 : n23709;
  // upstream/rtl/VM2413/phasememory:98
  assign n23712 = ss_mem_active & ss_write;
  // upstream/rtl/VM2413/phasememory:99
  assign n23714 = 5'b10001 - ss_mem_index;
  // upstream/rtl/VM2413/phasememory:99
  assign n23716 = ss_wdata[17:0]; // extract
  // upstream/rtl/VM2413/phasememory:98
  assign n23718 = n23712 ? n24024 : phase_array;
  // upstream/rtl/VM2413/phasememory:85
  assign n23719 = n23691 ? n23710 : n23718;
  // upstream/rtl/VM2413/phasememory:85
  assign n23720 = n23694 & n23691;
  // upstream/rtl/VM2413/phasememory:101
  assign n23722 = 5'b10001 - ss_mem_index;
  // upstream/rtl/VM2413/phasememory:101
  assign n23727 = 5'b10001 - slot;
  // upstream/rtl/VM2413/phasememory:101
  assign n23730 = ss_mem_active ? n24027 : n24030;
  // upstream/rtl/VM2413/phasememory:106
  assign n23743 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/phasememory:106
  assign n23745 = $signed(n23743) >= $signed(32'b00000000000000000000000000001101);
  // upstream/rtl/VM2413/phasememory:106
  assign n23746 = n23745 & ss_hold;
  // upstream/rtl/VM2413/phasememory:106
  assign n23747 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/phasememory:106
  assign n23749 = $signed(n23747) <= $signed(32'b00000000000000000000000000011110);
  // upstream/rtl/VM2413/phasememory:106
  assign n23750 = n23749 & n23746;
  // upstream/rtl/VM2413/phasememory:106
  assign n23751 = n23750 ? 1'b1 : 1'b0;
  // upstream/rtl/VM2413/phasememory:107
  assign n23753 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/phasememory:107
  assign n23755 = n23753 - 32'b00000000000000000000000000001101;
  // upstream/rtl/VM2413/phasememory:107
  assign n23756 = n23755[4:0];  // trunc
  // upstream/rtl/VM2413/phasememory:107
  assign n23757 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/phasememory:107
  assign n23759 = $signed(n23757) >= $signed(32'b00000000000000000000000000001101);
  // upstream/rtl/VM2413/phasememory:107
  assign n23760 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/phasememory:107
  assign n23762 = $signed(n23760) <= $signed(32'b00000000000000000000000000011110);
  // upstream/rtl/VM2413/phasememory:107
  assign n23763 = n23762 & n23759;
  // upstream/rtl/VM2413/phasememory:107
  assign n23764 = n23763 ? n23756 : 5'b00000;
  // upstream/rtl/VM2413/phasememory:109
  assign n23767 = {14'b00000000000000, ss_mem_vector};
  // upstream/rtl/VM2413/phasememory:109
  assign n23768 = ss_mem_active ? n23767 : 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/phasememory:43
  assign n23770 = ~reset;
  // upstream/rtl/VM2413/phasememory:82
  assign n23771 = n23770 ? n23730 : n23772;
  // upstream/rtl/VM2413/phasememory:82
  always @(posedge clk)
    n23772 <= n23771;
  // upstream/rtl/VM2413/phasememory:60
  assign n23773 = ~reset;
  // upstream/rtl/VM2413/phasememory:82
  assign n23774 = n23773 ? n23719 : phase_array;
  // upstream/rtl/VM2413/phasememory:82
  always @(posedge clk)
    n23775 <= n23774;
  // upstream/rtl/VM2413/phasememory:82
  always @(posedge clk or posedge reset)
    if (reset)
      n23776 <= 1'b0;
    else
      n23776 <= n23689;
  // upstream/rtl/VM2413/phasememory:82
  assign n23777 = n23720 ? n23703 : n23680_init_slot;
  // upstream/rtl/VM2413/phasememory:82
  always @(posedge clk or posedge reset)
    if (reset)
      n23778 <= 5'b00000;
    else
      n23778 <= n23777;
  // upstream/rtl/VM2413/phasememory:88
  assign n23779 = n23696[4]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23780 = ~n23779;
  // upstream/rtl/VM2413/phasememory:88
  assign n23781 = n23696[3]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23782 = ~n23781;
  // upstream/rtl/VM2413/phasememory:88
  assign n23783 = n23780 & n23782;
  // upstream/rtl/VM2413/phasememory:88
  assign n23784 = n23780 & n23781;
  // upstream/rtl/VM2413/phasememory:88
  assign n23785 = n23779 & n23782;
  // upstream/rtl/VM2413/phasememory:88
  assign n23786 = n23696[2]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23787 = ~n23786;
  // upstream/rtl/VM2413/phasememory:88
  assign n23788 = n23783 & n23787;
  // upstream/rtl/VM2413/phasememory:88
  assign n23789 = n23783 & n23786;
  // upstream/rtl/VM2413/phasememory:88
  assign n23790 = n23784 & n23787;
  // upstream/rtl/VM2413/phasememory:88
  assign n23791 = n23784 & n23786;
  // upstream/rtl/VM2413/phasememory:88
  assign n23792 = n23785 & n23787;
  // upstream/rtl/VM2413/phasememory:88
  assign n23793 = n23696[1]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23794 = ~n23793;
  // upstream/rtl/VM2413/phasememory:88
  assign n23795 = n23788 & n23794;
  // upstream/rtl/VM2413/phasememory:88
  assign n23796 = n23788 & n23793;
  // upstream/rtl/VM2413/phasememory:88
  assign n23797 = n23789 & n23794;
  // upstream/rtl/VM2413/phasememory:88
  assign n23798 = n23789 & n23793;
  // upstream/rtl/VM2413/phasememory:88
  assign n23799 = n23790 & n23794;
  // upstream/rtl/VM2413/phasememory:88
  assign n23800 = n23790 & n23793;
  // upstream/rtl/VM2413/phasememory:88
  assign n23801 = n23791 & n23794;
  // upstream/rtl/VM2413/phasememory:88
  assign n23802 = n23791 & n23793;
  // upstream/rtl/VM2413/phasememory:88
  assign n23803 = n23792 & n23794;
  // upstream/rtl/VM2413/phasememory:88
  assign n23804 = n23696[0]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23805 = ~n23804;
  // upstream/rtl/VM2413/phasememory:88
  assign n23806 = n23795 & n23805;
  // upstream/rtl/VM2413/phasememory:88
  assign n23807 = n23795 & n23804;
  // upstream/rtl/VM2413/phasememory:88
  assign n23808 = n23796 & n23805;
  // upstream/rtl/VM2413/phasememory:88
  assign n23809 = n23796 & n23804;
  // upstream/rtl/VM2413/phasememory:88
  assign n23810 = n23797 & n23805;
  // upstream/rtl/VM2413/phasememory:88
  assign n23811 = n23797 & n23804;
  // upstream/rtl/VM2413/phasememory:88
  assign n23812 = n23798 & n23805;
  // upstream/rtl/VM2413/phasememory:88
  assign n23813 = n23798 & n23804;
  // upstream/rtl/VM2413/phasememory:88
  assign n23814 = n23799 & n23805;
  // upstream/rtl/VM2413/phasememory:88
  assign n23815 = n23799 & n23804;
  // upstream/rtl/VM2413/phasememory:88
  assign n23816 = n23800 & n23805;
  // upstream/rtl/VM2413/phasememory:88
  assign n23817 = n23800 & n23804;
  // upstream/rtl/VM2413/phasememory:88
  assign n23818 = n23801 & n23805;
  // upstream/rtl/VM2413/phasememory:88
  assign n23819 = n23801 & n23804;
  // upstream/rtl/VM2413/phasememory:88
  assign n23820 = n23802 & n23805;
  // upstream/rtl/VM2413/phasememory:88
  assign n23821 = n23802 & n23804;
  // upstream/rtl/VM2413/phasememory:88
  assign n23822 = n23803 & n23805;
  // upstream/rtl/VM2413/phasememory:88
  assign n23823 = n23803 & n23804;
  // upstream/rtl/VM2413/phasememory:88
  assign n23824 = phase_array[17:0]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23825 = n23806 ? 18'b000000000000000000 : n23824;
  // upstream/rtl/VM2413/phasememory:88
  assign n23826 = phase_array[35:18]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23827 = n23807 ? 18'b000000000000000000 : n23826;
  // upstream/rtl/VM2413/phasememory:88
  assign n23828 = phase_array[53:36]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23829 = n23808 ? 18'b000000000000000000 : n23828;
  // upstream/rtl/VM2413/phasememory:88
  assign n23830 = phase_array[71:54]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23831 = n23809 ? 18'b000000000000000000 : n23830;
  // upstream/rtl/VM2413/phasememory:88
  assign n23832 = phase_array[89:72]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23833 = n23810 ? 18'b000000000000000000 : n23832;
  // upstream/rtl/VM2413/phasememory:88
  assign n23834 = phase_array[107:90]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23835 = n23811 ? 18'b000000000000000000 : n23834;
  // upstream/rtl/VM2413/phasememory:88
  assign n23836 = phase_array[125:108]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23837 = n23812 ? 18'b000000000000000000 : n23836;
  // upstream/rtl/VM2413/phasememory:88
  assign n23838 = phase_array[143:126]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23839 = n23813 ? 18'b000000000000000000 : n23838;
  // upstream/rtl/VM2413/phasememory:88
  assign n23840 = phase_array[161:144]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23841 = n23814 ? 18'b000000000000000000 : n23840;
  // upstream/rtl/VM2413/phasememory:88
  assign n23842 = phase_array[179:162]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23843 = n23815 ? 18'b000000000000000000 : n23842;
  // upstream/rtl/VM2413/phasememory:88
  assign n23844 = phase_array[197:180]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23845 = n23816 ? 18'b000000000000000000 : n23844;
  // upstream/rtl/VM2413/phasememory:88
  assign n23846 = phase_array[215:198]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23847 = n23817 ? 18'b000000000000000000 : n23846;
  // upstream/rtl/VM2413/phasememory:88
  assign n23848 = phase_array[233:216]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23849 = n23818 ? 18'b000000000000000000 : n23848;
  // upstream/rtl/VM2413/phasememory:88
  assign n23850 = phase_array[251:234]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23851 = n23819 ? 18'b000000000000000000 : n23850;
  // upstream/rtl/VM2413/phasememory:88
  assign n23852 = phase_array[269:252]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23853 = n23820 ? 18'b000000000000000000 : n23852;
  // upstream/rtl/VM2413/phasememory:88
  assign n23854 = phase_array[287:270]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23855 = n23821 ? 18'b000000000000000000 : n23854;
  // upstream/rtl/VM2413/phasememory:88
  assign n23856 = phase_array[305:288]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23857 = n23822 ? 18'b000000000000000000 : n23856;
  // upstream/rtl/VM2413/phasememory:88
  assign n23858 = phase_array[323:306]; // extract
  // upstream/rtl/VM2413/phasememory:88
  assign n23859 = n23823 ? 18'b000000000000000000 : n23858;
  // upstream/rtl/VM2413/phasememory:88
  assign n23860 = {n23859, n23857, n23855, n23853, n23851, n23849, n23847, n23845, n23843, n23841, n23839, n23837, n23835, n23833, n23831, n23829, n23827, n23825};
  // upstream/rtl/VM2413/phasememory:93
  assign n23861 = n23706[4]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23862 = ~n23861;
  // upstream/rtl/VM2413/phasememory:93
  assign n23863 = n23706[3]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23864 = ~n23863;
  // upstream/rtl/VM2413/phasememory:93
  assign n23865 = n23862 & n23864;
  // upstream/rtl/VM2413/phasememory:93
  assign n23866 = n23862 & n23863;
  // upstream/rtl/VM2413/phasememory:93
  assign n23867 = n23861 & n23864;
  // upstream/rtl/VM2413/phasememory:93
  assign n23868 = n23706[2]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23869 = ~n23868;
  // upstream/rtl/VM2413/phasememory:93
  assign n23870 = n23865 & n23869;
  // upstream/rtl/VM2413/phasememory:93
  assign n23871 = n23865 & n23868;
  // upstream/rtl/VM2413/phasememory:93
  assign n23872 = n23866 & n23869;
  // upstream/rtl/VM2413/phasememory:93
  assign n23873 = n23866 & n23868;
  // upstream/rtl/VM2413/phasememory:93
  assign n23874 = n23867 & n23869;
  // upstream/rtl/VM2413/phasememory:93
  assign n23875 = n23706[1]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23876 = ~n23875;
  // upstream/rtl/VM2413/phasememory:93
  assign n23877 = n23870 & n23876;
  // upstream/rtl/VM2413/phasememory:93
  assign n23878 = n23870 & n23875;
  // upstream/rtl/VM2413/phasememory:93
  assign n23879 = n23871 & n23876;
  // upstream/rtl/VM2413/phasememory:93
  assign n23880 = n23871 & n23875;
  // upstream/rtl/VM2413/phasememory:93
  assign n23881 = n23872 & n23876;
  // upstream/rtl/VM2413/phasememory:93
  assign n23882 = n23872 & n23875;
  // upstream/rtl/VM2413/phasememory:93
  assign n23883 = n23873 & n23876;
  // upstream/rtl/VM2413/phasememory:93
  assign n23884 = n23873 & n23875;
  // upstream/rtl/VM2413/phasememory:93
  assign n23885 = n23874 & n23876;
  // upstream/rtl/VM2413/phasememory:93
  assign n23886 = n23706[0]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23887 = ~n23886;
  // upstream/rtl/VM2413/phasememory:93
  assign n23888 = n23877 & n23887;
  // upstream/rtl/VM2413/phasememory:93
  assign n23889 = n23877 & n23886;
  // upstream/rtl/VM2413/phasememory:93
  assign n23890 = n23878 & n23887;
  // upstream/rtl/VM2413/phasememory:93
  assign n23891 = n23878 & n23886;
  // upstream/rtl/VM2413/phasememory:93
  assign n23892 = n23879 & n23887;
  // upstream/rtl/VM2413/phasememory:93
  assign n23893 = n23879 & n23886;
  // upstream/rtl/VM2413/phasememory:93
  assign n23894 = n23880 & n23887;
  // upstream/rtl/VM2413/phasememory:93
  assign n23895 = n23880 & n23886;
  // upstream/rtl/VM2413/phasememory:93
  assign n23896 = n23881 & n23887;
  // upstream/rtl/VM2413/phasememory:93
  assign n23897 = n23881 & n23886;
  // upstream/rtl/VM2413/phasememory:93
  assign n23898 = n23882 & n23887;
  // upstream/rtl/VM2413/phasememory:93
  assign n23899 = n23882 & n23886;
  // upstream/rtl/VM2413/phasememory:93
  assign n23900 = n23883 & n23887;
  // upstream/rtl/VM2413/phasememory:93
  assign n23901 = n23883 & n23886;
  // upstream/rtl/VM2413/phasememory:93
  assign n23902 = n23884 & n23887;
  // upstream/rtl/VM2413/phasememory:93
  assign n23903 = n23884 & n23886;
  // upstream/rtl/VM2413/phasememory:93
  assign n23904 = n23885 & n23887;
  // upstream/rtl/VM2413/phasememory:93
  assign n23905 = n23885 & n23886;
  // upstream/rtl/VM2413/phasememory:93
  assign n23906 = phase_array[17:0]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23907 = n23888 ? memin : n23906;
  // upstream/rtl/VM2413/phasememory:93
  assign n23908 = phase_array[35:18]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23909 = n23889 ? memin : n23908;
  // upstream/rtl/VM2413/phasememory:93
  assign n23910 = phase_array[53:36]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23911 = n23890 ? memin : n23910;
  // upstream/rtl/VM2413/phasememory:93
  assign n23912 = phase_array[71:54]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23913 = n23891 ? memin : n23912;
  // upstream/rtl/VM2413/phasememory:93
  assign n23914 = phase_array[89:72]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23915 = n23892 ? memin : n23914;
  // upstream/rtl/VM2413/phasememory:93
  assign n23916 = phase_array[107:90]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23917 = n23893 ? memin : n23916;
  // upstream/rtl/VM2413/phasememory:93
  assign n23918 = phase_array[125:108]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23919 = n23894 ? memin : n23918;
  // upstream/rtl/VM2413/phasememory:93
  assign n23920 = phase_array[143:126]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23921 = n23895 ? memin : n23920;
  // upstream/rtl/VM2413/phasememory:93
  assign n23922 = phase_array[161:144]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23923 = n23896 ? memin : n23922;
  // upstream/rtl/VM2413/phasememory:93
  assign n23924 = phase_array[179:162]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23925 = n23897 ? memin : n23924;
  // upstream/rtl/VM2413/phasememory:93
  assign n23926 = phase_array[197:180]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23927 = n23898 ? memin : n23926;
  // upstream/rtl/VM2413/phasememory:93
  assign n23928 = phase_array[215:198]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23929 = n23899 ? memin : n23928;
  // upstream/rtl/VM2413/phasememory:93
  assign n23930 = phase_array[233:216]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23931 = n23900 ? memin : n23930;
  // upstream/rtl/VM2413/phasememory:93
  assign n23932 = phase_array[251:234]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23933 = n23901 ? memin : n23932;
  // upstream/rtl/VM2413/phasememory:93
  assign n23934 = phase_array[269:252]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23935 = n23902 ? memin : n23934;
  // upstream/rtl/VM2413/phasememory:93
  assign n23936 = phase_array[287:270]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23937 = n23903 ? memin : n23936;
  // upstream/rtl/VM2413/phasememory:93
  assign n23938 = phase_array[305:288]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23939 = n23904 ? memin : n23938;
  // upstream/rtl/VM2413/phasememory:93
  assign n23940 = phase_array[323:306]; // extract
  // upstream/rtl/VM2413/phasememory:93
  assign n23941 = n23905 ? memin : n23940;
  // upstream/rtl/VM2413/phasememory:93
  assign n23942 = {n23941, n23939, n23937, n23935, n23933, n23931, n23929, n23927, n23925, n23923, n23921, n23919, n23917, n23915, n23913, n23911, n23909, n23907};
  // upstream/rtl/VM2413/phasememory:99
  assign n23943 = n23714[4]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23944 = ~n23943;
  // upstream/rtl/VM2413/phasememory:99
  assign n23945 = n23714[3]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23946 = ~n23945;
  // upstream/rtl/VM2413/phasememory:99
  assign n23947 = n23944 & n23946;
  // upstream/rtl/VM2413/phasememory:99
  assign n23948 = n23944 & n23945;
  // upstream/rtl/VM2413/phasememory:99
  assign n23949 = n23943 & n23946;
  // upstream/rtl/VM2413/phasememory:99
  assign n23950 = n23714[2]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23951 = ~n23950;
  // upstream/rtl/VM2413/phasememory:99
  assign n23952 = n23947 & n23951;
  // upstream/rtl/VM2413/phasememory:99
  assign n23953 = n23947 & n23950;
  // upstream/rtl/VM2413/phasememory:99
  assign n23954 = n23948 & n23951;
  // upstream/rtl/VM2413/phasememory:99
  assign n23955 = n23948 & n23950;
  // upstream/rtl/VM2413/phasememory:99
  assign n23956 = n23949 & n23951;
  // upstream/rtl/VM2413/phasememory:99
  assign n23957 = n23714[1]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23958 = ~n23957;
  // upstream/rtl/VM2413/phasememory:99
  assign n23959 = n23952 & n23958;
  // upstream/rtl/VM2413/phasememory:99
  assign n23960 = n23952 & n23957;
  // upstream/rtl/VM2413/phasememory:99
  assign n23961 = n23953 & n23958;
  // upstream/rtl/VM2413/phasememory:99
  assign n23962 = n23953 & n23957;
  // upstream/rtl/VM2413/phasememory:99
  assign n23963 = n23954 & n23958;
  // upstream/rtl/VM2413/phasememory:99
  assign n23964 = n23954 & n23957;
  // upstream/rtl/VM2413/phasememory:99
  assign n23965 = n23955 & n23958;
  // upstream/rtl/VM2413/phasememory:99
  assign n23966 = n23955 & n23957;
  // upstream/rtl/VM2413/phasememory:99
  assign n23967 = n23956 & n23958;
  // upstream/rtl/VM2413/phasememory:99
  assign n23968 = n23714[0]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23969 = ~n23968;
  // upstream/rtl/VM2413/phasememory:99
  assign n23970 = n23959 & n23969;
  // upstream/rtl/VM2413/phasememory:99
  assign n23971 = n23959 & n23968;
  // upstream/rtl/VM2413/phasememory:99
  assign n23972 = n23960 & n23969;
  // upstream/rtl/VM2413/phasememory:99
  assign n23973 = n23960 & n23968;
  // upstream/rtl/VM2413/phasememory:99
  assign n23974 = n23961 & n23969;
  // upstream/rtl/VM2413/phasememory:99
  assign n23975 = n23961 & n23968;
  // upstream/rtl/VM2413/phasememory:99
  assign n23976 = n23962 & n23969;
  // upstream/rtl/VM2413/phasememory:99
  assign n23977 = n23962 & n23968;
  // upstream/rtl/VM2413/phasememory:99
  assign n23978 = n23963 & n23969;
  // upstream/rtl/VM2413/phasememory:99
  assign n23979 = n23963 & n23968;
  // upstream/rtl/VM2413/phasememory:99
  assign n23980 = n23964 & n23969;
  // upstream/rtl/VM2413/phasememory:99
  assign n23981 = n23964 & n23968;
  // upstream/rtl/VM2413/phasememory:99
  assign n23982 = n23965 & n23969;
  // upstream/rtl/VM2413/phasememory:99
  assign n23983 = n23965 & n23968;
  // upstream/rtl/VM2413/phasememory:99
  assign n23984 = n23966 & n23969;
  // upstream/rtl/VM2413/phasememory:99
  assign n23985 = n23966 & n23968;
  // upstream/rtl/VM2413/phasememory:99
  assign n23986 = n23967 & n23969;
  // upstream/rtl/VM2413/phasememory:99
  assign n23987 = n23967 & n23968;
  // upstream/rtl/VM2413/phasememory:99
  assign n23988 = phase_array[17:0]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23989 = n23970 ? n23716 : n23988;
  // upstream/rtl/VM2413/phasememory:99
  assign n23990 = phase_array[35:18]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23991 = n23971 ? n23716 : n23990;
  // upstream/rtl/VM2413/phasememory:99
  assign n23992 = phase_array[53:36]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23993 = n23972 ? n23716 : n23992;
  // upstream/rtl/VM2413/phasememory:99
  assign n23994 = phase_array[71:54]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23995 = n23973 ? n23716 : n23994;
  // upstream/rtl/VM2413/phasememory:99
  assign n23996 = phase_array[89:72]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23997 = n23974 ? n23716 : n23996;
  // upstream/rtl/VM2413/phasememory:99
  assign n23998 = phase_array[107:90]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n23999 = n23975 ? n23716 : n23998;
  // upstream/rtl/VM2413/phasememory:99
  assign n24000 = phase_array[125:108]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24001 = n23976 ? n23716 : n24000;
  // upstream/rtl/VM2413/phasememory:99
  assign n24002 = phase_array[143:126]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24003 = n23977 ? n23716 : n24002;
  // upstream/rtl/VM2413/phasememory:99
  assign n24004 = phase_array[161:144]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24005 = n23978 ? n23716 : n24004;
  // upstream/rtl/VM2413/phasememory:99
  assign n24006 = phase_array[179:162]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24007 = n23979 ? n23716 : n24006;
  // upstream/rtl/VM2413/phasememory:99
  assign n24008 = phase_array[197:180]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24009 = n23980 ? n23716 : n24008;
  // upstream/rtl/VM2413/phasememory:99
  assign n24010 = phase_array[215:198]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24011 = n23981 ? n23716 : n24010;
  // upstream/rtl/VM2413/phasememory:99
  assign n24012 = phase_array[233:216]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24013 = n23982 ? n23716 : n24012;
  // upstream/rtl/VM2413/phasememory:99
  assign n24014 = phase_array[251:234]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24015 = n23983 ? n23716 : n24014;
  // upstream/rtl/VM2413/phasememory:99
  assign n24016 = phase_array[269:252]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24017 = n23984 ? n23716 : n24016;
  // upstream/rtl/VM2413/phasememory:99
  assign n24018 = phase_array[287:270]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24019 = n23985 ? n23716 : n24018;
  // upstream/rtl/VM2413/phasememory:99
  assign n24020 = phase_array[305:288]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24021 = n23986 ? n23716 : n24020;
  // upstream/rtl/VM2413/phasememory:99
  assign n24022 = phase_array[323:306]; // extract
  // upstream/rtl/VM2413/phasememory:99
  assign n24023 = n23987 ? n23716 : n24022;
  // upstream/rtl/VM2413/phasememory:99
  assign n24024 = {n24023, n24021, n24019, n24017, n24015, n24013, n24011, n24009, n24007, n24005, n24003, n24001, n23999, n23997, n23995, n23993, n23991, n23989};
  // upstream/rtl/VM2413/phasememory:101
  assign n24026 = {252'bX, phase_array};
  // upstream/rtl/VM2413/phasememory:101
  assign n24027 = n24026[n23722 * 18 +: 18]; //(Bmux)
  // upstream/rtl/VM2413/phasememory:101
  assign n24029 = {252'bX, phase_array};
  // upstream/rtl/VM2413/phasememory:101
  assign n24030 = n24029[n23727 * 18 +: 18]; //(Bmux)
endmodule
