`timescale 1ns/1ps
module v9_gb_core_shell(
 output wire [15:0] v9left,v9right,
input wire clk,reset,hold,input wire [7:0] cart_data,input wire [7:0] joystick,input wire init_wr,input wire [24:0] init_addr,input wire [15:0] init_data,output wire [40:0] trace,
                          output wire [2:0] phase,output wire ce_out,
                          output wire observed_read,output wire [14:0] observed_addr,
                          output wire observed_write,observed_a15,observed_ncs,output wire [7:0] observed_din,
                          output wire video_ce,video_pixel,video_vsync,video_on,output wire [14:0] video_data,output wire [1:0] video_data_gb);
 wire ce,ce_n,ce_2x;
 wire [14:0] ext_bus_addr,lcd_data;
 wire ext_bus_a15,cart_rd,cart_wr,ncs,phi,sdram_rd,lcd_clkena,lcd_on,lcd_vsync;
 wire [7:0] cart_di;
 wire [1:0] lcd_data_gb,lcd_mode,joy_p54;
 wire speed,dma_on;
 assign ce_out=ce;
 assign video_ce=ce;
 assign video_pixel=lcd_clkena;
 assign video_vsync=lcd_vsync;
 assign video_on=lcd_on;
 assign video_data=lcd_data;
 assign video_data_gb=lcd_data_gb;
 assign observed_read=cart_rd;
 assign observed_addr=ext_bus_addr;
 assign observed_write=cart_wr;
 assign observed_a15=ext_bus_a15;
 assign observed_ncs=ncs;
 assign observed_din=cart_di;
 assign trace={ext_bus_addr,ext_bus_a15,cart_rd,cart_wr,ncs,phi,sdram_rd,cart_di,lcd_clkena,lcd_on,lcd_vsync,lcd_mode,joy_p54,speed,dma_on,ce,ce_n,ce_2x};
 gb_phase_stall pg(.clk(clk),.reset(reset),.hold(hold),.ce(ce),.ce_n(ce_n),.ce_2x(ce_2x),.phase(phase));
 gb game(
   .reset(reset),.clk_sys(clk),.ce(ce),.ce_n(ce_n),.ce_2x(ce_2x),
   .joystick(joystick),.isGBC(1'b0),.real_cgb_boot(1'b0),.isSGB(1'b0),.extra_spr_en(1'b0),
   .ext_bus_addr(ext_bus_addr),.ext_bus_a15(ext_bus_a15),.cart_rd(cart_rd),.cart_wr(cart_wr),
   .cart_do(cart_data),.cart_di(cart_di),.cart_oe(1'b1),.nCS(ncs),.PHI(phi),.sdram_rd(sdram_rd),
   .cgb_boot_download(1'b0),.dmg_boot_download(init_wr),.sgb_boot_download(1'b0),
   .ioctl_wr(init_wr),.ioctl_addr(init_addr),.ioctl_dout(init_data),.boot_gba_en(1'b0),.fast_boot_en(1'b0),
   .audio_l(v9left),.audio_r(v9right),.audio_no_pops(1'b0),.megaduck(1'b0),
   .lcd_clkena(lcd_clkena),.lcd_data(lcd_data),.lcd_data_gb(lcd_data_gb),.lcd_mode(lcd_mode),
   .lcd_on(lcd_on),.lcd_vsync(lcd_vsync),.joy_p54(joy_p54),.joy_din((~{joystick[2],joystick[3],joystick[1],joystick[0]} | {4{joy_p54[0]}}) & (~{joystick[7],joystick[6],joystick[5],joystick[4]} | {4{joy_p54[1]}})),.speed(speed),.DMA_on(dma_on),
   .gg_reset(1'b0),.gg_en(1'b0),.gg_code(129'd0),.gg_available(),
   .sc_int_clock2(),.serial_clk_in(1'b1),.serial_clk_out(),.serial_data_in(1'b1),.serial_data_out(),
   .increaseSSHeaderCount(1'b0),.cart_ram_size(8'd0),.save_state(1'b0),.load_state(1'b0),.savestate_number(2'd0),
   .sleep_savestate(),.savestate_ovr(),.SaveStateExt_Din(),.SaveStateExt_Adr(),.SaveStateExt_wren(),
   .SaveStateExt_rst(),.SaveStateExt_Dout(64'd0),.SaveStateExt_load(),.Savestate_CRAMAddr(),
   .Savestate_CRAMRdEn(),.Savestate_CRAMRWrEn(),.Savestate_CRAMWriteData(),.Savestate_CRAMReadData(16'd0),
   .SAVE_out_Din(),.SAVE_out_Dout(64'd0),.SAVE_out_Adr(),.SAVE_out_rnw(),.SAVE_out_ena(),.SAVE_out_be(),
   .SAVE_out_done(1'b0),.savestate_sdram_busy(1'b0),.rewind_on(1'b0),.rewind_active(1'b0));
endmodule

