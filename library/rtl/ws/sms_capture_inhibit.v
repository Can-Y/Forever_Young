// A sticky system fault blocks new capture arms; it is not an AXI drain.
module sms_capture_inhibit(input wire arm_req,fault,output wire arm_allowed);
 assign arm_allowed=arm_req&&!fault;
endmodule
