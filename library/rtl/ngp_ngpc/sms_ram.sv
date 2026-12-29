// Xilinx XPM adapters for SMS. Port-local writes are write-first; a read or
// write collision across independent ports is deliberately unspecified.
module sms_dpram #(parameter integer widthad_a=8, width_a=8,
  parameter init_file=" ", mixed_port_rdwr="DONT_CARE",
  outdata_reg_a="UNREGISTERED", outdata_reg_b="UNREGISTERED") (
  input wire clock_a,clock_b,input wire [widthad_a-1:0] address_a,address_b,
  input wire [width_a-1:0] data_a,data_b,input wire wren_a,wren_b,
  output wire [width_a-1:0] q_a,q_b
);
  localparam integer LATENCY_A=(outdata_reg_a == "UNREGISTERED") ? 1 : 2;
  localparam integer LATENCY_B=(outdata_reg_b == "UNREGISTERED") ? 1 : 2;
  localparam OLD_MIXED=(mixed_port_rdwr == "OLD_DATA");
  wire [width_a-1:0] raw_a,raw_b;
  reg wa1=0,wa2=0,wb1=0,wb2=0;
  reg [width_a-1:0] da1=0,da2=0,db1=0,db2=0;
  always @(posedge clock_a) begin wa1<=wren_a; wa2<=wa1; da1<=data_a; da2<=da1; end
  always @(posedge clock_b) begin wb1<=wren_b; wb2<=wb1; db1<=data_b; db2<=db1; end
  assign q_a = OLD_MIXED && (LATENCY_A==1 ? wa1 : wa2) ? (LATENCY_A==1 ? da1 : da2) : raw_a;
  assign q_b = OLD_MIXED && (LATENCY_B==1 ? wb1 : wb2) ? (LATENCY_B==1 ? db1 : db2) : raw_b;
  initial if (init_file != " " || (mixed_port_rdwr != "OLD_DATA" && mixed_port_rdwr != "DONT_CARE"))
    $fatal(1,"Unsupported SMS dual RAM parameters");
  xpm_memory_tdpram #(.ADDR_WIDTH_A(widthad_a),.ADDR_WIDTH_B(widthad_a),
    .WRITE_DATA_WIDTH_A(width_a),.READ_DATA_WIDTH_A(width_a),
    .WRITE_DATA_WIDTH_B(width_a),.READ_DATA_WIDTH_B(width_a),
    .BYTE_WRITE_WIDTH_A(width_a),.BYTE_WRITE_WIDTH_B(width_a),
    .MEMORY_SIZE((2**widthad_a)*width_a),.MEMORY_PRIMITIVE("auto"),
    .CLOCKING_MODE(OLD_MIXED ? "common_clock" : "independent_clock"),
    .READ_LATENCY_A(LATENCY_A),.READ_LATENCY_B(LATENCY_B),
    .WRITE_MODE_A(OLD_MIXED ? "read_first" : "write_first"),
    .WRITE_MODE_B(OLD_MIXED ? "read_first" : "write_first"),
    .MEMORY_INIT_FILE("none"),.MEMORY_INIT_PARAM(""),.USE_MEM_INIT(1)) mem (
    .clka(clock_a),.ena(1'b1),.wea(wren_a),.addra(address_a),.dina(data_a),.douta(raw_a),
    .clkb(clock_b),.enb(1'b1),.web(wren_b),.addrb(address_b),.dinb(data_b),.doutb(raw_b),
    .rsta(1'b0),.rstb(1'b0),.regcea(1'b1),.regceb(1'b1),.sleep(1'b0),
    .injectsbiterra(1'b0),.injectdbiterra(1'b0),.injectsbiterrb(1'b0),.injectdbiterrb(1'b0),
    .sbiterra(),.dbiterra(),.sbiterrb(),.dbiterrb());
endmodule

// The upstream boot ROM is the single known mboot.mif image. Convert that
// fixed upstream file to sms_mboot.mem and add it to each Vivado fileset.
module sms_sprom #(parameter integer widthad_a=14,width_a=8,
  parameter init_file="", outdata_reg_a="UNREGISTERED") (
  input wire clock,input wire [widthad_a-1:0] address,
  output wire [width_a-1:0] q
);
  localparam integer LATENCY=(outdata_reg_a == "UNREGISTERED") ? 1 : 2;
  initial if(widthad_a != 14 || width_a != 8 || init_file != "rtl/mboot.mif")
    $fatal(1,"Unsupported SMS boot ROM geometry or initialization file");
  xpm_memory_sprom #(.ADDR_WIDTH_A(widthad_a),.READ_DATA_WIDTH_A(width_a),
    .MEMORY_SIZE((2**widthad_a)*width_a),.MEMORY_PRIMITIVE("auto"),
    .READ_LATENCY_A(LATENCY),.MEMORY_INIT_FILE("sms_mboot.mem"),
    .MEMORY_INIT_PARAM(""),.USE_MEM_INIT(1)) mem (
    .clka(clock),.ena(1'b1),.addra(address),.douta(q),
    .rsta(1'b0),.regcea(1'b1),.sleep(1'b0),.injectsbiterra(1'b0),.injectdbiterra(1'b0),
    .sbiterra(),.dbiterra());
endmodule

module sms_spram #(parameter integer widthad_a=8,width_a=8,
  parameter init_file="none", outdata_reg_a="UNREGISTERED") (
  input wire clock, input wire [widthad_a-1:0] address,input wire [width_a-1:0] data,
  input wire wren,output wire [width_a-1:0] q
);
  localparam integer LATENCY=(outdata_reg_a == "UNREGISTERED") ? 1 : 2;
  initial if(init_file != "none") $fatal(1,"Unsupported SMS single RAM init file");
  xpm_memory_spram #(.ADDR_WIDTH_A(widthad_a),.WRITE_DATA_WIDTH_A(width_a),
    .READ_DATA_WIDTH_A(width_a),.BYTE_WRITE_WIDTH_A(width_a),
    .MEMORY_SIZE((2**widthad_a)*width_a),.MEMORY_PRIMITIVE("auto"),
    .READ_LATENCY_A(LATENCY),.WRITE_MODE_A("write_first"),
    .MEMORY_INIT_FILE("none"),.MEMORY_INIT_PARAM(""),.USE_MEM_INIT(1)) mem (
    .clka(clock),.ena(1'b1),.wea(wren),.addra(address),.dina(data),.douta(q),
    .rsta(1'b0),.regcea(1'b1),.sleep(1'b0),.injectsbiterra(1'b0),.injectdbiterra(1'b0),
    .sbiterra(),.dbiterra());
endmodule
