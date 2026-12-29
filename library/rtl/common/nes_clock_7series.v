// 100 MHz to 21.4772727 MHz for NTSC NES; VCO 1181.25 MHz.
// All reset requests asynchronously assert; core reset releases only after lock.
module nes_clock_7series(input wire clk100,reset_in,
 (* X_INTERFACE_PARAMETER="FREQ_HZ 21477273, ASSOCIATED_RESET core_reset" *) output wire core_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire core_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) output wire core_resetn);
 wire feedback,feedback_buf,clk_raw,locked;
 reg [2:0] reset_pipe;
 MMCME2_BASE #(.BANDWIDTH("OPTIMIZED"),.CLKIN1_PERIOD(10.0),
  .DIVCLK_DIVIDE(2),.CLKFBOUT_MULT_F(23.625),.CLKOUT0_DIVIDE_F(55.0),
  .STARTUP_WAIT("FALSE")) mmcm(
  .CLKIN1(clk100),.RST(reset_in),.PWRDWN(1'b0),.CLKFBIN(feedback_buf),.CLKFBOUT(feedback),
  .CLKOUT0(clk_raw),.LOCKED(locked),.CLKFBOUTB(),.CLKOUT0B(),.CLKOUT1(),.CLKOUT1B(),
  .CLKOUT2(),.CLKOUT2B(),.CLKOUT3(),.CLKOUT3B(),.CLKOUT4(),.CLKOUT5(),.CLKOUT6());
 BUFG fb_buf(.I(feedback),.O(feedback_buf));
 BUFG clk_buf(.I(clk_raw),.O(core_clk));
 always @(posedge core_clk or posedge reset_in or negedge locked)
  if(reset_in || !locked) reset_pipe<=3'b111;else reset_pipe<={reset_pipe[1:0],1'b0};
 assign core_reset=reset_pipe[2];
 assign core_resetn=~core_reset;
endmodule
