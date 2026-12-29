`timescale 1ns/1ps
// Experimental ROM-only cartridge adapter. clk and AXI must continue while
// freeze holds every emulated-state CE and its divider phase. Download writes
// and cache invalidation are owned by the PS while the console is in reset.
// The requester must deassert rom_rd between consumed read cycles.
module sms_cart_ddr_adapter(
 input wire clk,rst, input wire rom_rd,input wire [23:0] rom_addr,
 input wire [23:0] cart_mask,cart_mask512,input wire cart_sz512,
 input wire core_ce,output wire freeze,valid,fault,output wire [7:0] data,
 input wire fault_clear,input wire [31:0] base,input wire invalidate,
 output wire invalidate_ready,busy,
 output wire arvalid,input wire arready,output wire [31:0] araddr,
 input wire rvalid,output wire rready,input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast
);
 wire [23:0] mapped_addr = cart_sz512 ? ((rom_addr + 24'd512) & cart_mask512) : (rom_addr & cart_mask);
 wire cv,cr,rv,rr,err,bridge_busy,cache_busy,cache_inv_ready;wire [23:0] ca;wire [7:0] cd;
 assign busy = bridge_busy || cache_busy;
 assign invalidate_ready = cache_inv_ready && !bridge_busy;
 sms_bios_bridge #(.ADDR_WIDTH(24)) bridge(.clk(clk),.rst(rst),.core_req(rom_rd),.core_addr(mapped_addr),
  .core_commit(valid && core_ce),.core_freeze(freeze),.core_valid(valid),.bridge_busy(bridge_busy),.core_data(data),
  .core_fault(fault),.fault_clear(fault_clear),.cache_valid(cv),.cache_addr(ca),.cache_ready(cr),
  .cache_resp_valid(rv),.cache_resp_ready(rr),.cache_resp_data(cd),.cache_resp_error(err));
 sms_bios_cache #(.ADDR_WIDTH(24)) cache(.clk(clk),.rst(rst),.base(base),.req_valid(cv),.req_ready(cr),.req_addr(ca),
  .resp_valid(rv),.resp_ready(rr),.resp_data(cd),.resp_error(err),.invalidate(invalidate && !bridge_busy),
  .invalidate_ready(cache_inv_ready),.busy(cache_busy),.arvalid(arvalid),.arready(arready),.araddr(araddr),
  .rvalid(rvalid),.rready(rready),.rdata(rdata),.rresp(rresp),.rlast(rlast));
endmodule
