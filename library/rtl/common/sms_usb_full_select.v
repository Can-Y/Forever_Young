// FCLK0: register FULL before crossing into the existing scaler synchronizer.
// When the ABI32 producer is invalid, reset, or timed out, retain PS GPIO mode.
module sms_usb_full_select(input wire clk,reset,input wire [31:0] legacy_cart_ctl,input wire [7:0] control,input wire usb_alive,output wire [31:0] cart_ctl);
 reg full_mode;
 wire valid = control[2] && (control[7:4] == 4'd2);
 always @(posedge clk) begin
  if (reset || !valid || !usb_alive) full_mode <= legacy_cart_ctl[30];
  else full_mode <= control[1];
 end
 assign cart_ctl = {legacy_cart_ctl[31],full_mode,legacy_cart_ctl[29:0]};
endmodule
