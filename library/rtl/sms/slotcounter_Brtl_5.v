// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module slotcounter_Brtl_5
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
  wire n9680;
  wire n9681;
  wire [31:0] n9685;
  wire [6:0] n9686;
  wire [31:0] n9687;
  wire n9689;
  wire [6:0] n9690;
  wire [31:0] n9691;
  wire [31:0] n9693;
  wire [6:0] n9694;
  wire [6:0] n9695;
  wire [31:0] n9696;
  wire [31:0] n9698;
  wire [31:0] n9700;
  wire [6:0] n9701;
  wire [6:0] n9702;
  wire n9704;
  reg [6:0] n9705;
  wire [6:0] n9706;
  wire n9707;
  wire n9710;
  wire n9712;
  wire [6:0] n9714;
  wire [6:0] n9716;
  wire [6:0] n9717;
  wire n9718;
  wire [1:0] n9731;
  wire [4:0] n9732;
  localparam n9733 = 1'b1;
  reg [6:0] n9734;
  reg [31:0] n9735;
  assign slot = n9732; //(module output)
  assign stage = n9731; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = n9733; //(module output)
  // upstream/rtl/VM2413/slotcounter:65
  assign ff_count = n9734; // (signal)
  // upstream/rtl/VM2413/slotcounter:66
  assign ss_local_data = n9735;
  initial
    n9735 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9680 = ss_read | ss_write;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9681 = n9680 & ss_hold;
  // upstream/rtl/VM2413/slotcounter:93
  assign n9685 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9686 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9687 = {25'b0, n9686};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9689 = $signed(n9687) >= $signed(32'b00000000000000000000000000000101);
  // upstream/rtl/VM2413/slotcounter:94
  assign n9690 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9691 = {25'b0, n9690};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9693 = n9691 - 32'b00000000000000000000000000000101;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9694 = n9693[6:0];  // trunc
  // upstream/rtl/VM2413/slotcounter:94
  assign n9695 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9696 = {25'b0, n9695};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9698 = n9696 + 32'b00000000000000000000000001001000;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9700 = n9698 - 32'b00000000000000000000000000000101;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9701 = n9700[6:0];  // trunc
  // upstream/rtl/VM2413/slotcounter:94
  assign n9702 = n9689 ? n9694 : n9701;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9704 = n9685 == 32'b00000000000000000000000001001110;
  // upstream/rtl/VM2413/slotcounter:93
  always @*
    case (n9704)
      1'b1: n9705 = n9702;
      default: n9705 = ff_count;
    endcase
  // upstream/rtl/VM2413/slotcounter:84
  assign n9706 = n9707 ? n9705 : ff_count;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9707 = ss_write & n9681;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9710 = ~ss_hold;
  // upstream/rtl/VM2413/slotcounter:103
  assign n9712 = ff_count == 7'b1000111;
  // upstream/rtl/VM2413/slotcounter:106
  assign n9714 = ff_count + 7'b0000001;
  // upstream/rtl/VM2413/slotcounter:103
  assign n9716 = n9712 ? 7'b0000000 : n9714;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9717 = n9718 ? n9716 : n9706;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9718 = clkena & n9710;
  // upstream/rtl/VM2413/slotcounter:116
  assign n9731 = ff_count[1:0]; // extract
  // upstream/rtl/VM2413/slotcounter:117
  assign n9732 = ff_count[6:2]; // extract
  // upstream/rtl/VM2413/slotcounter:81
  always @(posedge clk or posedge reset)
    if (reset)
      n9734 <= 7'b1000010;
    else
      n9734 <= n9717;
  // upstream/rtl/VM2413/slotcounter:81
  always @(posedge clk or posedge reset)
    if (reset)
      n9735 <= 32'b00000000000000000000000000000000;
    else
      n9735 <= 32'b00000000000000000000000000000000;
endmodule
