// USR_ACCESS is static between complete FPGA configurations. Software must
// not sample this word during reconfiguration or dynamically rewrite AXSS.
module retro_usr_access(output wire [31:0] timestamp);
 wire cfgclk, datavalid;
 USR_ACCESSE2 access(.CFGCLK(cfgclk), .DATA(timestamp), .DATAVALID(datavalid));
endmodule
