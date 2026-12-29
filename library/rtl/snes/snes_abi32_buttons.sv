// Split32 logical buttons use the shared controller positions. Home is not
// an SNES button. P2 uses the high halfword.
module snes_abi32_buttons(
 input wire [31:0] buttons,
 output wire [15:0] buttons_p1, buttons_p2
);
 assign buttons_p1 = {4'b0, buttons[10], buttons[9], buttons[12],
                       buttons[1], buttons[7:2], buttons[11], buttons[0]};
 assign buttons_p2 = {4'b0, buttons[26], buttons[25], buttons[28],
                       buttons[17], buttons[23:18], buttons[27], buttons[16]};
endmodule

// GPIO and this guard share the control clock. Heartbeat must toggle at least
// once after reset/invalid control and periodically thereafter.
module snes_abi32_guard #(parameter integer TIMEOUT_CYCLES=50000000)(
 input wire clk, reset,
 input wire [31:0] buttons,
 input wire [7:0] control,
 output wire [31:0] guarded,
 output reg alive
);
 localparam integer CW = TIMEOUT_CYCLES < 2 ? 1 : $clog2(TIMEOUT_CYCLES+1);
 reg [CW-1:0] elapsed;
 reg last_heartbeat;
 wire valid = control[2] && control[7:4] == 4'd2;
 always @(posedge clk) begin
  if (reset || !valid) begin
   elapsed <= 0; last_heartbeat <= control[0]; alive <= 0;
  end else if (control[0] != last_heartbeat) begin
   last_heartbeat <= control[0]; elapsed <= 0; alive <= 1;
  end else if (alive) begin
   if (elapsed == TIMEOUT_CYCLES-1) begin elapsed <= 0; alive <= 0; end
   else elapsed <= elapsed + 1'b1;
  end
 end
 assign guarded = (!reset && valid && alive) ? buttons : 32'b0;
endmodule
