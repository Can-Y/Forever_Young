`timescale 1ns/1ps
// Isolated experiment: each asynchronous source has its own reset
// synchronizer, so sources do not combine combinationally before a CDC.
// Each source must meet the target device's asynchronous reset pulse width;
// this module does not filter glitches or prove AXI transactions retired.
module gba_reset_sources(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET ctrl_reset" *) input wire ctrl_clk,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET cap_reset" *) input wire cap_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire ps_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire core_reset,
 input wire configured,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire ctrl_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) output wire cap_reset);
 wire psc,corec,eosc_n,psd,cored,eosd_n,bootd;
 xpm_cdc_async_rst #(.DEST_SYNC_FF(4),.INIT_SYNC_FF(1),.RST_ACTIVE_HIGH(1)) ps_ctrl(ps_reset,ctrl_clk,psc);
 xpm_cdc_async_rst #(.DEST_SYNC_FF(4),.INIT_SYNC_FF(1),.RST_ACTIVE_HIGH(1)) core_ctrl(core_reset,ctrl_clk,corec);
 xpm_cdc_async_rst #(.DEST_SYNC_FF(4),.INIT_SYNC_FF(1),.RST_ACTIVE_HIGH(0)) eos_ctrl(configured,ctrl_clk,eosc_n);
 xpm_cdc_async_rst #(.DEST_SYNC_FF(4),.INIT_SYNC_FF(1),.RST_ACTIVE_HIGH(1)) ps_cap(ps_reset,cap_clk,psd);
 xpm_cdc_async_rst #(.DEST_SYNC_FF(4),.INIT_SYNC_FF(1),.RST_ACTIVE_HIGH(1)) core_cap(core_reset,cap_clk,cored);
 xpm_cdc_async_rst #(.DEST_SYNC_FF(4),.INIT_SYNC_FF(1),.RST_ACTIVE_HIGH(0)) eos_cap(configured,cap_clk,eosd_n);
 wire src_ctrl_reset=psc|corec|!eosc_n;
 reg [5:0] count=0;
 reg boot_hold=1;
 assign ctrl_reset=src_ctrl_reset|boot_hold;
 // src_ctrl_reset releases in the control domain; its recovery paths are timed.
 always @(posedge ctrl_clk or posedge src_ctrl_reset)
  if(src_ctrl_reset)begin count<=0;boot_hold<=1;end
  else if(!count[5])begin count<=count+1'b1;boot_hold<=1;end
  else boot_hold<=0;
 xpm_cdc_async_rst #(.DEST_SYNC_FF(4),.INIT_SYNC_FF(1),.RST_ACTIVE_HIGH(1)) boot_cap(boot_hold,cap_clk,bootd);
 assign cap_reset=psd|cored|!eosd_n|bootd;
endmodule
