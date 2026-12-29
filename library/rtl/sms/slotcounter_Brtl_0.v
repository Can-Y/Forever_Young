// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module slotcounter_Brtl_0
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
  wire n9540;
  wire n9541;
  wire [31:0] n9542;
  wire n9544;
  reg [6:0] n9546;
  wire [6:0] n9548;
  wire [31:0] n9549;
  wire [6:0] n9550;
  wire [31:0] n9551;
  wire n9553;
  wire [6:0] n9554;
  wire [31:0] n9555;
  wire [31:0] n9557;
  wire [6:0] n9558;
  wire [6:0] n9559;
  wire [31:0] n9560;
  wire [31:0] n9562;
  wire [31:0] n9564;
  wire [6:0] n9565;
  wire [6:0] n9566;
  wire n9568;
  reg [6:0] n9569;
  wire [6:0] n9570;
  wire n9571;
  wire [6:0] n9574;
  localparam [31:0] n9575 = 32'b00000000000000000000000000000000;
  wire [24:0] n9576;
  wire [31:0] n9577;
  wire n9578;
  wire n9580;
  wire [6:0] n9582;
  wire [6:0] n9584;
  wire [6:0] n9585;
  wire n9586;
  wire [1:0] n9599;
  wire [4:0] n9600;
  localparam n9601 = 1'b1;
  reg [6:0] n9602;
  reg [31:0] n9603;
  assign slot = n9600; //(module output)
  assign stage = n9599; //(module output)
  assign ss_rdata = ss_local_data; //(module output)
  assign ss_initialized = n9601; //(module output)
  // upstream/rtl/VM2413/slotcounter:65
  assign ff_count = n9602; // (signal)
  // upstream/rtl/VM2413/slotcounter:66
  assign ss_local_data = n9603;
  initial
    n9603 = 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9540 = ss_read | ss_write;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9541 = n9540 & ss_hold;
  // upstream/rtl/VM2413/slotcounter:88
  assign n9542 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/slotcounter:89
  assign n9544 = n9542 == 32'b00000000000000000000000001001110;
  // upstream/rtl/VM2413/slotcounter:88
  always @*
    case (n9544)
      1'b1: n9546 = ff_count;
      default: n9546 = 7'b0000000;
    endcase
  // upstream/rtl/VM2413/slotcounter:87
  assign n9548 = ss_read ? n9546 : 7'b0000000;
  // upstream/rtl/VM2413/slotcounter:93
  assign n9549 = {24'b0, ss_addr};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9550 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9551 = {25'b0, n9550};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9553 = $signed(n9551) >= $signed(32'b00000000000000000000000000000000);
  // upstream/rtl/VM2413/slotcounter:94
  assign n9554 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9555 = {25'b0, n9554};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9557 = n9555 - 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9558 = n9557[6:0];  // trunc
  // upstream/rtl/VM2413/slotcounter:94
  assign n9559 = ss_wdata[6:0]; // extract
  // upstream/rtl/VM2413/slotcounter:94
  assign n9560 = {25'b0, n9559};  // uext
  // upstream/rtl/VM2413/slotcounter:94
  assign n9562 = n9560 + 32'b00000000000000000000000001001000;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9564 = n9562 - 32'b00000000000000000000000000000000;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9565 = n9564[6:0];  // trunc
  // upstream/rtl/VM2413/slotcounter:94
  assign n9566 = n9553 ? n9558 : n9565;
  // upstream/rtl/VM2413/slotcounter:94
  assign n9568 = n9549 == 32'b00000000000000000000000001001110;
  // upstream/rtl/VM2413/slotcounter:93
  always @*
    case (n9568)
      1'b1: n9569 = n9566;
      default: n9569 = ff_count;
    endcase
  // upstream/rtl/VM2413/slotcounter:84
  assign n9570 = n9571 ? n9569 : ff_count;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9571 = ss_write & n9541;
  // upstream/rtl/VM2413/slotcounter:84
  assign n9574 = n9541 ? n9548 : 7'b0000000;
  // upstream/rtl/VM2413/slotcounter:74
  assign n9576 = n9575[31:7]; // extract
  // upstream/rtl/VM2413/slotcounter:74
  assign n9577 = {n9576, n9574};
  // upstream/rtl/VM2413/slotcounter:100
  assign n9578 = ~ss_hold;
  // upstream/rtl/VM2413/slotcounter:103
  assign n9580 = ff_count == 7'b1000111;
  // upstream/rtl/VM2413/slotcounter:106
  assign n9582 = ff_count + 7'b0000001;
  // upstream/rtl/VM2413/slotcounter:103
  assign n9584 = n9580 ? 7'b0000000 : n9582;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9585 = n9586 ? n9584 : n9570;
  // upstream/rtl/VM2413/slotcounter:100
  assign n9586 = clkena & n9578;
  // upstream/rtl/VM2413/slotcounter:116
  assign n9599 = ff_count[1:0]; // extract
  // upstream/rtl/VM2413/slotcounter:117
  assign n9600 = ff_count[6:2]; // extract
  // upstream/rtl/VM2413/slotcounter:81
  always @(posedge clk or posedge reset)
    if (reset)
      n9602 <= 7'b1000111;
    else
      n9602 <= n9585;
  // upstream/rtl/VM2413/slotcounter:81
  always @(posedge clk or posedge reset)
    if (reset)
      n9603 <= 32'b00000000000000000000000000000000;
    else
      n9603 <= n9577;
endmodule
