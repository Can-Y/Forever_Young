// Simulation adapter for upstream cart_top. This is not a DDR controller.
`timescale 1ns/1ps
module gb_cart_test_wrapper(
 input wire clk,reset,ce,download,download_write,
 input wire [24:0] download_addr,input wire [15:0] download_data,
 input wire [15:0] cpu_addr,input wire cpu_rd,cpu_wr,cpu_ncs,input wire [7:0] cpu_din,
 input wire [7:0] memory_data,
 output wire [7:0] cpu_dout,output wire [22:0] rom_addr,
 output wire [16:0] ram_addr,output wire ram_select,ram_wr,ready,wait_download,
 output wire download_commit,has_save,output wire [7:0] ram_size
);
 cart_top cart(
  .clk_sys(clk),.reset(reset),.ce_cpu(ce),.ce_cpu2x(ce),.speed(1'b0),
  .megaduck(1'b0),.duck_md0_mode(1'b0),.mapper_sel(3'b0),
  .cart_addr(cpu_addr[14:0]),.cart_a15(cpu_addr[15]),.cart_rd(cpu_rd),.cart_wr(cpu_wr),
  .cart_di(cpu_din),.cart_do(cpu_dout),.cart_oe(),.nCS(cpu_ncs),
  .mbc_addr(rom_addr),.dn_write(download_commit),.cart_ready(ready),
  .is_cram_addr(ram_select),.cram_rd(),.cram_wr(ram_wr),.cram_bram_wr(),.cram_addr(ram_addr),
  .cart_download(download),.ram_mask_file(),.ram_size(ram_size),.has_save(has_save),.bram_save(),
  .isGBC_game(),.isSGB_game(),.ioctl_download(download),.ioctl_wr(download_write),
  .ioctl_addr(download_addr),.ioctl_dout(download_data),.ioctl_wait(wait_download),
  .bk_wr(1'b0),.bk_rtc_wr(1'b0),.bk_addr(17'd0),.bk_data(16'd0),.bk_q(),.img_size(64'd0),
  .rom_di(memory_data),.joystick_analog_0(16'd0),.ce_32k(1'b0),.RTC_time(33'd0),
  .RTC_timestampOut(),.RTC_savedtimeOut(),.RTC_inuse(),
  .SaveStateExt_Din(64'd0),.SaveStateExt_Adr(10'd0),.SaveStateExt_wren(1'b0),
  .SaveStateExt_rst(1'b0),.SaveStateExt_Dout(),.savestate_load(1'b0),.savestate_ovr(1'b0),
  .Savestate_CRAMAddr(20'd0),.Savestate_CRAMRWrEn(1'b0),.Savestate_CRAMWriteData(16'd0),
  .Savestate_CRAM_Q(),.rumbling()
 );
endmodule
