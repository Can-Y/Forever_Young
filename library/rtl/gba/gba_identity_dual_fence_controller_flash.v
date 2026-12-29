`timescale 1ns/1ps
// Experimental wiring only: configured, clock_ok and vdma_stopped need real
// independent evidence. Not a complete PL switching or DDR ownership proof.
module gba_identity_dual_fence_controller_flash #(parameter integer ID_TIMEOUT=1000,HB_TIMEOUT=1000,STOP_TIMEOUT=1000)(
 input wire clk,reset,configured,verify_request,start_request,stop_request,clock_ok,
 input wire core_idle,control_idle,vdma_stopped,cart_frozen,s2mm_frozen,cart_fault,
 input wire rm_ack,input wire [31:0] rm_id,rm_abi,input wire rm_heartbeat,
 output wire rm_request,hold,quiesce,freeze,s2mm_freeze,stop_vdma,running,stop_safe,failed,verified,id_fault
);
 wire identity_hold;
 dfx_identity_static #(.TIMEOUT(ID_TIMEOUT),.HB_TIMEOUT(HB_TIMEOUT)) identity(
  .clk(clk),.reset(reset),.isolated(hold && freeze && !running),.configured(configured),
  .verify_request(verify_request),.invalidate(1'b0),.expected_id(32'h47424120),.expected_abi(32'h47420004),
  .rm_ack(rm_ack),.rm_id(rm_id),.rm_abi(rm_abi),.rm_heartbeat(rm_heartbeat),
  .rm_request(rm_request),.hold_isolation(identity_hold),.verified(verified),.fault(id_fault),.seen_id(),.seen_abi());
 gba_run_isolation_candidate #(.TIMEOUT(STOP_TIMEOUT)) run_control(
  .clk(clk),.reset(reset),.start_req(start_request),.stop_req(stop_request),
  .id_ok(verified && !identity_hold),.clock_ok(clock_ok && configured),.core_idle(core_idle),.control_idle(control_idle),
  .vdma_stopped(vdma_stopped && s2mm_frozen),.cart_frozen(cart_frozen),.fault(cart_fault || id_fault),
  .hold(hold),.quiesce(quiesce),.freeze(freeze),.stop_vdma(stop_vdma),.running(running),.stop_safe(stop_safe),.failed(failed));
 assign s2mm_freeze=stop_vdma && vdma_stopped;
endmodule
