// Both clock supervisors must complete startup before any command is enabled.
module sms_ready_and(input wire a,b,output wire y);
 assign y=a&b;
endmodule
