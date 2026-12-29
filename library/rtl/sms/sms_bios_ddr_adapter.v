`timescale 1ns/1ps
// Experimental same-clock adapter. Caller must hold all emulation timing
// state, including divider phase, whenever freeze is asserted; clk remains
// running for this adapter and AXI. BIOS loading is owned by PS while the
// emulated core is reset and cache is invalidated after DDR cache flush.
module sms_bios_ddr_adapter(
  input wire clk,rst, input wire [15:0] cpu_a, input wire [17:0] rom_a_i,
  input wire mreq_n,rd_n, input wire bootloader_n,gg_bios_en,cart_memory_selected,
  input wire ext_bios_sel,ext_bios_loaded,bioswen,
  input wire sc3000_en,input wire [1:0] sc_cart_ram,input wire mapper_castle,
  input wire sc_multicart_en,eeprom_bus_active,nvram_e,nvram_ex,nvram_cme,dahjee_cart_access,
  input wire core_ce,output wire freeze,valid,fault,output wire [7:0] data,
  input wire fault_clear,input wire [31:0] base,input wire invalidate,output wire invalidate_ready,busy,
  output wire arvalid,input wire arready,output wire [31:0] araddr,
  input wire rvalid,output wire rready,input wire [63:0] rdata,input wire [1:0] rresp,input wire rlast
);
  wire ext_selected,ext_read,irom_selected,request;
  wire cv,cr,rv,rr,err,bridge_busy,cache_busy,cache_inv_ready;wire [17:0] ca;wire [7:0] cd;
  assign busy = bridge_busy || cache_busy;
  assign invalidate_ready = cache_inv_ready && !bridge_busy;
  sms_bios_request_decode decode(bootloader_n,gg_bios_en,cart_memory_selected,
    ext_bios_sel,ext_bios_loaded,bioswen,cpu_a,mreq_n,rd_n,ext_selected,ext_read);
  sms_bios_bus_qualifier bus(cpu_a,sc3000_en,sc_cart_ram,mapper_castle,sc_multicart_en,
    eeprom_bus_active,nvram_e,nvram_ex,nvram_cme,dahjee_cart_access,irom_selected);
  assign request = ext_read && irom_selected;
  sms_bios_bridge bridge(.clk(clk),.rst(rst),.core_req(request),.core_addr(rom_a_i),
    .core_commit(valid && core_ce),.core_freeze(freeze),.core_valid(valid),.bridge_busy(bridge_busy),.core_data(data),
    .core_fault(fault),.fault_clear(fault_clear),.cache_valid(cv),.cache_addr(ca),.cache_ready(cr),
    .cache_resp_valid(rv),.cache_resp_ready(rr),.cache_resp_data(cd),.cache_resp_error(err));
  sms_bios_cache cache(.clk(clk),.rst(rst),.base(base),.req_valid(cv),.req_ready(cr),.req_addr(ca),
    .resp_valid(rv),.resp_ready(rr),.resp_data(cd),.resp_error(err),.invalidate(invalidate && !bridge_busy),
    .invalidate_ready(cache_inv_ready),.busy(cache_busy),.arvalid(arvalid),.arready(arready),.araddr(araddr),
    .rvalid(rvalid),.rready(rready),.rdata(rdata),.rresp(rresp),.rlast(rlast));
endmodule
