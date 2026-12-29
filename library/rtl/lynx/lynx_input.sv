// Input levels before Suzy's own SPRSYS handedness adjustment.
module lynx_input (
    input wire [31:0] buttons,
    input wire [1:0] rotation,
    output wire key_a, key_b, option1, option2, key_pause,
    output wire joy_up, joy_down, joy_left, joy_right
);
    assign {key_pause,option1,key_b,key_a} = buttons[3:0];
    assign option2 = buttons[9];
    wire up = buttons[4], down = buttons[5], left = buttons[6], right = buttons[7];
    assign {joy_up,joy_down,joy_left,joy_right} =
        rotation == 1 ? {left,right,down,up} :
        rotation == 2 ? {right,left,up,down} : {up,down,left,right};
endmodule
