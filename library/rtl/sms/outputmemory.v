// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module outputmemory_Brtl
  (input  clk,
   input  reset,
   input  wr,
   input  [4:0] addr,
   input  \wdata[sign] ,
   input  [8:0] \wdata[value] ,
   output \rdata[sign] ,
   output [8:0] \rdata[value] ,
   input  [4:0] addr2,
   output \rdata2[sign] ,
   output [8:0] \rdata2[value] ,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [9:0] n24491;
  wire n24493;
  wire [8:0] n24494;
  wire n24496;
  wire [8:0] n24497;
  (* ramstyle="MLAB" *) wire [189:0] data_array;
  wire [31:0] ss_local_data;
  wire ss_mem_active;
  wire [4:0] ss_mem_index;
  wire ss_mem_ready;
  wire [9:0] ss_mem_vector;
  wire [4:0] n24502_init_ch;
  wire [31:0] n24506;
  wire n24508;
  wire n24511;
  wire n24513;
  wire [31:0] n24514;
  wire n24516;
  wire [4:0] n24518;
  wire [31:0] n24522;
  wire [31:0] n24524;
  wire [4:0] n24525;
  wire [4:0] n24528;
  wire n24535;
  wire [8:0] n24536;
  wire [9:0] n24537;
  wire [189:0] n24539;
  wire [189:0] n24540;
  wire n24542;
  wire [4:0] n24544;
  wire [9:0] n24546;
  wire [189:0] n24548;
  wire [189:0] n24549;
  wire n24550;
  wire [4:0] n24553;
  wire n24560;
  wire [8:0] n24561;
  wire [9:0] n24562;
  wire [4:0] n24566;
  wire n24573;
  wire [8:0] n24574;
  wire [9:0] n24575;
  wire [9:0] n24576;
  wire [4:0] n24580;
  wire n24587;
  wire [8:0] n24588;
  wire [9:0] n24589;
  wire [31:0] n24604;
  wire n24606;
  wire n24607;
  wire [31:0] n24608;
  wire n24610;
  wire n24611;
  wire n24612;
  wire [31:0] n24614;
  wire [31:0] n24616;
  wire [4:0] n24617;
  wire [31:0] n24618;
  wire n24620;
  wire [31:0] n24621;
  wire n24623;
  wire n24624;
  wire [4:0] n24625;
  wire n24632;
  wire [8:0] n24633;
  wire [9:0] n24634;
  wire [31:0] n24636;
  wire [31:0] n24637;
  wire n24639;
  wire [9:0] n24640;
  reg [9:0] n24641;
  wire n24642;
  wire [9:0] n24643;
  reg [9:0] n24644;
  wire n24645;
  wire [189:0] n24646;
  reg [189:0] n24647;
  reg n24648;
  wire [4:0] n24649;
  reg [4:0] n24650;
  wire n24651;
  wire n24652;
  wire n24653;
  wire n24654;
  wire n24655;
  wire n24656;
  wire n24657;
  wire n24658;
  wire n24659;
  wire n24660;
  wire n24661;
  wire n24662;
  wire n24663;
  wire n24664;
  wire n24665;
  wire n24666;
  wire n24667;
  wire n24668;
  wire n24669;
  wire n24670;
  wire n24671;
  wire n24672;
  wire n24673;
  wire n24674;
  wire n24675;
  wire n24676;
  wire n24677;
  wire n24678;
  wire n24679;
  wire n24680;
  wire n24681;
  wire n24682;
  wire n24683;
  wire n24684;
  wire n24685;
  wire n24686;
  wire n24687;
  wire n24688;
  wire n24689;
  wire n24690;
  wire n24691;
  wire n24692;
  wire n24693;
  wire n24694;
  wire n24695;
  wire n24696;
  wire n24697;
  wire [9:0] n24698;
  wire [9:0] n24699;
  wire [9:0] n24700;
  wire [9:0] n24701;
  wire [9:0] n24702;
  wire [9:0] n24703;
  wire [9:0] n24704;
  wire [9:0] n24705;
  wire [9:0] n24706;
  wire [9:0] n24707;
  wire [9:0] n24708;
  wire [9:0] n24709;
  wire [9:0] n24710;
  wire [9:0] n24711;
  wire [9:0] n24712;
  wire [9:0] n24713;
  wire [9:0] n24714;
  wire [9:0] n24715;
  wire [9:0] n24716;
  wire [9:0] n24717;
  wire [9:0] n24718;
  wire [9:0] n24719;
  wire [9:0] n24720;
  wire [9:0] n24721;
  wire [9:0] n24722;
  wire [9:0] n24723;
  wire [9:0] n24724;
  wire [9:0] n24725;
  wire [9:0] n24726;
  wire [9:0] n24727;
  wire [9:0] n24728;
  wire [9:0] n24729;
  wire [9:0] n24730;
  wire [9:0] n24731;
  wire [9:0] n24732;
  wire [9:0] n24733;
  wire [9:0] n24734;
  wire [9:0] n24735;
  wire [189:0] n24736;
  wire n24737;
  wire n24738;
  wire n24739;
  wire n24740;
  wire n24741;
  wire n24742;
  wire n24743;
  wire n24744;
  wire n24745;
  wire n24746;
  wire n24747;
  wire n24748;
  wire n24749;
  wire n24750;
  wire n24751;
  wire n24752;
  wire n24753;
  wire n24754;
  wire n24755;
  wire n24756;
  wire n24757;
  wire n24758;
  wire n24759;
  wire n24760;
  wire n24761;
  wire n24762;
  wire n24763;
  wire n24764;
  wire n24765;
  wire n24766;
  wire n24767;
  wire n24768;
  wire n24769;
  wire n24770;
  wire n24771;
  wire n24772;
  wire n24773;
  wire n24774;
  wire n24775;
  wire n24776;
  wire n24777;
  wire n24778;
  wire n24779;
  wire n24780;
  wire n24781;
  wire n24782;
  wire n24783;
  wire [9:0] n24784;
  wire [9:0] n24785;
  wire [9:0] n24786;
  wire [9:0] n24787;
  wire [9:0] n24788;
  wire [9:0] n24789;
  wire [9:0] n24790;
  wire [9:0] n24791;
  wire [9:0] n24792;
  wire [9:0] n24793;
  wire [9:0] n24794;
  wire [9:0] n24795;
  wire [9:0] n24796;
  wire [9:0] n24797;
  wire [9:0] n24798;
  wire [9:0] n24799;
  wire [9:0] n24800;
  wire [9:0] n24801;
  wire [9:0] n24802;
  wire [9:0] n24803;
  wire [9:0] n24804;
  wire [9:0] n24805;
  wire [9:0] n24806;
  wire [9:0] n24807;
  wire [9:0] n24808;
  wire [9:0] n24809;
  wire [9:0] n24810;
  wire [9:0] n24811;
  wire [9:0] n24812;
  wire [9:0] n24813;
  wire [9:0] n24814;
  wire [9:0] n24815;
  wire [9:0] n24816;
  wire [9:0] n24817;
  wire [9:0] n24818;
  wire [9:0] n24819;
  wire [9:0] n24820;
  wire [9:0] n24821;
  wire [189:0] n24822;
  wire n24823;
  wire n24824;
  wire n24825;
  wire n24826;
  wire n24827;
  wire n24828;
  wire n24829;
  wire n24830;
  wire n24831;
  wire n24832;
  wire n24833;
  wire n24834;
  wire n24835;
  wire n24836;
  wire n24837;
  wire n24838;
  wire n24839;
  wire n24840;
  wire n24841;
  wire n24842;
  wire n24843;
  wire n24844;
  wire n24845;
  wire n24846;
  wire n24847;
  wire n24848;
  wire n24849;
  wire n24850;
  wire n24851;
  wire n24852;
  wire n24853;
  wire n24854;
  wire n24855;
  wire n24856;
  wire n24857;
  wire n24858;
  wire n24859;
  wire n24860;
  wire n24861;
  wire n24862;
  wire n24863;
  wire n24864;
  wire n24865;
  wire n24866;
  wire n24867;
  wire n24868;
  wire n24869;
  wire [9:0] n24870;
  wire [9:0] n24871;
  wire [9:0] n24872;
  wire [9:0] n24873;
  wire [9:0] n24874;
  wire [9:0] n24875;
  wire [9:0] n24876;
  wire [9:0] n24877;
  wire [9:0] n24878;
  wire [9:0] n24879;
  wire [9:0] n24880;
  wire [9:0] n24881;
  wire [9:0] n24882;
  wire [9:0] n24883;
  wire [9:0] n24884;
  wire [9:0] n24885;
  wire [9:0] n24886;
  wire [9:0] n24887;
  wire [9:0] n24888;
  wire [9:0] n24889;
  wire [9:0] n24890;
  wire [9:0] n24891;
  wire [9:0] n24892;
  wire [9:0] n24893;
  wire [9:0] n24894;
  wire [9:0] n24895;
  wire [9:0] n24896;
  wire [9:0] n24897;
  wire [9:0] n24898;
  wire [9:0] n24899;
  wire [9:0] n24900;
  wire [9:0] n24901;
  wire [9:0] n24902;
  wire [9:0] n24903;
  wire [9:0] n24904;
  wire [9:0] n24905;
  wire [9:0] n24906;
  wire [9:0] n24907;
  wire [189:0] n24908;
  wire [319:0] n24910;
  wire [9:0] n24911;
  wire [319:0] n24913;
  wire [9:0] n24914;
  wire [319:0] n24916;
  wire [9:0] n24917;
  assign \rdata[sign]  = n24493; //(module output)
  assign \rdata[value]  = n24494; //(module output)
  assign \rdata2[sign]  = n24496; //(module output)
  assign \rdata2[value]  = n24497; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = ss_mem_ready; //(module output)
  // upstream/rtl/VM2413/outputmemory:37
  assign n24491 = {\wdata[value] , \wdata[sign] };
  // upstream/rtl/VM2413/outputmemory:37
  assign n24493 = n24641[0]; // extract
  // upstream/rtl/VM2413/outputmemory:37
  assign n24494 = n24641[9:1]; // extract
  // upstream/rtl/VM2413/outputmemory:37
  assign n24496 = n24644[0]; // extract
  // upstream/rtl/VM2413/outputmemory:37
  assign n24497 = n24644[9:1]; // extract
  // upstream/rtl/VM2413/outputmemory:61
  assign data_array = n24647; // (signal)
  // upstream/rtl/VM2413/outputmemory:65
  assign ss_local_data = n24637;
  // upstream/rtl/VM2413/outputmemory:66
  assign ss_mem_active = n24612; // (signal)
  // upstream/rtl/VM2413/outputmemory:67
  assign ss_mem_index = n24625; // (signal)
  // upstream/rtl/VM2413/outputmemory:68
  assign ss_mem_ready = n24648;
  initial
    n24648 = 1'b0;
  // upstream/rtl/VM2413/outputmemory:69
  assign ss_mem_vector = n24634; // (signal)
  // upstream/rtl/VM2413/outputmemory:75
  assign n24502_init_ch = n24650;
  initial
    n24650 = 5'b00000;
  // upstream/rtl/VM2413/outputmemory:86
  assign n24506 = {27'b0, n24502_init_ch};  // uext
  // upstream/rtl/VM2413/outputmemory:86
  assign n24508 = n24506 == 32'b00000000000000000000000000010010;
  // upstream/rtl/VM2413/outputmemory:86
  assign n24511 = n24508 ? 1'b1 : 1'b0;
  // upstream/rtl/VM2413/outputmemory:87
  assign n24513 = ~ss_hold;
  // upstream/rtl/VM2413/outputmemory:88
  assign n24514 = {27'b0, n24502_init_ch};  // uext
  // upstream/rtl/VM2413/outputmemory:88
  assign n24516 = n24514 != 32'b00000000000000000000000000010010;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24518 = 5'b10010 - n24502_init_ch;
  // upstream/rtl/VM2413/outputmemory:91
  assign n24522 = {27'b0, n24502_init_ch};  // uext
  // upstream/rtl/VM2413/outputmemory:91
  assign n24524 = n24522 + 32'b00000000000000000000000000000001;
  // upstream/rtl/VM2413/outputmemory:91
  assign n24525 = n24524[4:0];  // trunc
  // upstream/rtl/VM2413/outputmemory:95
  assign n24528 = 5'b10010 - addr;
  // upstream/rtl/VM2413/vm2413:195
  assign n24535 = n24491[0]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n24536 = n24491[9:1]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n24537 = {n24535, n24536};
  // upstream/rtl/VM2413/outputmemory:93
  assign n24539 = wr ? n24822 : data_array;
  // upstream/rtl/VM2413/outputmemory:88
  assign n24540 = n24516 ? n24736 : n24539;
  // upstream/rtl/VM2413/outputmemory:100
  assign n24542 = ss_mem_active & ss_write;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24544 = 5'b10010 - ss_mem_index;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24546 = ss_wdata[9:0]; // extract
  // upstream/rtl/VM2413/outputmemory:100
  assign n24548 = n24542 ? n24908 : data_array;
  // upstream/rtl/VM2413/outputmemory:87
  assign n24549 = n24513 ? n24540 : n24548;
  // upstream/rtl/VM2413/outputmemory:87
  assign n24550 = n24516 & n24513;
  // upstream/rtl/VM2413/outputmemory:103
  assign n24553 = 5'b10010 - ss_mem_index;
  // upstream/rtl/VM2413/vm2413:200
  assign n24560 = n24911[9]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n24561 = n24911[8:0]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n24562 = {n24561, n24560};
  // upstream/rtl/VM2413/outputmemory:103
  assign n24566 = 5'b10010 - addr;
  // upstream/rtl/VM2413/vm2413:200
  assign n24573 = n24914[9]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n24574 = n24914[8:0]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n24575 = {n24574, n24573};
  // upstream/rtl/VM2413/outputmemory:103
  assign n24576 = ss_mem_active ? n24562 : n24575;
  // upstream/rtl/VM2413/outputmemory:104
  assign n24580 = 5'b10010 - addr2;
  // upstream/rtl/VM2413/vm2413:200
  assign n24587 = n24917[9]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n24588 = n24917[8:0]; // extract
  // upstream/rtl/VM2413/vm2413:200
  assign n24589 = {n24588, n24587};
  // upstream/rtl/VM2413/outputmemory:109
  assign n24604 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/outputmemory:109
  assign n24606 = $signed(n24604) >= $signed(32'b00000000000000000000000000111010);
  // upstream/rtl/VM2413/outputmemory:109
  assign n24607 = n24606 & ss_hold;
  // upstream/rtl/VM2413/outputmemory:109
  assign n24608 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/outputmemory:109
  assign n24610 = $signed(n24608) <= $signed(32'b00000000000000000000000001001011);
  // upstream/rtl/VM2413/outputmemory:109
  assign n24611 = n24610 & n24607;
  // upstream/rtl/VM2413/outputmemory:109
  assign n24612 = n24611 ? 1'b1 : 1'b0;
  // upstream/rtl/VM2413/outputmemory:110
  assign n24614 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/outputmemory:110
  assign n24616 = n24614 - 32'b00000000000000000000000000111010;
  // upstream/rtl/VM2413/outputmemory:110
  assign n24617 = n24616[4:0];  // trunc
  // upstream/rtl/VM2413/outputmemory:110
  assign n24618 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/outputmemory:110
  assign n24620 = $signed(n24618) >= $signed(32'b00000000000000000000000000111010);
  // upstream/rtl/VM2413/outputmemory:110
  assign n24621 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/outputmemory:110
  assign n24623 = $signed(n24621) <= $signed(32'b00000000000000000000000001001011);
  // upstream/rtl/VM2413/outputmemory:110
  assign n24624 = n24623 & n24620;
  // upstream/rtl/VM2413/outputmemory:110
  assign n24625 = n24624 ? n24617 : 5'b00000;
  // upstream/rtl/VM2413/vm2413:195
  assign n24632 = n24641[0]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n24633 = n24641[9:1]; // extract
  // upstream/rtl/VM2413/vm2413:195
  assign n24634 = {n24632, n24633};
  // upstream/rtl/VM2413/outputmemory:112
  assign n24636 = {22'b0000000000000000000000, ss_mem_vector};
  // upstream/rtl/VM2413/outputmemory:112
  assign n24637 = ss_mem_active ? n24636 : 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/outputmemory:43
  assign n24639 = ~reset;
  // upstream/rtl/VM2413/outputmemory:84
  assign n24640 = n24639 ? n24576 : n24641;
  // upstream/rtl/VM2413/outputmemory:84
  always @(posedge clk)
    n24641 <= n24640;
  // upstream/rtl/VM2413/outputmemory:45
  assign n24642 = ~reset;
  // upstream/rtl/VM2413/outputmemory:84
  assign n24643 = n24642 ? n24589 : n24644;
  // upstream/rtl/VM2413/outputmemory:84
  always @(posedge clk)
    n24644 <= n24643;
  // upstream/rtl/VM2413/outputmemory:61
  assign n24645 = ~reset;
  // upstream/rtl/VM2413/outputmemory:84
  assign n24646 = n24645 ? n24549 : data_array;
  // upstream/rtl/VM2413/outputmemory:84
  always @(posedge clk)
    n24647 <= n24646;
  // upstream/rtl/VM2413/outputmemory:84
  always @(posedge clk or posedge reset)
    if (reset)
      n24648 <= 1'b0;
    else
      n24648 <= n24511;
  // upstream/rtl/VM2413/outputmemory:84
  assign n24649 = n24550 ? n24525 : n24502_init_ch;
  // upstream/rtl/VM2413/outputmemory:84
  always @(posedge clk or posedge reset)
    if (reset)
      n24650 <= 5'b00000;
    else
      n24650 <= n24649;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24651 = n24518[4]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24652 = ~n24651;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24653 = n24518[3]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24654 = ~n24653;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24655 = n24652 & n24654;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24656 = n24652 & n24653;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24657 = n24651 & n24654;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24658 = n24518[2]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24659 = ~n24658;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24660 = n24655 & n24659;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24661 = n24655 & n24658;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24662 = n24656 & n24659;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24663 = n24656 & n24658;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24664 = n24657 & n24659;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24665 = n24518[1]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24666 = ~n24665;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24667 = n24660 & n24666;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24668 = n24660 & n24665;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24669 = n24661 & n24666;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24670 = n24661 & n24665;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24671 = n24662 & n24666;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24672 = n24662 & n24665;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24673 = n24663 & n24666;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24674 = n24663 & n24665;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24675 = n24664 & n24666;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24676 = n24664 & n24665;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24677 = n24518[0]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24678 = ~n24677;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24679 = n24667 & n24678;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24680 = n24667 & n24677;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24681 = n24668 & n24678;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24682 = n24668 & n24677;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24683 = n24669 & n24678;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24684 = n24669 & n24677;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24685 = n24670 & n24678;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24686 = n24670 & n24677;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24687 = n24671 & n24678;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24688 = n24671 & n24677;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24689 = n24672 & n24678;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24690 = n24672 & n24677;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24691 = n24673 & n24678;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24692 = n24673 & n24677;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24693 = n24674 & n24678;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24694 = n24674 & n24677;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24695 = n24675 & n24678;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24696 = n24675 & n24677;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24697 = n24676 & n24678;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24698 = data_array[9:0]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24699 = n24679 ? 10'b0000000000 : n24698;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24700 = data_array[19:10]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24701 = n24680 ? 10'b0000000000 : n24700;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24702 = data_array[29:20]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24703 = n24681 ? 10'b0000000000 : n24702;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24704 = data_array[39:30]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24705 = n24682 ? 10'b0000000000 : n24704;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24706 = data_array[49:40]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24707 = n24683 ? 10'b0000000000 : n24706;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24708 = data_array[59:50]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24709 = n24684 ? 10'b0000000000 : n24708;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24710 = data_array[69:60]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24711 = n24685 ? 10'b0000000000 : n24710;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24712 = data_array[79:70]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24713 = n24686 ? 10'b0000000000 : n24712;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24714 = data_array[89:80]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24715 = n24687 ? 10'b0000000000 : n24714;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24716 = data_array[99:90]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24717 = n24688 ? 10'b0000000000 : n24716;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24718 = data_array[109:100]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24719 = n24689 ? 10'b0000000000 : n24718;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24720 = data_array[119:110]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24721 = n24690 ? 10'b0000000000 : n24720;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24722 = data_array[129:120]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24723 = n24691 ? 10'b0000000000 : n24722;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24724 = data_array[139:130]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24725 = n24692 ? 10'b0000000000 : n24724;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24726 = data_array[149:140]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24727 = n24693 ? 10'b0000000000 : n24726;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24728 = data_array[159:150]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24729 = n24694 ? 10'b0000000000 : n24728;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24730 = data_array[169:160]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24731 = n24695 ? 10'b0000000000 : n24730;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24732 = data_array[179:170]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24733 = n24696 ? 10'b0000000000 : n24732;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24734 = data_array[189:180]; // extract
  // upstream/rtl/VM2413/outputmemory:90
  assign n24735 = n24697 ? 10'b0000000000 : n24734;
  // upstream/rtl/VM2413/outputmemory:90
  assign n24736 = {n24735, n24733, n24731, n24729, n24727, n24725, n24723, n24721, n24719, n24717, n24715, n24713, n24711, n24709, n24707, n24705, n24703, n24701, n24699};
  // upstream/rtl/VM2413/outputmemory:95
  assign n24737 = n24528[4]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24738 = ~n24737;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24739 = n24528[3]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24740 = ~n24739;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24741 = n24738 & n24740;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24742 = n24738 & n24739;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24743 = n24737 & n24740;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24744 = n24528[2]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24745 = ~n24744;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24746 = n24741 & n24745;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24747 = n24741 & n24744;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24748 = n24742 & n24745;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24749 = n24742 & n24744;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24750 = n24743 & n24745;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24751 = n24528[1]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24752 = ~n24751;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24753 = n24746 & n24752;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24754 = n24746 & n24751;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24755 = n24747 & n24752;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24756 = n24747 & n24751;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24757 = n24748 & n24752;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24758 = n24748 & n24751;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24759 = n24749 & n24752;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24760 = n24749 & n24751;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24761 = n24750 & n24752;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24762 = n24750 & n24751;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24763 = n24528[0]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24764 = ~n24763;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24765 = n24753 & n24764;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24766 = n24753 & n24763;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24767 = n24754 & n24764;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24768 = n24754 & n24763;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24769 = n24755 & n24764;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24770 = n24755 & n24763;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24771 = n24756 & n24764;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24772 = n24756 & n24763;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24773 = n24757 & n24764;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24774 = n24757 & n24763;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24775 = n24758 & n24764;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24776 = n24758 & n24763;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24777 = n24759 & n24764;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24778 = n24759 & n24763;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24779 = n24760 & n24764;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24780 = n24760 & n24763;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24781 = n24761 & n24764;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24782 = n24761 & n24763;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24783 = n24762 & n24764;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24784 = data_array[9:0]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24785 = n24765 ? n24537 : n24784;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24786 = data_array[19:10]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24787 = n24766 ? n24537 : n24786;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24788 = data_array[29:20]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24789 = n24767 ? n24537 : n24788;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24790 = data_array[39:30]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24791 = n24768 ? n24537 : n24790;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24792 = data_array[49:40]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24793 = n24769 ? n24537 : n24792;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24794 = data_array[59:50]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24795 = n24770 ? n24537 : n24794;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24796 = data_array[69:60]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24797 = n24771 ? n24537 : n24796;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24798 = data_array[79:70]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24799 = n24772 ? n24537 : n24798;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24800 = data_array[89:80]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24801 = n24773 ? n24537 : n24800;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24802 = data_array[99:90]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24803 = n24774 ? n24537 : n24802;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24804 = data_array[109:100]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24805 = n24775 ? n24537 : n24804;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24806 = data_array[119:110]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24807 = n24776 ? n24537 : n24806;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24808 = data_array[129:120]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24809 = n24777 ? n24537 : n24808;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24810 = data_array[139:130]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24811 = n24778 ? n24537 : n24810;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24812 = data_array[149:140]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24813 = n24779 ? n24537 : n24812;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24814 = data_array[159:150]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24815 = n24780 ? n24537 : n24814;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24816 = data_array[169:160]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24817 = n24781 ? n24537 : n24816;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24818 = data_array[179:170]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24819 = n24782 ? n24537 : n24818;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24820 = data_array[189:180]; // extract
  // upstream/rtl/VM2413/outputmemory:95
  assign n24821 = n24783 ? n24537 : n24820;
  // upstream/rtl/VM2413/outputmemory:95
  assign n24822 = {n24821, n24819, n24817, n24815, n24813, n24811, n24809, n24807, n24805, n24803, n24801, n24799, n24797, n24795, n24793, n24791, n24789, n24787, n24785};
  // upstream/rtl/VM2413/outputmemory:101
  assign n24823 = n24544[4]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24824 = ~n24823;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24825 = n24544[3]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24826 = ~n24825;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24827 = n24824 & n24826;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24828 = n24824 & n24825;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24829 = n24823 & n24826;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24830 = n24544[2]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24831 = ~n24830;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24832 = n24827 & n24831;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24833 = n24827 & n24830;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24834 = n24828 & n24831;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24835 = n24828 & n24830;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24836 = n24829 & n24831;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24837 = n24544[1]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24838 = ~n24837;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24839 = n24832 & n24838;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24840 = n24832 & n24837;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24841 = n24833 & n24838;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24842 = n24833 & n24837;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24843 = n24834 & n24838;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24844 = n24834 & n24837;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24845 = n24835 & n24838;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24846 = n24835 & n24837;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24847 = n24836 & n24838;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24848 = n24836 & n24837;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24849 = n24544[0]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24850 = ~n24849;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24851 = n24839 & n24850;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24852 = n24839 & n24849;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24853 = n24840 & n24850;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24854 = n24840 & n24849;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24855 = n24841 & n24850;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24856 = n24841 & n24849;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24857 = n24842 & n24850;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24858 = n24842 & n24849;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24859 = n24843 & n24850;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24860 = n24843 & n24849;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24861 = n24844 & n24850;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24862 = n24844 & n24849;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24863 = n24845 & n24850;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24864 = n24845 & n24849;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24865 = n24846 & n24850;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24866 = n24846 & n24849;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24867 = n24847 & n24850;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24868 = n24847 & n24849;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24869 = n24848 & n24850;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24870 = data_array[9:0]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24871 = n24851 ? n24546 : n24870;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24872 = data_array[19:10]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24873 = n24852 ? n24546 : n24872;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24874 = data_array[29:20]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24875 = n24853 ? n24546 : n24874;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24876 = data_array[39:30]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24877 = n24854 ? n24546 : n24876;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24878 = data_array[49:40]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24879 = n24855 ? n24546 : n24878;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24880 = data_array[59:50]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24881 = n24856 ? n24546 : n24880;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24882 = data_array[69:60]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24883 = n24857 ? n24546 : n24882;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24884 = data_array[79:70]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24885 = n24858 ? n24546 : n24884;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24886 = data_array[89:80]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24887 = n24859 ? n24546 : n24886;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24888 = data_array[99:90]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24889 = n24860 ? n24546 : n24888;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24890 = data_array[109:100]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24891 = n24861 ? n24546 : n24890;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24892 = data_array[119:110]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24893 = n24862 ? n24546 : n24892;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24894 = data_array[129:120]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24895 = n24863 ? n24546 : n24894;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24896 = data_array[139:130]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24897 = n24864 ? n24546 : n24896;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24898 = data_array[149:140]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24899 = n24865 ? n24546 : n24898;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24900 = data_array[159:150]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24901 = n24866 ? n24546 : n24900;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24902 = data_array[169:160]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24903 = n24867 ? n24546 : n24902;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24904 = data_array[179:170]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24905 = n24868 ? n24546 : n24904;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24906 = data_array[189:180]; // extract
  // upstream/rtl/VM2413/outputmemory:101
  assign n24907 = n24869 ? n24546 : n24906;
  // upstream/rtl/VM2413/outputmemory:101
  assign n24908 = {n24907, n24905, n24903, n24901, n24899, n24897, n24895, n24893, n24891, n24889, n24887, n24885, n24883, n24881, n24879, n24877, n24875, n24873, n24871};
  // upstream/rtl/VM2413/outputmemory:103
  assign n24910 = {130'bX, data_array};
  // upstream/rtl/VM2413/outputmemory:103
  assign n24911 = n24910[n24553 * 10 +: 10]; //(Bmux)
  // upstream/rtl/VM2413/outputmemory:103
  assign n24913 = {130'bX, data_array};
  // upstream/rtl/VM2413/outputmemory:103
  assign n24914 = n24913[n24566 * 10 +: 10]; //(Bmux)
  // upstream/rtl/VM2413/outputmemory:104
  assign n24916 = {130'bX, data_array};
  // upstream/rtl/VM2413/outputmemory:104
  assign n24917 = n24916[n24580 * 10 +: 10]; //(Bmux)
endmodule
