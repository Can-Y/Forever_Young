// Seven-series configuration timestamp, constant after bitstream configuration.
// BITSTREAM.CONFIG.USR_ACCESS must be set to TIMESTAMP at write_bitstream.
module sms_usr_access(output wire [31:0] timestamp);
  wire cfg_clk;
  wire data_valid;
  USR_ACCESSE2 u_usr_access(.CFGCLK(cfg_clk), .DATA(timestamp), .DATAVALID(data_valid));
endmodule
