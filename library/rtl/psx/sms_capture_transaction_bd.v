`timescale 1ns/1ps
// Experimental static transaction gate; PS must prove VDMA completion and
// write drain before acknowledgements. Not independently safe for hardware.
module sms_capture_transaction_bd(
 (* X_INTERFACE_PARAMETER="FREQ_HZ 100000000" *) input wire ctrl_clk,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXIS:M_AXIS" *) input wire cap_clk,
 (* X_INTERFACE_IGNORE="true" *) input wire reset_async,cap_reset_shared,
 input wire arm_req,frame_ack,abort_done,
 input wire write_beat,writes_idle,
 output wire arm_seen,frame_pending,abort_pending,capture_active,fault,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TDATA" *) input wire [23:0] s_data,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TVALID" *) input wire s_valid,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TUSER" *) input wire s_sof,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TLAST" *) input wire s_eol,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TREADY" *) output wire s_ready,
 input wire s_commit_valid,output wire s_commit_ready,input wire s_abort_req,output wire s_abort_ack,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) output wire [23:0] m_data,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output wire m_valid,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TUSER" *) output wire m_sof,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) output wire m_eol,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input wire m_ready
);
 wire gate_commit,gate_ready;
 wire frame_start = m_valid && m_ready && s_valid && s_sof && s_ready;
 psx_vdma_retire retire(.clk(cap_clk),.reset(cap_reset_shared),.start(frame_start),
    .cancel(s_abort_req),.write_beat(write_beat),.writes_idle(writes_idle),
    .commit_valid(s_commit_valid),.commit_ready(s_commit_ready),
    .gate_valid(gate_commit),.gate_ready(gate_ready));
 snes_capture_transaction #(.WIDTH(640),.HEIGHT(480),.SHARED_CAP_RESET(1)) gate(.reset_async(reset_async),.ctrl_clk(ctrl_clk),.cap_clk(cap_clk),.cap_reset_shared(cap_reset_shared),.arm_req(arm_req),.frame_ack(frame_ack),.abort_done(abort_done),.arm_seen(arm_seen),.frame_pending(frame_pending),.abort_pending(abort_pending),.capture_active(capture_active),.fault(fault),.s_data(s_data),.s_valid(s_valid),.s_sof(s_sof),.s_eol(s_eol),.s_ready(s_ready),.s_commit_valid(gate_commit),.s_commit_ready(gate_ready),.s_abort_req(s_abort_req),.s_abort_ack(s_abort_ack),.m_data(m_data),.m_valid(m_valid),.m_sof(m_sof),.m_eol(m_eol),.m_ready(m_ready));
endmodule
