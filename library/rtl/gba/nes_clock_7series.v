// 100 MHz to 21.4772727 MHz for NTSC NES; VCO 1181.25 MHz.
// All reset requests asynchronously assert; core reset releases only after lock.
module nes_clock_7series(input wire clk100,reset_in,
 (* X_INTERFACE_PARAMETER="FREQ_HZ 21477273, ASSOCIATED_RESET core_reset" *) output wire core_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire core_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) output wire core_resetn,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire core_lock_reset);
 wire feedback,feedback_buf,clk_raw,locked;
 (* ASYNC_REG="TRUE" *) reg [2:0] system_reset_sync;
 (* ASYNC_REG="TRUE" *) reg [2:0] lock_reset_sync;
 MMCME2_BASE #(.BANDWIDTH("OPTIMIZED"),.CLKIN1_PERIOD(10.0),
  .DIVCLK_DIVIDE(2),.CLKFBOUT_MULT_F(23.625),.CLKOUT0_DIVIDE_F(55.0),
  .STARTUP_WAIT("FALSE")) mmcm(
  .CLKIN1(clk100),.RST(reset_in),.PWRDWN(1'b0),.CLKFBIN(feedback_buf),.CLKFBOUT(feedback),
  .CLKOUT0(clk_raw),.LOCKED(locked),.CLKFBOUTB(),.CLKOUT0B(),.CLKOUT1(),.CLKOUT1B(),
  .CLKOUT2(),.CLKOUT2B(),.CLKOUT3(),.CLKOUT3B(),.CLKOUT4(),.CLKOUT5(),.CLKOUT6());
 BUFG fb_buf(.I(feedback),.O(feedback_buf));
 BUFG clk_buf(.I(clk_raw),.O(core_clk));
 always @(posedge core_clk or posedge reset_in)
  if(reset_in) system_reset_sync<=3'b111;else system_reset_sync<={system_reset_sync[1:0],1'b0};
 always @(posedge core_clk or negedge locked)
  if(!locked) lock_reset_sync<=3'b111;else lock_reset_sync<={lock_reset_sync[1:0],1'b0};
 assign core_reset=system_reset_sync[2] | lock_reset_sync[2];
 assign core_resetn=~core_reset;
 // Separate source for downstream reset synchronizers; reset_in has its own
 // independent path there. Never use this signal alone to reset the core.
 assign core_lock_reset=lock_reset_sync[2];
endmodule
