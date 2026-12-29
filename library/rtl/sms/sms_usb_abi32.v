// ABI32 USB input in the PS FCLK0 domain. Button levels are independent;
// selected is registered before the existing destination-domain synchronizers.
module sms_usb_abi32 #(
    parameter integer TIMEOUT_CYCLES = 50000000
) (
    input wire clk, reset,
    input wire [8:0] physical,
    input wire [31:0] buttons32,
    input wire [7:0] control,
    output reg [8:0] selected,
    output reg usb_alive
);
    function integer sms_log2;
   input integer count;
   begin
     sms_log2=0;
     count=count-1;
     while (count>0) begin count=count>>1; sms_log2=sms_log2+1; end
   end
 endfunction
 localparam integer CW = (TIMEOUT_CYCLES < 2) ? 1 : sms_log2(TIMEOUT_CYCLES + 1);
    wire valid = control[2] && control[7:4] == 4'd2;
    reg [CW-1:0] elapsed;
    reg last_heartbeat;
    always @(posedge clk) begin
        if (reset || !valid) begin
            elapsed <= 0;
            last_heartbeat <= control[0];
            usb_alive <= 1'b0;
            selected <= physical;
        end else begin
            selected <= physical | (usb_alive ? buttons32[8:0] : 9'b0);
            if (control[0] != last_heartbeat) begin
                last_heartbeat <= control[0];
                elapsed <= 0;
                usb_alive <= 1'b1;
            end else if (usb_alive) begin
                if (elapsed == TIMEOUT_CYCLES - 1) begin
                    elapsed <= 0;
                    usb_alive <= 1'b0;
                end else elapsed <= elapsed + 1'b1;
            end
        end
    end
endmodule
