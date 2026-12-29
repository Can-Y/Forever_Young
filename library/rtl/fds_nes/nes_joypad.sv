// buttons[7:0]: Right, Left, Down, Up, Start, Select, B, A.
module nes_joypad(input wire clk,reset,strobe,joy_clock,input wire [7:0] buttons,output wire serial);
 reg [7:0] shift; reg previous_clock;
 assign serial=shift[0];
 always @(posedge clk) begin
  if(reset) begin shift<=0;previous_clock<=0;end
  else begin
   if(strobe) shift<=buttons;
   else if(previous_clock && !joy_clock) shift<={1'b1,shift[7:1]};
   previous_clock<=joy_clock;
  end
 end
endmodule
