`timescale 1ns/1ps
module gba_control_status_pack(input wire configured,clock_ok,verified,running,stop_safe,failed,id_fault,vdma_stopped,s2mm_frozen,output wire [8:0] status);
 assign status={s2mm_frozen,vdma_stopped,id_fault,failed,stop_safe,running,verified,clock_ok,configured};
endmodule
