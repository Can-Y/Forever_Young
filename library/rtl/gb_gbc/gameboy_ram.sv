// Game Boy memory adapters for Xilinx 7-series. The original Intel wrappers
// register each address and are configured NEW_DATA_NO_NBE_READ on same-port
// writes. Simultaneous overlapping writes across ports are not defined.
// Convert the two upstream MIF files with convert_mif.py and add the resulting
// .mem files to the Vivado project (XPM requires bare filenames).
module dpram #(parameter integer addr_width=8, data_width=8,
               parameter mem_init_file=" ") (
  input wire clock_a, input tri1 clken_a, input wire [addr_width-1:0] address_a,
  input wire [data_width-1:0] data_a, input tri0 wren_a, output wire [data_width-1:0] q_a,
  input wire clock_b, input tri1 clken_b, input wire [addr_width-1:0] address_b,
  input wire [data_width-1:0] data_b, input tri0 wren_b, output wire [data_width-1:0] q_b
);
  localparam INIT_FILE = mem_init_file == "lcd_color_lut.mif" ? "gb_lcd_color_lut.mem" : "none";
  initial if (mem_init_file != " " && mem_init_file != "lcd_color_lut.mif")
    $fatal(1,"Unsupported dpram initialization file");
  xpm_memory_tdpram #(
    .ADDR_WIDTH_A(addr_width), .ADDR_WIDTH_B(addr_width),
    .WRITE_DATA_WIDTH_A(data_width), .READ_DATA_WIDTH_A(data_width),
    .WRITE_DATA_WIDTH_B(data_width), .READ_DATA_WIDTH_B(data_width),
    .BYTE_WRITE_WIDTH_A(data_width), .BYTE_WRITE_WIDTH_B(data_width),
    .MEMORY_SIZE((2**addr_width)*data_width), .MEMORY_PRIMITIVE("auto"),
    .CLOCKING_MODE("independent_clock"), .READ_LATENCY_A(1), .READ_LATENCY_B(1),
    .WRITE_MODE_A("write_first"), .WRITE_MODE_B("write_first"),
    .MEMORY_INIT_FILE(INIT_FILE), .MEMORY_INIT_PARAM(""), .USE_MEM_INIT(1)
  ) mem (
    .clka(clock_a),.ena(clken_a),.wea(wren_a),.addra(address_a),.dina(data_a),.douta(q_a),
    .clkb(clock_b),.enb(clken_b),.web(wren_b),.addrb(address_b),.dinb(data_b),.doutb(q_b),
    .rsta(1'b0),.rstb(1'b0),.regcea(1'b1),.regceb(1'b1),.sleep(1'b0),
    .injectsbiterra(1'b0),.injectdbiterra(1'b0),.injectsbiterrb(1'b0),.injectdbiterrb(1'b0),
    .sbiterra(),.dbiterra(),.sbiterrb(),.dbiterrb()
  );
endmodule

module dpram_dif #(parameter integer addr_width_a=8, data_width_a=8,
                   addr_width_b=8, data_width_b=8, parameter mem_init_file=" ") (
  input wire clock,
  input wire [addr_width_a-1:0] address_a, input wire [data_width_a-1:0] data_a,
  input tri1 enable_a, input tri0 wren_a, output wire [data_width_a-1:0] q_a, input tri1 cs_a,
  input wire [addr_width_b-1:0] address_b, input wire [data_width_b-1:0] data_b,
  input tri1 enable_b, input tri0 wren_b, output wire [data_width_b-1:0] q_b, input tri1 cs_b
);
  localparam INIT_FILE = mem_init_file == "BootROMs/cgb_boot.mif" ? "gb_cgb_boot.mem" : "none";
  wire [data_width_a-1:0] raw_a;
  wire [data_width_b-1:0] raw_b;
  assign q_a = cs_a ? raw_a : {data_width_a{1'b1}};
  assign q_b = cs_b ? raw_b : {data_width_b{1'b1}};
  initial begin
    if (mem_init_file != " " && mem_init_file != "BootROMs/cgb_boot.mif")
      $fatal(1,"Unsupported dpram_dif initialization file");
    if ((2**addr_width_a)*data_width_a != (2**addr_width_b)*data_width_b)
      $fatal(1,"dpram_dif port capacities differ");
  end
  xpm_memory_tdpram #(
    .ADDR_WIDTH_A(addr_width_a), .ADDR_WIDTH_B(addr_width_b),
    .WRITE_DATA_WIDTH_A(data_width_a), .READ_DATA_WIDTH_A(data_width_a),
    .WRITE_DATA_WIDTH_B(data_width_b), .READ_DATA_WIDTH_B(data_width_b),
    .BYTE_WRITE_WIDTH_A(data_width_a), .BYTE_WRITE_WIDTH_B(data_width_b),
    .MEMORY_SIZE((2**addr_width_a)*data_width_a), .MEMORY_PRIMITIVE("auto"),
    .CLOCKING_MODE("common_clock"), .READ_LATENCY_A(1), .READ_LATENCY_B(1),
    .WRITE_MODE_A("write_first"), .WRITE_MODE_B("write_first"),
    .MEMORY_INIT_FILE(INIT_FILE), .MEMORY_INIT_PARAM(""), .USE_MEM_INIT(1)
  ) mem (
    .clka(clock),.ena(enable_a),.wea(wren_a & cs_a),.addra(address_a),.dina(data_a),.douta(raw_a),
    .clkb(clock),.enb(enable_b),.web(wren_b & cs_b),.addrb(address_b),.dinb(data_b),.doutb(raw_b),
    .rsta(1'b0),.rstb(1'b0),.regcea(1'b1),.regceb(1'b1),.sleep(1'b0),
    .injectsbiterra(1'b0),.injectdbiterra(1'b0),.injectsbiterrb(1'b0),.injectdbiterrb(1'b0),
    .sbiterra(),.dbiterra(),.sbiterrb(),.dbiterrb()
  );
endmodule

module spram #(parameter integer addr_width=8, data_width=8) (
  input wire clock, input tri1 clken, input wire [addr_width-1:0] address,
  input wire [data_width-1:0] data, input tri0 wren, output wire [data_width-1:0] q
);
  xpm_memory_spram #(
    .ADDR_WIDTH_A(addr_width), .WRITE_DATA_WIDTH_A(data_width), .READ_DATA_WIDTH_A(data_width),
    .BYTE_WRITE_WIDTH_A(data_width), .MEMORY_SIZE((2**addr_width)*data_width),
    .MEMORY_PRIMITIVE("auto"), .READ_LATENCY_A(1), .WRITE_MODE_A("write_first"),
    .MEMORY_INIT_FILE("none"), .MEMORY_INIT_PARAM(""), .USE_MEM_INIT(1)
  ) mem (
    .clka(clock),.ena(clken),.wea(wren),.addra(address),.dina(data),.douta(q),
    .rsta(1'b0),.regcea(1'b1),.sleep(1'b0),.injectsbiterra(1'b0),.injectdbiterra(1'b0),
    .sbiterra(),.dbiterra()
  );
endmodule
