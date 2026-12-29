// TV24 Game Boy. Derived from gbc_snd via GHDL 6; see STATUS.md for provenance.
module tv24_gb_apu_dac
  (input  clk,
   input  ce,
   input  dac_en,
   input  dac_invert,
   input  [3:0] dac_input,
   output [8:0] dac_output);
  wire [6:0] dac_decay_timer;
  wire [8:0] dac_analog;
  wire [31:0] n2954;
  wire n2956;
  wire [31:0] n2957;
  wire [31:0] n2959;
  wire [6:0] n2960;
  wire [6:0] n2962;
  wire [6:0] n2964;
  wire [3:0] n2977;
  wire [8:0] n2979;
  wire [4:0] n2981;
  wire [8:0] n2983;
  wire [8:0] n2984;
  wire [31:0] n2985;
  wire n2987;
  wire n2989;
  wire [8:0] n2991;
  wire n2993;
  wire [8:0] n2995;
  wire [8:0] n2996;
  wire [8:0] n2997;
  wire [8:0] n2998;
  wire [8:0] n2999;
  wire [6:0] n3002;
  reg [6:0] n3003;
  wire [8:0] n3004;
  reg [8:0] n3005;
  assign dac_output = dac_analog; //(module output)
  assign dac_decay_timer = n3003;
  assign dac_analog = n3005; // (signal)
  assign n2954 = {25'b0, dac_decay_timer};  // uext
  assign n2956 = $signed(n2954) > $signed(32'b00000000000000000000000000000000);
  assign n2957 = {25'b0, dac_decay_timer};  // uext
  assign n2959 = n2957 - 32'b00000000000000000000000000000001;
  assign n2960 = n2959[6:0];  // trunc
  assign n2962 = n2956 ? n2960 : 7'b1100100;
  assign n2964 = dac_en ? 7'b1100100 : n2962;
  assign n2977 = dac_input ^ 4'b0111;
  assign n2979 = {n2977, 5'b00000};
  assign n2981 = {1'b0, dac_input};
  assign n2983 = {n2981, 4'b0000};
  assign n2984 = dac_invert ? n2979 : n2983;
  assign n2985 = {25'b0, dac_decay_timer};  // uext
  assign n2987 = n2985 == 32'b00000000000000000000000000000000;
  assign n2989 = $signed(dac_analog) < $signed(9'b000000000);
  assign n2991 = dac_analog + 9'b000000001;
  assign n2993 = $signed(dac_analog) > $signed(9'b000000000);
  assign n2995 = dac_analog - 9'b000000001;
  assign n2996 = n2993 ? n2995 : dac_analog;
  assign n2997 = n2989 ? n2991 : n2996;
  assign n2998 = n2987 ? n2997 : dac_analog;
  assign n2999 = dac_en ? n2984 : n2998;
  assign n3002 = ce ? n2964 : dac_decay_timer;
  always @(posedge clk)
    n3003 <= n3002;
  initial
    n3003 = 7'b0000000;
  assign n3004 = ce ? n2999 : dac_analog;
  always @(posedge clk)
    n3005 <= n3004;
endmodule
