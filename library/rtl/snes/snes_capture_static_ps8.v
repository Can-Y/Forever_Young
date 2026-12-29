`timescale 1ns/1ps
// Experimental BD wrapper. Attestation inputs are PS-owned, per transaction.
// No permission to reset with outstanding writes follows from this interface.
module snes_capture_static_ps8(
 (* X_INTERFACE_PARAMETER="ASSOCIATED_RESET ctrl_reset, FREQ_HZ 100000000" *) input wire ctrl_clk,
 (* X_INTERFACE_PARAMETER="ASSOCIATED_BUSIF S_AXIS:M_AXIS, ASSOCIATED_RESET cap_reset, FREQ_HZ 21477273" *) input wire cap_clk,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire ctrl_reset,
 (* X_INTERFACE_PARAMETER="POLARITY ACTIVE_HIGH" *) input wire cap_reset,
 input wire terminal_req,observed_stop,confirmed_freeze,clock_ok,input wire arm_req,frame_release_req,abort_release_req,
 input wire vdma_frame_done,vdma_reset_done,vdma_stopped,discarded,
 input wire monitor_idle,monitor_fault,input wire vdma_fault,
 output wire arm_seen,frame_pending,abort_pending,capture_active,fault,
 output wire monitor_idle_ctrl,monitor_fault_ctrl,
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
 wire reset_async=ctrl_reset | cap_reset;
 (* ASYNC_REG="TRUE" *) reg [1:0] idle_sync=0,fault_sync=0,guard_reset_pipe=2'b11;
 assign monitor_idle_ctrl=idle_sync[1], monitor_fault_ctrl=fault_sync[1];
 always @(posedge ctrl_clk or posedge reset_async)begin
  if(reset_async)guard_reset_pipe<=2'b11;else guard_reset_pipe<={guard_reset_pipe[0],1'b0};
 end
 always @(posedge ctrl_clk) begin
  if(guard_reset_pipe[1]) begin idle_sync<=0;fault_sync<=0;end
  else begin idle_sync<={idle_sync[0],monitor_idle};fault_sync<={fault_sync[0],monitor_fault};end
 end
 wire frame_ack,abort_done,txn_fault,guard_fault;
 
 wire terminal_ack,terminal_fault,terminal_locked;
 assign fault=txn_fault|guard_fault|fault_sync[1]|terminal_fault;
 snes_terminal_discard terminal(.clk(ctrl_clk),.reset(guard_reset_pipe[1]),.request(terminal_req),
  .halted(observed_stop),.frozen(confirmed_freeze),.idle(idle_sync[1]),.healthy(clock_ok && !fault_sync[1]),
  .discarded(discarded),.release_req(abort_release_req),.abort_pending(abort_pending),
  .arm_req(arm_req),.release_ack(terminal_ack),.locked(terminal_locked),.fault(terminal_fault));
 
 snes_capture_release_guard guard(.clk(ctrl_clk),.reset(guard_reset_pipe[1]),.frame_pending(frame_pending),.abort_pending(abort_pending),
  .frame_release_req(frame_release_req),.abort_release_req(abort_release_req),.vdma_frame_done(vdma_frame_done),
  .vdma_reset_done(vdma_reset_done),.vdma_stopped(vdma_stopped),.write_idle(idle_sync[1]),.write_fault(fault_sync[1]),
  .vdma_fault(vdma_fault),.discarded(discarded),.frame_ack(frame_ack),.abort_done(abort_done),.fault(guard_fault));
 snes_capture_transaction #(.WIDTH(256),.HEIGHT(224)) txn(.reset_async(reset_async),.ctrl_clk(ctrl_clk),.cap_clk(cap_clk),
  .arm_req(arm_req && !terminal_locked),.frame_ack(frame_ack),.abort_done(terminal_ack),.arm_seen(arm_seen),.frame_pending(frame_pending),
  .abort_pending(abort_pending),.capture_active(capture_active),.fault(txn_fault),
  .s_data(s_data),.s_valid(s_valid),.s_sof(s_sof),.s_eol(s_eol),.s_ready(s_ready),.s_commit_valid(s_commit_valid),
  .s_commit_ready(s_commit_ready),.s_abort_req(s_abort_req),.s_abort_ack(s_abort_ack),
  .m_data(m_data),.m_valid(m_valid),.m_sof(m_sof),.m_eol(m_eol),.m_ready(m_ready));
endmodule


