`timescale 1ns/1ps
// Internal AES decode for the MiSTer joystick_0 layout.
//
// neogeo_usb_abi32 combines the low 11 bits of the PS 32-bit snapshot
// with the separate control heartbeat before invoking this decoder.
//   [7:0]  shared eight-bit pad prefix, identical to NES/GB/GBA
//          A=0, B=1, Select=2, Start=3, Up=4, Down=5, Left=6, Right=7
//   [8]    C
//   [9]    D
//   [10]   Reserved, ignored in AES mode
//   [11]   PS heartbeat toggle (the deployed app toggles it every 100 ms)
//
// Output joystick_0[15:0], the layout this core expects (upstream neogeo.sv):
//   [3:0]  {Up, Down, Left, Right}, bit 0 is Right
//   [7:4]  A, B, C, D
//   [8]    Start    (STATUS_B bit 0)
//   [9]    Select   (STATUS_B bit 1)
//   [10]   Reserved, ignored in AES mode
//   [15:11] zero. A/B/C/D select logic and the A+B / C+D shortcuts live in
//          the upstream core and are not reproduced here.
//
// If the heartbeat stops toggling for TIMEOUT_CYCLES the pad is released, so
// a crashed or unplugged PS application cannot leave a direction held. The
// output is registered; TIMEOUT_CYCLES must be set for the actual core clock
// (50_000_000 is about 1.04 s at 48 MHz).
// Select/Start assignment follows STATUS_B bit 0 = Start, bit 1 = Select and
// was verified on the simulated 68000 bus.
module neogeo_usb_buttons #(
 parameter integer TIMEOUT_CYCLES=50000000
)(
 input wire clk,reset,input wire [11:0] buttons,output reg [15:0] joystick
);
 // Power-up values matter: the shell reset is synchronised with INIT_SYNC_FF=0,
 // so the core domain can run a few clocks before reset is definitively low.
 reg hb_meta=0,hb_sync=0,hb_last=0;
 reg [31:0] idle_count=0;
 reg stale=0;
 reg [9:0] held=0;
 always @(posedge clk) begin
  hb_meta<=buttons[11];
  hb_sync<=hb_meta;
 end
 always @(posedge clk) begin
  if(reset) begin
   hb_last<=hb_sync;idle_count<=0;stale<=0;
  end else if(hb_sync!=hb_last) begin
   hb_last<=hb_sync;idle_count<=0;stale<=0;
  end else if(idle_count>=TIMEOUT_CYCLES) begin
   stale<=1;
  end else begin
   idle_count<=idle_count+1;
  end
 end
 always @(posedge clk) begin
  if(reset) held<=0;
  else held<=stale?10'd0:buttons[9:0];
 end
 always @(posedge clk) begin
  if(reset) joystick<=16'd0;
  else joystick<={6'b0,held[2],held[3],held[9],held[8],
                  held[1],held[0],held[4],held[5],held[6],held[7]};
 end
endmodule
