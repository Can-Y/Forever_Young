// Decode the documented 0..8 event values to held NES button levels.
// 0 press, 1 release, 5/6 long press; click/repeat/none do not change level.
module joystick_decode(
 input wire clk, reset, sample, timeout,
 input wire [7:0] x,y,a,b,c,d,
 output reg [7:0] buttons
);
 function automatic event_level(input current, input [7:0] event_value);
  case(event_value)
   0,5,6: event_level=1'b1;
   1: event_level=1'b0;
   default: event_level=current;
  endcase
 endfunction
 always @(posedge clk) begin
  if(reset || timeout) buttons<=0;
  else if(sample) begin
   // Module C is physical A; module A is physical Y on this controller.
   buttons[0]<=event_level(buttons[0],c);
   buttons[1]<=event_level(buttons[1],b);
   buttons[2]<=event_level(buttons[2],a);
   buttons[3]<=event_level(buttons[3],d);
   buttons[6]<=buttons[6] ? x<96 : x<64;
   buttons[7]<=buttons[7] ? x>160 : x>192;
   buttons[4]<=buttons[4] ? y>160 : y>192;
   buttons[5]<=buttons[5] ? y<96 : y<64;
  end
 end
endmodule
