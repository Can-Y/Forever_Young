// Emakefun I2C joystick polling bridge. Same-clock nine-bit held levels:
// bit 8 joystick click, bits 7..0 = Right Left Down Up Start Select B A.
module joystick_interface(
 input wire clk,reset,
 inout wire joystick_scl,joystick_sda,
 output wire [8:0] state
);
 wire [7:0] x,y,a,b,c,d,ok,buttons;
 wire sample,failed;
 reg ok_level;
 joystick_i2c #(.DIVIDER(1000),.RETRY_TICKS(625),.STRETCH_LIMIT(2000)) reader(
  .clk(clk),.reset(reset),.scl(joystick_scl),.sda(joystick_sda),
  .sample(sample),.failed(failed),.x(x),.y(y),.a(a),.b(b),.c(c),.d(d),.ok(ok));
 joystick_decode decoder(.clk(clk),.reset(reset),.sample(sample),.timeout(failed),
  .x(x),.y(y),.a(a),.b(b),.c(c),.d(d),.buttons(buttons));
 always @(posedge clk) begin
  if(reset || failed) ok_level<=0;
  else if(sample) case(ok)
   0,5,6:ok_level<=1;
   1:ok_level<=0;
   default:ok_level<=ok_level;
  endcase
 end
 assign state={ok_level,buttons};
endmodule
