// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module audiomix_Brtl
  (input  clk,
   input  [15:0] audio_in_l1,
   input  [15:0] audio_in_l2,
   input  [15:0] audio_in_r1,
   input  [15:0] audio_in_r2,
   output reg [15:0] audio_l,
   output reg [15:0] audio_r,
   output ss_phase_out,
   input  ss_phase_in,
   input  ss_phase_set);
  // Copyright 2020 Alastair M. Robinson. TV11 time-multiplexed mixer.
  reg toggle=0;
  wire phase=ss_phase_set ? ss_phase_in : toggle;
  wire [15:0] a=phase ? audio_in_r1 : audio_in_l1;
  wire [15:0] b=phase ? audio_in_r2 : audio_in_l2;
  wire [16:0] sum={a[15],a}+{b[15],b};
  // Preserve this revision's overflow convention, including negative sums.
  wire [15:0] clipped=(sum[16]^sum[15]) ? {16{sum[16]}} : sum[15:0];
  assign ss_phase_out=toggle;
  always @(posedge clk) begin
    if (phase) audio_r<=clipped;
    else audio_l<=clipped;
    toggle<=~phase;
  end
endmodule
