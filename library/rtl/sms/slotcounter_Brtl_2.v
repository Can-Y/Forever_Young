// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module slotcounter_Brtl_2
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
  wire n9614;
  wire n9615;
  wire [31:0] n9619;
  wire [6:0] n9620;
  wire [31:0] n9621;
  wire n9623;
  wire [6:0] n9624;
  wire [31:0] n9625;
  wire [31:0] n9627;
  wire [6:0] n9628;
  wire [6:0] n9629;
  wire [31:0] n9630;
  wire [31:0] n9632;
  wire [31:0] n9634;
  wire [6:0] n9635;
  wire [6:0] n9636;
  wire n9638;
  reg [6:0] n9639;
  wire [6:0] n9640;
  wire n9641;
  wire n9644;
  wire n9646;
  wire [6:0] n9648;
  wire [6:0] n9650;
  wire [6:0] n9651;
  wire n9652;
  wire [1:0] n9665;
  wire [4:0] n9666;
  localparam n9667 = 1'b1;
  reg [6:0] n9668;
  reg [31:0] n9669;
  assign slot = n9666; //(module output)
  assign stage = n9665; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = n9667; //(module output)
  // upstream/rtl/VM2413/slotcounter:65
  assign ff_count = n9668; // (signal)
  // upstream/rtl/VM2413/slotcounter:66
  assign ss_local_data = n9669;
  initial
    n9669 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9614 = ss_read | ss_write;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9615 = n9614 & ss_hold;
  // upstream/rtl/VM2413/slotcounter:93
  assign n9619 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9620 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9621 = {25'b0, n9620};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9623 = $signed(n9621) >= $signed(32'b00000000000000000000000000000010);
  // upstream/rtl/VM2413/slotcounter:94
  assign n9624 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9625 = {25'b0, n9624};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9627 = n9625 - 32'b00000000000000000000000000000010;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9628 = n9627[6:0];  // trunc
  // upstream/rtl/VM2413/slotcounter:94
  assign n9629 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9630 = {25'b0, n9629};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9632 = n9630 + 32'b00000000000000000000000001001000;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9634 = n9632 - 32'b00000000000000000000000000000010;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9635 = n9634[6:0];  // trunc
  // upstream/rtl/VM2413/slotcounter:94
  assign n9636 = n9623 ? n9628 : n9635;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9638 = n9619 == 32'b00000000000000000000000001001110;
  // upstream/rtl/VM2413/slotcounter:93
  always @*
    case (n9638)
      1'b1: n9639 = n9636;
      default: n9639 = ff_count;
    endcase
  // upstream/rtl/VM2413/slotcounter:84
  assign n9640 = n9641 ? n9639 : ff_count;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9641 = ss_write & n9615;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9644 = ~ss_hold;
  // upstream/rtl/VM2413/slotcounter:103
  assign n9646 = ff_count == 7'b1000111;
  // upstream/rtl/VM2413/slotcounter:106
  assign n9648 = ff_count + 7'b0000001;
  // upstream/rtl/VM2413/slotcounter:103
  assign n9650 = n9646 ? 7'b0000000 : n9648;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9651 = n9652 ? n9650 : n9640;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9652 = clkena & n9644;
  // upstream/rtl/VM2413/slotcounter:116
  assign n9665 = ff_count[1:0]; // extract
  // upstream/rtl/VM2413/slotcounter:117
  assign n9666 = ff_count[6:2]; // extract
  // upstream/rtl/VM2413/slotcounter:81
  always @(posedge clk or posedge reset)
    if (reset)
      n9668 <= 7'b1000101;
    else
      n9668 <= n9651;
  // upstream/rtl/VM2413/slotcounter:81
  always @(posedge clk or posedge reset)
    if (reset)
      n9669 <= 32'b00000000000000000000000000000000;
    else
      n9669 <= 32'b00000000000000000000000000000000;
endmodule
