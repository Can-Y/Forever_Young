`timescale 1ns/1ps
// Startup isolation only. Once traffic is live, permit must remain high until
// the producer and VDMA have stopped and all transactions have drained.
module sms_vdma_axis_boot_gate(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXIS:M_AXIS, ASSOCIATED_RESET sys_resetn" *) input wire clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_LOW" *) input wire sys_resetn,
 input wire permit_async,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TDATA" *) input wire [23:0] s_data,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TVALID" *) input wire s_valid,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TREADY" *) output wire s_ready,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TUSER" *) input wire s_user,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TLAST" *) input wire s_last,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) output wire [23:0] m_data,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output wire m_valid,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input wire m_ready,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TUSER" *) output wire m_user,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) output wire m_last);
 (* ASYNC_REG="TRUE" *) reg [1:0] permit_sync=0;
 always @(posedge clk or negedge sys_resetn)if(!sys_resetn)permit_sync<=0;else permit_sync<={permit_sync[0],permit_async};
 assign m_data=s_data;assign m_user=s_user;assign m_last=s_last;
 assign m_valid=s_valid && permit_sync[1];assign s_ready=m_ready && permit_sync[1];
endmodule
