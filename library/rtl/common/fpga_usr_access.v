module fpga_usr_access(input wire aclk, output wire [31:0] timestamp);
  wire [31:0] usr_data;
  (* ASYNC_REG = "TRUE" *) reg [31:0] meta = 32'b0;
  (* ASYNC_REG = "TRUE" *) reg [31:0] sync = 32'b0;
  USR_ACCESSE2 access_primitive(.DATA(usr_data), .CFGCLK(), .DATAVALID());
  always @(posedge aclk) begin
    meta <= usr_data;
    sync <= meta;
  end
  assign timestamp = sync;
endmodule
