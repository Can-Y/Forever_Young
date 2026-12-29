`timescale 1ns/1ps
// Experimental BD wrapper. Attestation inputs are PS-owned, per transaction.
// No permission to reset with outstanding writes follows from this interface.
module gba_capture_static_registered_bd(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET ctrl_reset, FREQ_HZ 100000000" *) input wire ctrl_clk,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXIS:M_AXIS, ASSOCIATED_RESET cap_reset, FREQ_HZ 21477273" *) input wire cap_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire ctrl_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire cap_reset,
 input wire arm_req,frame_release_req,abort_release_req,
 input wire vdma_frame_done,vdma_reset_done,vdma_stopped,discarded,
 input wire monitor_idle,monitor_fault,input wire vdma_fault,
 output wire arm_seen,frame_pending,abort_pending,capture_active,fault,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TDATA" *) input wire [23:0] s_data,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TUSER" *) input wire s_sof,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TLAST" *) input wire s_eol,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TVALID" *) input wire s_valid,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 S_AXIS TREADY" *) output wire s_ready,
 input wire s_commit_valid,output wire s_commit_ready,input wire s_abort_req,output wire s_abort_ack,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) output wire [23:0] m_data,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TUSER" *) output wire m_sof,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) output wire m_eol,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output wire m_valid,
 (* X_INTERFACE_INFO="xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input wire m_ready
);
 (* ASYNC_REG="TRUE" *) reg [1:0] local_ctrl_rst=2'b11;
 always @(posedge ctrl_clk or posedge ctrl_reset) if(ctrl_reset) local_ctrl_rst<=2'b11; else local_ctrl_rst<={local_ctrl_rst[0],1'b0};
 (* ASYNC_REG="TRUE" *) reg [1:0] idle_sync=0,fault_sync=0;
 always @(posedge ctrl_clk or posedge ctrl_reset) begin
  if(ctrl_reset || local_ctrl_rst[1]) begin idle_sync<=0;fault_sync<=0;end
  else begin idle_sync<={idle_sync[0],monitor_idle};fault_sync<={fault_sync[0],monitor_fault};end
 end
 wire frame_ack,abort_done,txn_fault,guard_fault;
 assign fault=txn_fault|guard_fault|fault_sync[1];
 snes_capture_release_guard guard(.clk(ctrl_clk),.reset(local_ctrl_rst[1]),.frame_pending(frame_pending),.abort_pending(abort_pending),
  .frame_release_req(frame_release_req),.abort_release_req(abort_release_req),.vdma_frame_done(vdma_frame_done),
  .vdma_reset_done(vdma_reset_done),.vdma_stopped(vdma_stopped),.write_idle(idle_sync[1]),.write_fault(fault_sync[1]),
  .vdma_fault(vdma_fault),.discarded(discarded),.frame_ack(frame_ack),.abort_done(abort_done),.fault(guard_fault));
 gba_capture_transaction_registered #(.WIDTH(240),.HEIGHT(160)) txn(.ctrl_reset_in(ctrl_reset),.cap_reset_in(cap_reset),.ctrl_clk(ctrl_clk),.cap_clk(cap_clk),
  .arm_req(arm_req),.frame_ack(frame_ack),.abort_done(abort_done),.arm_seen(arm_seen),.frame_pending(frame_pending),
  .abort_pending(abort_pending),.capture_active(capture_active),.fault(txn_fault),
  .s_data(s_data),.s_valid(s_valid),.s_sof(s_sof),.s_eol(s_eol),.s_ready(s_ready),.s_commit_valid(s_commit_valid),
  .s_commit_ready(s_commit_ready),.s_abort_req(s_abort_req),.s_abort_ack(s_abort_ack),
  .m_data(m_data),.m_valid(m_valid),.m_sof(m_sof),.m_eol(m_eol),.m_ready(m_ready));
endmodule
