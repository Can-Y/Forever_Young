`timescale 1ns/1ps
// ABI32 USB input receiver for PSX (PS FCLK0 domain).
// Keeps exact TV11 ABI32 handshake (control[2] && control[7:4]==4'd2 plus
// heartbeat toggle on control[0]) while preserving 17 PS1 pad bits instead
// of truncating to 9 bits. Falls back to physical buttons on USB timeout.
module psx_usb_abi32 #(
   parameter integer TIMEOUT_CYCLES = 50000000
) (
   input  wire        clk,
   input  wire        reset,
   input  wire [8:0]  physical,
   input  wire [31:0] buttons32,
   input  wire [7:0]  control,
   output reg  [16:0] selected,
   output reg         usb_alive
);
   localparam integer CW = (TIMEOUT_CYCLES < 2) ? 1 : $clog2(TIMEOUT_CYCLES + 1);
   wire valid = control[2] && (control[7:4] == 4'd2);
   reg [CW-1:0] elapsed;
   reg last_heartbeat;

   always @(posedge clk) begin
      if (reset || !valid) begin
         elapsed        <= 0;
         last_heartbeat <= control[0];
         usb_alive      <= 1'b0;
         selected       <= {8'd0, physical};
      end else begin
         selected <= {8'd0, physical} | (usb_alive ? buttons32[16:0] : 17'd0);
         if (control[0] != last_heartbeat) begin
            last_heartbeat <= control[0];
            elapsed        <= 0;
            usb_alive      <= 1'b1;
         end else if (usb_alive) begin
            if (elapsed == TIMEOUT_CYCLES - 1) begin
               elapsed   <= 0;
               usb_alive <= 1'b0;
            end else begin
               elapsed <= elapsed + 1'b1;
            end
         end
      end
   end
endmodule
