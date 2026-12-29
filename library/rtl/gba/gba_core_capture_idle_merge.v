`timescale 1ns/1ps
module gba_core_capture_idle_merge(input wire core_idle,capture_idle,output wire idle);
 assign idle=core_idle && capture_idle;
endmodule
