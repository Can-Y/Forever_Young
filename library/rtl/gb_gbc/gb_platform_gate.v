`timescale 1ns/1ps
// All inputs are PS-clock-domain levels. Faults prohibit new capture/commands;
// they never assert resets or assert that pending AXI work has drained.
module gb_platform_gate(input wire clk,reset,input wire core_ready,cap_ready,vdma_ready,mail_dst_up,
 input wire core_clock_fault,cap_clock_fault,vdma_clock_fault,axi_fault,capture_fault,arm_req,
 output wire boot_fault,ready,output reg arm_allowed,output wire capture_status_fault);
 assign boot_fault=core_clock_fault|cap_clock_fault|vdma_clock_fault;
 assign capture_status_fault=capture_fault|core_clock_fault|cap_clock_fault|vdma_clock_fault;
 assign ready=core_ready&&cap_ready&&vdma_ready&&mail_dst_up&&!boot_fault&&!axi_fault&&!capture_fault;
 // Register the source-domain handshake level before the capture-domain
 // two-stage synchronizer; the PS driver holds arm_req until arm_seen.
 always @(posedge clk) if(reset)arm_allowed<=0;else arm_allowed<=arm_req&&ready;
endmodule
