// Experimental single-clock cartridge engine. Callers must generate req_start
// once per CPU transaction, freeze all CE phases during hold, and drain before
// reset/DFX. Configuration download is only legal while the core is reset.
module gb_cart_engine(
 input wire clk,reset,ce,download,download_write,
 input wire [24:0] download_addr,input wire [15:0] download_data,
 input wire [15:0] cpu_addr,input wire cpu_rd,cpu_wr,cpu_ncs,input wire [7:0] cpu_din,memory_data,
 output wire [7:0] cpu_dout,output wire [22:0] rom_addr,output wire [16:0] ram_addr,
 output wire ram_select,ram_wr,ready,output wire wait_download,download_commit,has_save,
 output wire [7:0] ram_size,
 input wire req_start,input wire [31:0] req_addr,
 output wire hold,result_valid,result_error,output wire [7:0] result_data,input wire result_take,
 output wire quiescent,
 output wire [31:0] awaddr,output wire [7:0] awlen,output wire [2:0] awsize,
 output wire [1:0] awburst,output wire awvalid,input wire awready,
 output wire [63:0] wdata,output wire [7:0] wstrb,output wire wlast,wvalid,input wire wready,
 input wire [1:0] bresp,input wire bvalid,output wire bready,
 output wire [31:0] araddr,output wire [7:0] arlen,output wire [2:0] arsize,
 output wire [1:0] arburst,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast,rvalid,output wire rready
);
 wire cq,aq,cmd_valid,cmd_ready,cmd_write,response_valid,response_ready,response_error;
 wire [31:0] cmd_addr; wire [7:0] cmd_data,response_data;
 assign quiescent=cq && aq;
 gb_cart_test_wrapper cart(.clk(clk),.reset(reset),.ce(ce),.download(download),.download_write(download_write),
 .download_addr(download_addr),.download_data(download_data),.cpu_addr(cpu_addr),.cpu_rd(cpu_rd),.cpu_wr(cpu_wr),.cpu_ncs(cpu_ncs),
 .cpu_din(cpu_din),.memory_data(memory_data),.cpu_dout(cpu_dout),.rom_addr(rom_addr),.ram_addr(ram_addr),
 .ram_select(ram_select),.ram_wr(ram_wr),.ready(ready),.wait_download(wait_download),
 .download_commit(download_commit),.has_save(has_save),.ram_size(ram_size));
 gb_cart_transaction_bridge bridge(.clk(clk),.reset(reset),.quiescent(cq),.req_start(req_start),.req_write(ram_wr),
 .req_addr(req_addr),.req_data(cpu_din),.cpu_hold(hold),.result_valid(result_valid),.result_error(result_error),
 .result_data(result_data),.result_take(result_take),.cmd_valid(cmd_valid),.cmd_ready(cmd_ready),.cmd_write(cmd_write),
 .cmd_addr(cmd_addr),.cmd_data(cmd_data),.response_valid(response_valid),.response_ready(response_ready),
 .response_data(response_data),.response_error(response_error));
 gb_cart_axi_byte_adapter axi(.clk(clk),.reset(reset),.quiescent(aq),.cmd_valid(cmd_valid),.cmd_ready(cmd_ready),
 .cmd_write(cmd_write),.cmd_addr(cmd_addr),.cmd_data(cmd_data),.response_valid(response_valid),
 .response_ready(response_ready),.response_data(response_data),.response_error(response_error),
 .awaddr(awaddr),.awlen(awlen),.awsize(awsize),.awburst(awburst),.awvalid(awvalid),.awready(awready),
 .wdata(wdata),.wstrb(wstrb),.wlast(wlast),.wvalid(wvalid),.wready(wready),.bresp(bresp),.bvalid(bvalid),.bready(bready),
 .araddr(araddr),.arlen(arlen),.arsize(arsize),.arburst(arburst),.arvalid(arvalid),.arready(arready),
 .rdata(rdata),.rresp(rresp),.rlast(rlast),.rvalid(rvalid),.rready(rready));
endmodule
