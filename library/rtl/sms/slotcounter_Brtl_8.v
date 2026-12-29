// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module slotcounter_Brtl_8
  (input  clk,
   input  reset,
   input  clkena,
   output [4:0] slot,
   output [1:0] stage,
   input  ss_hold,
   input  [7:0] ss_addr,
   input  ss_read,
   input  ss_write,
   input  [31:0] ss_wdata,
   output [31:0] ss_rdata,
   output ss_initialized);
  wire [6:0] ff_count;
  wire [31:0] ss_local_data;
  wire n9746;
  wire n9747;
  wire [31:0] n9751;
  wire [6:0] n9752;
  wire [31:0] n9753;
  wire n9755;
  wire [6:0] n9756;
  wire [31:0] n9757;
  wire [31:0] n9759;
  wire [6:0] n9760;
  wire [6:0] n9761;
  wire [31:0] n9762;
  wire [31:0] n9764;
  wire [31:0] n9766;
  wire [6:0] n9767;
  wire [6:0] n9768;
  wire n9770;
  reg [6:0] n9771;
  wire [6:0] n9772;
  wire n9773;
  wire n9776;
  wire n9778;
  wire [6:0] n9780;
  wire [6:0] n9782;
  wire [6:0] n9783;
  wire n9784;
  wire [1:0] n9797;
  wire [4:0] n9798;
  localparam n9799 = 1'b1;
  reg [6:0] n9800;
  reg [31:0] n9801;
  assign slot = n9798; //(module output)
  assign stage = n9797; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = n9799; //(module output)
  // upstream/rtl/VM2413/slotcounter:65
  assign ff_count = n9800; // (signal)
  // upstream/rtl/VM2413/slotcounter:66
  assign ss_local_data = n9801;
  initial
    n9801 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9746 = ss_read | ss_write;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9747 = n9746 & ss_hold;
  // upstream/rtl/VM2413/slotcounter:93
  assign n9751 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9752 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9753 = {25'b0, n9752};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9755 = $signed(n9753) >= $signed(32'b00000000000000000000000000001000);
  // upstream/rtl/VM2413/slotcounter:94
  assign n9756 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9757 = {25'b0, n9756};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9759 = n9757 - 32'b00000000000000000000000000001000;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9760 = n9759[6:0];  // trunc
  // upstream/rtl/VM2413/slotcounter:94
  assign n9761 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9762 = {25'b0, n9761};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9764 = n9762 + 32'b00000000000000000000000001001000;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9766 = n9764 - 32'b00000000000000000000000000001000;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9767 = n9766[6:0];  // trunc
  // upstream/rtl/VM2413/slotcounter:94
  assign n9768 = n9755 ? n9760 : n9767;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9770 = n9751 == 32'b00000000000000000000000001001110;
  // upstream/rtl/VM2413/slotcounter:93
  always @*
    case (n9770)
      1'b1: n9771 = n9768;
      default: n9771 = ff_count;
    endcase
  // upstream/rtl/VM2413/slotcounter:84
  assign n9772 = n9773 ? n9771 : ff_count;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9773 = ss_write & n9747;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9776 = ~ss_hold;
  // upstream/rtl/VM2413/slotcounter:103
  assign n9778 = ff_count == 7'b1000111;
  // upstream/rtl/VM2413/slotcounter:106
  assign n9780 = ff_count + 7'b0000001;
  // upstream/rtl/VM2413/slotcounter:103
  assign n9782 = n9778 ? 7'b0000000 : n9780;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9783 = n9784 ? n9782 : n9772;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9784 = clkena & n9776;
  // upstream/rtl/VM2413/slotcounter:116
  assign n9797 = ff_count[1:0]; // extract
  // upstream/rtl/VM2413/slotcounter:117
  assign n9798 = ff_count[6:2]; // extract
  // upstream/rtl/VM2413/slotcounter:81
  always @(posedge clk or posedge reset)
    if (reset)
      n9800 <= 7'b0111111;
    else
      n9800 <= n9783;
  // upstream/rtl/VM2413/slotcounter:81
  always @(posedge clk or posedge reset)
    if (reset)
      n9801 <= 32'b00000000000000000000000000000000;
    else
      n9801 <= 32'b00000000000000000000000000000000;
endmodule
