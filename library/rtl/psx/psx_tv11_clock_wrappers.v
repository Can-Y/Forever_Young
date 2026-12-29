`timescale 1ns/1ps
// Verilog BD wrappers for PSX MMCMs (replaces sms_clock_monitor_0 and
// sms_static_clock_0 while keeping total TV11 MMCME2_ADV count at 3 / 4).
module psx_core_clock_bd(
   input  wire clk100,
   input  wire reset_in,
   (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 core_clk CLK", X_INTERFACE_PARAMETER="FREQ_HZ 33873457" *)  output wire core_clk,
   (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 clk2x CLK",    X_INTERFACE_PARAMETER="FREQ_HZ 67746914" *)  output wire clk2x,
   (* X_INTERFACE_INFO="xilinx.com:signal:clock:1.0 clk3x CLK",    X_INTERFACE_PARAMETER="FREQ_HZ 101620370" *) output wire clk3x,
   (* X_INTERFACE_IGNORE="true" *)                 output wire clock_locked
);
   psx_core_mmcm u_mmcm (
      .clk_in_100(clk100),
      .reset(reset_in),
      .clk1x(core_clk),
      .clk2x(clk2x),
      .clk3x(clk3x),
      .locked(clock_locked)
   );
endmodule

module psx_vid_clock_bd(
   input  wire clk100,
   input  wire reset_in,
   (* X_INTERFACE_PARAMETER="FREQ_HZ 53693182" *) output wire core_clk,
   (* X_INTERFACE_IGNORE="true" *)                output wire clock_locked
);
   psx_vid_mmcm u_mmcm (
      .clk_in_100(clk100),
      .reset(reset_in),
      .clkvid(core_clk),
      .locked(clock_locked)
   );
endmodule
