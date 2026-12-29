// Each physical button/direction is independent. Two destination-clock
// synchronizers reduce metastability risk; combinations may settle on
// adjacent cycles and must not be treated as an atomic command word.
module sms_button_cdc(input wire core_clk,input wire [8:0] joystick_state,output wire [15:0] buttons);
 (* ASYNC_REG="TRUE" *) reg [8:0] meta=0,stable=0;
 always @(posedge core_clk)begin meta<=joystick_state;stable<=meta;end
 assign buttons={7'b0,stable[0],stable[7:2],1'b0,stable[1]};
endmodule
