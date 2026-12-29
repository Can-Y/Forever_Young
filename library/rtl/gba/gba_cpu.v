`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_cpu_Barch_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e
  (input  clk100,
   input  gb_on,
   input  reset,
   input [101:0] rx_savestate_bus, output [101:0] tx_savestate_bus,
   output [31:0] gb_bus_adr,
   output gb_bus_rnw,
   output gb_bus_ena,
   output [1:0] gb_bus_acc,
   output [31:0] gb_bus_dout,
   input  [31:0] gb_bus_din,
   input  gb_bus_done,
   input  [14:0] wait_cnt_value,
   input  wait_cnt_update,
   input  [1:0] underclock,
   output [1:0] bus_lowbits,
   input  settle,
   input  dma_on,
   input  do_step,
   output pause_safe,
   output done,
   output cpu_bus_idle,
   output pc_in_bios,
   output [31:0] lastread,
   output jump_out,
   output [7:0] new_cycles_out,
   output new_cycles_valid,
   input  dma_new_cycles,
   input  dma_first_cycles,
   input  dma_dword_cycles,
   input  dma_torom,
   input  dma_init_cycles,
   input  [3:0] dma_cycles_adrup,
   input  [15:0] irp_in,
   input  cpu_irp,
   input  new_halt,
   input  [31:0] dispstat_debug,
   input  [31:0] debug_fifocount,
   input  [31:0] timerdebug0,
   input  [31:0] timerdebug1,
   input  [31:0] timerdebug2,
   input  [31:0] timerdebug3,
   output [31:0] debug_cpu_pc,
   output [31:0] debug_cpu_mixed);
  wire [101:0] esc_n8555_o ;
  wire [31:0] n8556;
  wire [31:0] n8557;
  wire [27:0] n8558;
  wire n8559;
  wire n8560;
  wire n8561;
  wire [1:0] n8562;
  wire [3:0] n8563;
  wire n8564;
  wire thumbmode;
  wire halt;
  wire irq_disable;
  wire fiq_disable;
  wire flag_zero;
  wire flag_carry;
  wire flag_negative;
  wire flag_v_overflow;
  wire [3:0] cpu_mode;
  wire [3:0] cpu_mode_old;
  wire [575:0] regs;
  wire [31:0] regs_plus_12;
  wire [31:0] block_pc_next;
  wire [31:0] pc;
  wire [31:0] regs_0_8;
  wire [31:0] regs_0_9;
  wire [31:0] regs_0_10;
  wire [31:0] regs_0_11;
  wire [31:0] regs_0_12;
  wire [31:0] regs_0_13;
  wire [31:0] regs_0_14;
  wire [31:0] regs_1_8;
  wire [31:0] regs_1_9;
  wire [31:0] regs_1_10;
  wire [31:0] regs_1_11;
  wire [31:0] regs_1_12;
  wire [31:0] regs_1_13;
  wire [31:0] regs_1_14;
  wire [31:0] regs_1_17;
  wire [31:0] regs_2_13;
  wire [31:0] regs_2_14;
  wire [31:0] regs_2_17;
  wire [31:0] regs_3_13;
  wire [31:0] regs_3_14;
  wire [31:0] regs_3_17;
  wire [31:0] regs_4_13;
  wire [31:0] regs_4_14;
  wire [31:0] regs_4_17;
  wire [31:0] regs_5_13;
  wire [31:0] regs_5_14;
  wire [31:0] regs_5_17;
  wire jump;
  wire [31:0] new_pc;
  wire branchnext;
  wire blockr15jump;
  wire [3:0] decode_cycles;
  wire [7:0] execute_cycles;
  wire [4:0] execute_addcycles;
  wire [4:0] dataticksaccess16;
  wire [4:0] dataticksaccess32;
  wire [4:0] dataticksaccessseq32;
  wire [4:0] codeticksaccess16;
  wire [4:0] codeticksaccess32;
  wire [4:0] codeticksaccessseq16;
  wire [4:0] codeticksaccessseq32;
  wire [4:0] codeticksaccessjump16;
  wire [4:0] codeticksaccessjump32;
  wire [4:0] codeticksaccessseqjump16;
  wire [4:0] codeticksaccessseqjump32;
  wire [4:0] codeticksaccess1632;
  wire [4:0] codeticksaccessseq1632;
  wire [4:0] codebaseaccess1632;
  wire [4:0] codebaseaccessseq1632;
  wire [4:0] nextopcodeaccessseq16;
  wire [4:0] nextopcodeaccessseq32;
  wire [79:0] memorywait16;
  wire [79:0] memorywait32;
  wire [79:0] memorywaitseq16;
  wire [79:0] memorywaitseq32;
  wire wait_cnt_update_1;
  wire busprefetchenable;
  wire busprefetchadd;
  wire busprefetchsub;
  wire busprefetchclear;
  wire [6:0] busprefetchcnt;
  wire [6:0] busprefetchmax;
  wire [4:0] prefetch_addcycles;
  wire [4:0] prefetch_subcycles;
  wire wait_fetch;
  wire skip_pending_fetch;
  wire fetch_ack;
  wire fetch_available;
  wire [31:0] fetch_data;
  wire decode_request;
  wire [31:0] decode_data;
  wire [31:0] decode_pc;
  wire [3:0] decode_condition;
  wire [1:0] state_decode;
  wire execute_start;
  wire calc_done;
  wire executebus;
  wire [31:0] execute_pc;
  wire [31:0] execute_pcprev;
  wire [2:0] halt_cnt;
  wire irq_calc;
  wire [2:0] irq_delay;
  wire irq_triggerhold;
  wire [31:0] calc_result;
  wire [3:0] writeback_reg;
  wire execute_writeback_calc;
  wire execute_writeback_r17;
  wire execute_writeback_userreg;
  wire execute_switchregs;
  wire execute_savestate;
  wire execute_swi;
  wire execute_irp;
  wire state_execute;
  wire [4:0] decode_functions_detail;
  wire [2:0] decode_datareceivetype;
  wire decode_clearbit1;
  wire [3:0] decode_rdest;
  wire [3:0] decode_rn_op1;
  wire [3:0] decode_rm_op2;
  wire decode_alu_use_immi;
  wire decode_alu_use_shift;
  wire [31:0] decode_immidiate;
  wire [7:0] decode_shiftsettings;
  wire decode_shiftcarry;
  wire decode_useoldcarry;
  wire decode_updateflags;
  wire [3:0] decode_muladd;
  wire decode_mul_signed;
  wire decode_mul_useadd;
  wire decode_mul_long;
  wire decode_writeback;
  wire decode_switch_op;
  wire decode_set_thumbmode;
  wire decode_branch_usereg;
  wire decode_branch_link;
  wire [25:0] decode_branch_immi;
  wire [1:0] decode_datatransfer_type;
  wire decode_datatransfer_preadd;
  wire decode_datatransfer_addup;
  wire decode_datatransfer_writeback;
  wire [11:0] decode_datatransfer_addvalue;
  wire decode_datatransfer_shiftval;
  wire decode_datatransfer_regoffset;
  wire decode_datatransfer_swap;
  wire decode_block_usermoderegs;
  wire decode_block_switchmode;
  wire [7:0] decode_block_addrmod;
  wire [7:0] decode_block_endmod;
  wire [7:0] decode_block_addrmod_baserlist;
  wire [15:0] decode_block_reglist;
  wire decode_block_emptylist;
  wire decode_psr_with_spsr;
  wire decode_leaveirp;
  wire decode_leaveirp_user;
  wire [4:0] execute_functions_detail;
  wire [2:0] execute_datareceivetype;
  wire execute_clearbit1;
  wire [3:0] execute_rdest;
  wire [3:0] execute_rn_op1;
  wire [3:0] execute_rm_op2;
  wire execute_alu_use_immi;
  wire execute_alu_use_shift;
  wire [31:0] execute_immidiate;
  wire [7:0] execute_shiftsettings;
  wire execute_shiftcarry;
  wire execute_useoldcarry;
  wire execute_updateflags;
  wire [3:0] execute_muladd;
  wire execute_mul_signed;
  wire execute_mul_useadd;
  wire execute_mul_long;
  wire execute_writeback;
  wire execute_switch_op;
  wire execute_set_thumbmode;
  wire execute_branch_usereg;
  wire execute_branch_link;
  wire [25:0] execute_branch_immi;
  wire [1:0] execute_datatransfer_type;
  wire execute_datatransfer_preadd;
  wire execute_datatransfer_addup;
  wire execute_datatransfer_writeback;
  wire [11:0] execute_datatransfer_addvalue;
  wire execute_datatransfer_shiftval;
  wire execute_datatransfer_regoffset;
  wire execute_datatransfer_swap;
  wire execute_block_usermoderegs;
  wire execute_block_switchmode;
  wire [7:0] execute_block_addrmod;
  wire [7:0] execute_block_endmod;
  wire [7:0] execute_block_addrmod_baserlist;
  wire [15:0] execute_block_reglist;
  wire execute_block_emptylist;
  wire execute_psr_with_spsr;
  wire execute_leaveirp;
  wire execute_leaveirp_user;
  wire [2:0] alu_stage;
  wire [31:0] alu_op1;
  wire [31:0] alu_op2;
  wire [31:0] alu_result;
  wire [32:0] alu_result_add;
  wire alu_shiftercarry;
  wire [2:0] mul_stage;
  wire [31:0] mul_op1;
  wire [31:0] mul_op2;
  wire [31:0] mul_opaddlow;
  wire [31:0] mul_opaddhigh;
  wire [63:0] mul_result;
  wire [1:0] mul_wait;
  wire shifter_start;
  wire [31:0] shiftreg;
  wire [7:0] shiftbyreg;
  wire [31:0] shiftresult;
  wire shiftercarry;
  wire [1:0] shiftwait;
  wire [7:0] shiftamount;
  wire [31:0] shiftervalue;
  wire shift_rrx;
  wire shiftercarry_lsl;
  wire shiftercarry_rsl;
  wire shiftercarry_ars;
  wire shiftercarry_ror;
  wire shiftercarry_rrx;
  wire [31:0] shiftresult_lsl;
  wire [31:0] shiftresult_rsl;
  wire [31:0] shiftresult_ars;
  wire [31:0] shiftresult_ror;
  wire [31:0] shiftresult_rrx;
  wire [31:0] bus_fetch_adr;
  wire bus_fetch_rnw;
  wire [1:0] bus_fetch_acc;
  wire [31:0] bus_execute_adr;
  wire bus_execute_rnw;
  wire bus_execute_ena;
  wire [1:0] bus_execute_acc;
  wire [2:0] data_rw_stage;
  wire [31:0] busaddress;
  wire [31:0] busaddmod;
  wire swap_write;
  wire first_mem_access;
  wire [2:0] block_rw_stage;
  wire [3:0] block_regindex;
  wire [31:0] endaddress;
  wire [31:0] endaddressrlist;
  wire [31:0] block_writevalue;
  wire [15:0] block_reglist;
  wire [31:0] block_switch_pc;
  wire [1:0] msr_stage;
  wire [31:0] msr_value;
  wire [31:0] msr_writebackvalue;
  wire [31:0] savestate_pc;
  wire [575:0] savestate_regs;
  wire [31:0] savestate_regs_0_8;
  wire [31:0] savestate_regs_0_9;
  wire [31:0] savestate_regs_0_10;
  wire [31:0] savestate_regs_0_11;
  wire [31:0] savestate_regs_0_12;
  wire [31:0] savestate_regs_0_13;
  wire [31:0] savestate_regs_0_14;
  wire [31:0] savestate_regs_1_8;
  wire [31:0] savestate_regs_1_9;
  wire [31:0] savestate_regs_1_10;
  wire [31:0] savestate_regs_1_11;
  wire [31:0] savestate_regs_1_12;
  wire [31:0] savestate_regs_1_13;
  wire [31:0] savestate_regs_1_14;
  wire [31:0] savestate_regs_1_17;
  wire [31:0] savestate_regs_2_13;
  wire [31:0] savestate_regs_2_14;
  wire [31:0] savestate_regs_2_17;
  wire [31:0] savestate_regs_3_13;
  wire [31:0] savestate_regs_3_14;
  wire [31:0] savestate_regs_3_17;
  wire [31:0] savestate_regs_4_13;
  wire [31:0] savestate_regs_4_14;
  wire [31:0] savestate_regs_4_17;
  wire [31:0] savestate_regs_5_13;
  wire [31:0] savestate_regs_5_14;
  wire [31:0] savestate_regs_5_17;
  wire savestate_halt;
  wire savestate_flag_zero;
  wire savestate_flag_carry;
  wire savestate_flag_negative;
  wire savestate_flag_v_overflow;
  wire savestate_thumbmode;
  wire [3:0] savestate_cpu_mode;
  wire savestate_irq_disable;
  wire savestate_fiq_disable;
  wire [11:0] savestate_mixed_in;
  wire [11:0] savestate_mixed_out;
  wire [31:0] esc_isavestate_pc_dout ;
  wire esc_isavestate_pc_written ;
  wire [3:0] esc_isavestate_pc_bena ;
  wire [101:0] n8822;
  wire [31:0] esc_gsavestate_regs_n1_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n1_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n1_isavestate_regs_bena ;
  wire [101:0] n8825;
  wire [31:0] n8827;
  wire [31:0] esc_gsavestate_regs_n2_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n2_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n2_isavestate_regs_bena ;
  wire [101:0] n8829;
  wire [31:0] n8831;
  wire [31:0] esc_gsavestate_regs_n3_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n3_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n3_isavestate_regs_bena ;
  wire [101:0] n8833;
  wire [31:0] n8835;
  wire [31:0] esc_gsavestate_regs_n4_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n4_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n4_isavestate_regs_bena ;
  wire [101:0] n8837;
  wire [31:0] n8839;
  wire [31:0] esc_gsavestate_regs_n5_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n5_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n5_isavestate_regs_bena ;
  wire [101:0] n8841;
  wire [31:0] n8843;
  wire [31:0] esc_gsavestate_regs_n6_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n6_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n6_isavestate_regs_bena ;
  wire [101:0] n8845;
  wire [31:0] n8847;
  wire [31:0] esc_gsavestate_regs_n7_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n7_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n7_isavestate_regs_bena ;
  wire [101:0] n8849;
  wire [31:0] n8851;
  wire [31:0] esc_gsavestate_regs_n8_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n8_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n8_isavestate_regs_bena ;
  wire [101:0] n8853;
  wire [31:0] n8855;
  wire [31:0] esc_gsavestate_regs_n9_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n9_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n9_isavestate_regs_bena ;
  wire [101:0] n8857;
  wire [31:0] n8859;
  wire [31:0] esc_gsavestate_regs_n10_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n10_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n10_isavestate_regs_bena ;
  wire [101:0] n8861;
  wire [31:0] n8863;
  wire [31:0] esc_gsavestate_regs_n11_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n11_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n11_isavestate_regs_bena ;
  wire [101:0] n8865;
  wire [31:0] n8867;
  wire [31:0] esc_gsavestate_regs_n12_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n12_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n12_isavestate_regs_bena ;
  wire [101:0] n8869;
  wire [31:0] n8871;
  wire [31:0] esc_gsavestate_regs_n13_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n13_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n13_isavestate_regs_bena ;
  wire [101:0] n8873;
  wire [31:0] n8875;
  wire [31:0] esc_gsavestate_regs_n14_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n14_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n14_isavestate_regs_bena ;
  wire [101:0] n8877;
  wire [31:0] n8879;
  wire [31:0] esc_gsavestate_regs_n15_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n15_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n15_isavestate_regs_bena ;
  wire [101:0] n8881;
  wire [31:0] n8883;
  wire [31:0] esc_gsavestate_regs_n16_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n16_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n16_isavestate_regs_bena ;
  wire [101:0] n8885;
  wire [31:0] n8887;
  wire [31:0] esc_gsavestate_regs_n17_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n17_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n17_isavestate_regs_bena ;
  wire [101:0] n8889;
  wire [31:0] n8891;
  wire [31:0] esc_gsavestate_regs_n18_isavestate_regs_dout ;
  wire esc_gsavestate_regs_n18_isavestate_regs_written ;
  wire [3:0] esc_gsavestate_regs_n18_isavestate_regs_bena ;
  wire [101:0] n8893;
  wire [31:0] n8895;
  wire [31:0] esc_isavestate_regs_0_8_dout ;
  wire esc_isavestate_regs_0_8_written ;
  wire [3:0] esc_isavestate_regs_0_8_bena ;
  wire [101:0] n8897;
  wire [31:0] esc_isavestate_regs_0_9_dout ;
  wire esc_isavestate_regs_0_9_written ;
  wire [3:0] esc_isavestate_regs_0_9_bena ;
  wire [101:0] n8900;
  wire [31:0] esc_isavestate_regs_0_10_dout ;
  wire esc_isavestate_regs_0_10_written ;
  wire [3:0] esc_isavestate_regs_0_10_bena ;
  wire [101:0] n8903;
  wire [31:0] esc_isavestate_regs_0_11_dout ;
  wire esc_isavestate_regs_0_11_written ;
  wire [3:0] esc_isavestate_regs_0_11_bena ;
  wire [101:0] n8906;
  wire [31:0] esc_isavestate_regs_0_12_dout ;
  wire esc_isavestate_regs_0_12_written ;
  wire [3:0] esc_isavestate_regs_0_12_bena ;
  wire [101:0] n8909;
  wire [31:0] esc_isavestate_regs_0_13_dout ;
  wire esc_isavestate_regs_0_13_written ;
  wire [3:0] esc_isavestate_regs_0_13_bena ;
  wire [101:0] n8912;
  wire [31:0] esc_isavestate_regs_0_14_dout ;
  wire esc_isavestate_regs_0_14_written ;
  wire [3:0] esc_isavestate_regs_0_14_bena ;
  wire [101:0] n8915;
  wire [31:0] esc_isavestate_regs_1_8_dout ;
  wire esc_isavestate_regs_1_8_written ;
  wire [3:0] esc_isavestate_regs_1_8_bena ;
  wire [101:0] n8918;
  wire [31:0] esc_isavestate_regs_1_9_dout ;
  wire esc_isavestate_regs_1_9_written ;
  wire [3:0] esc_isavestate_regs_1_9_bena ;
  wire [101:0] n8921;
  wire [31:0] esc_isavestate_regs_1_10_dout ;
  wire esc_isavestate_regs_1_10_written ;
  wire [3:0] esc_isavestate_regs_1_10_bena ;
  wire [101:0] n8924;
  wire [31:0] esc_isavestate_regs_1_11_dout ;
  wire esc_isavestate_regs_1_11_written ;
  wire [3:0] esc_isavestate_regs_1_11_bena ;
  wire [101:0] n8927;
  wire [31:0] esc_isavestate_regs_1_12_dout ;
  wire esc_isavestate_regs_1_12_written ;
  wire [3:0] esc_isavestate_regs_1_12_bena ;
  wire [101:0] n8930;
  wire [31:0] esc_isavestate_regs_1_13_dout ;
  wire esc_isavestate_regs_1_13_written ;
  wire [3:0] esc_isavestate_regs_1_13_bena ;
  wire [101:0] n8933;
  wire [31:0] esc_isavestate_regs_1_14_dout ;
  wire esc_isavestate_regs_1_14_written ;
  wire [3:0] esc_isavestate_regs_1_14_bena ;
  wire [101:0] n8936;
  wire [31:0] esc_isavestate_regs_1_17_dout ;
  wire esc_isavestate_regs_1_17_written ;
  wire [3:0] esc_isavestate_regs_1_17_bena ;
  wire [101:0] n8939;
  wire [31:0] esc_isavestate_regs_2_13_dout ;
  wire esc_isavestate_regs_2_13_written ;
  wire [3:0] esc_isavestate_regs_2_13_bena ;
  wire [101:0] n8942;
  wire [31:0] esc_isavestate_regs_2_14_dout ;
  wire esc_isavestate_regs_2_14_written ;
  wire [3:0] esc_isavestate_regs_2_14_bena ;
  wire [101:0] n8945;
  wire [31:0] esc_isavestate_regs_2_17_dout ;
  wire esc_isavestate_regs_2_17_written ;
  wire [3:0] esc_isavestate_regs_2_17_bena ;
  wire [101:0] n8948;
  wire [31:0] esc_isavestate_regs_3_13_dout ;
  wire esc_isavestate_regs_3_13_written ;
  wire [3:0] esc_isavestate_regs_3_13_bena ;
  wire [101:0] n8951;
  wire [31:0] esc_isavestate_regs_3_14_dout ;
  wire esc_isavestate_regs_3_14_written ;
  wire [3:0] esc_isavestate_regs_3_14_bena ;
  wire [101:0] n8954;
  wire [31:0] esc_isavestate_regs_3_17_dout ;
  wire esc_isavestate_regs_3_17_written ;
  wire [3:0] esc_isavestate_regs_3_17_bena ;
  wire [101:0] n8957;
  wire [31:0] esc_isavestate_regs_4_13_dout ;
  wire esc_isavestate_regs_4_13_written ;
  wire [3:0] esc_isavestate_regs_4_13_bena ;
  wire [101:0] n8960;
  wire [31:0] esc_isavestate_regs_4_14_dout ;
  wire esc_isavestate_regs_4_14_written ;
  wire [3:0] esc_isavestate_regs_4_14_bena ;
  wire [101:0] n8963;
  wire [31:0] esc_isavestate_regs_4_17_dout ;
  wire esc_isavestate_regs_4_17_written ;
  wire [3:0] esc_isavestate_regs_4_17_bena ;
  wire [101:0] n8966;
  wire [31:0] esc_isavestate_regs_5_13_dout ;
  wire esc_isavestate_regs_5_13_written ;
  wire [3:0] esc_isavestate_regs_5_13_bena ;
  wire [101:0] n8969;
  wire [31:0] esc_isavestate_regs_5_14_dout ;
  wire esc_isavestate_regs_5_14_written ;
  wire [3:0] esc_isavestate_regs_5_14_bena ;
  wire [101:0] n8972;
  wire [31:0] esc_isavestate_regs_5_17_dout ;
  wire esc_isavestate_regs_5_17_written ;
  wire [3:0] esc_isavestate_regs_5_17_bena ;
  wire [101:0] n8975;
  wire esc_isavestate_cpumixed_written ;
  wire [3:0] esc_isavestate_cpumixed_bena ;
  wire [101:0] n8978;
  wire n8981;
  wire n8982;
  wire n8983;
  wire n8984;
  wire n8985;
  wire n8986;
  wire [3:0] n8987;
  wire n8988;
  wire n8989;
  wire n8992;
  wire n8994;
  wire n8995;
  wire n8996;
  wire n8997;
  wire n8998;
  wire n8999;
  wire n9000;
  wire n9001;
  wire n9002;
  wire n9003;
  wire n9004;
  wire n9005;
  wire n9006;
  wire n9007;
  wire n9008;
  wire n9009;
  wire n9010;
  wire n9011;
  wire [31:0] n9013;
  wire n9014;
  wire n9016;
  wire [1:0] n9017;
  wire [3:0] n9019;
  wire n9021;
  wire n9022;
  wire n9028;
  wire n9030;
  wire n9031;
  wire n9033;
  wire n9034;
  wire n9035;
  wire n9036;
  wire n9039;
  wire [31:0] n9040;
  wire [31:0] n9041;
  wire [31:0] n9042;
  wire [31:0] n9043;
  wire [31:0] n9044;
  wire [31:0] n9045;
  wire [31:0] n9046;
  wire [31:0] n9047;
  wire [31:0] n9048;
  wire [31:0] n9049;
  wire [31:0] n9050;
  wire [31:0] n9051;
  wire [31:0] n9052;
  wire [31:0] n9053;
  wire [31:0] n9054;
  wire [31:0] n9055;
  wire [31:0] n9056;
  wire [31:0] n9057;
  wire n9058;
  wire n9059;
  wire n9060;
  wire n9061;
  wire [31:0] n9063;
  wire [31:0] n9065;
  wire [31:0] n9066;
  wire [1:0] n9069;
  wire [31:0] n9070;
  wire n9073;
  wire n9077;
  wire [31:0] n9078;
  wire n9080;
  wire [1:0] n9081;
  wire n9082;
  wire n9083;
  wire [3:0] n9084;
  wire n9086;
  wire n9087;
  wire n9088;
  wire [15:0] n9089;
  wire [15:0] n9090;
  wire [15:0] n9091;
  wire [15:0] n9092;
  wire [15:0] n9093;
  wire [15:0] n9094;
  wire [15:0] n9095;
  wire [15:0] n9096;
  wire [31:0] n9097;
  wire [31:0] n9098;
  wire [31:0] n9099;
  wire [31:0] n9100;
  wire [31:0] n9101;
  wire n9103;
  wire [31:0] n9104;
  wire n9105;
  wire n9107;
  wire n9108;
  wire n9109;
  wire n9110;
  wire n9111;
  wire n9112;
  wire n9113;
  wire n9114;
  wire n9115;
  wire n9116;
  wire n9117;
  wire n9118;
  wire n9119;
  wire [31:0] n9121;
  wire [31:0] n9123;
  wire [31:0] n9124;
  wire [1:0] n9127;
  wire [31:0] n9128;
  wire n9130;
  wire n9133;
  wire [31:0] n9134;
  wire n9136;
  wire [1:0] n9137;
  wire n9138;
  wire n9139;
  wire n9141;
  wire n9142;
  wire n9143;
  wire n9144;
  wire n9145;
  wire n9147;
  wire n9148;
  wire n9150;
  wire [31:0] n9151;
  wire [31:0] n9152;
  wire n9153;
  wire n9154;
  wire n9155;
  wire n9158;
  wire [31:0] n9159;
  wire [31:0] n9160;
  wire n9161;
  wire [1:0] n9162;
  wire [3:0] n9163;
  wire [3:0] n9166;
  wire [31:0] n9169;
  wire [31:0] n9171;
  wire [4:0] n9172;
  wire [3:0] n9173;
  wire [3:0] n9176;
  wire [31:0] n9179;
  wire [31:0] n9181;
  wire [4:0] n9182;
  wire n9183;
  wire n9184;
  wire n9185;
  wire n9186;
  wire [31:0] n9187;
  wire [3:0] n9188;
  wire [3:0] n9189;
  wire [3:0] n9190;
  wire [3:0] n9191;
  wire n9193;
  wire [31:0] n9194;
  wire [31:0] n9195;
  wire [1:0] n9197;
  wire n9199;
  wire n9201;
  wire n9203;
  wire n9204;
  wire n9205;
  wire n9206;
  wire n9207;
  wire n9208;
  wire n9209;
  wire n9210;
  wire n9212;
  wire [1:0] n9214;
  wire n9216;
  wire [2:0] n9217;
  reg [3:0] n9219;
  reg n9221;
  reg [31:0] n9223;
  reg [31:0] n9225;
  reg [1:0] n9228;
  wire [3:0] n9229;
  wire n9231;
  wire [31:0] n9232;
  wire [31:0] n9233;
  wire [1:0] n9235;
  wire n9237;
  wire [1:0] n9238;
  wire [2:0] n9239;
  wire [3:0] n9240;
  wire [23:0] n9242;
  wire [24:0] n9243;
  wire [25:0] n9244;
  wire [26:0] n9245;
  wire [27:0] n9247;
  wire [31:0] n9248;
  wire [7:0] n9250;
  wire n9253;
  wire [3:0] n9256;
  wire [31:0] n9259;
  wire [31:0] n9261;
  wire [30:0] n9262;
  wire [7:0] n9263;
  wire [3:0] n9266;
  wire [31:0] n9269;
  wire [31:0] n9271;
  wire [30:0] n9272;
  wire [7:0] n9273;
  wire [7:0] n9274;
  wire [3:0] n9277;
  wire [31:0] n9280;
  wire [31:0] n9282;
  wire [30:0] n9283;
  wire [7:0] n9284;
  wire [7:0] n9285;
  wire [3:0] n9288;
  wire [31:0] n9291;
  wire [31:0] n9293;
  wire [30:0] n9294;
  wire [7:0] n9295;
  wire [3:0] n9298;
  wire [31:0] n9301;
  wire [31:0] n9303;
  wire [30:0] n9304;
  wire [7:0] n9305;
  wire [7:0] n9306;
  wire [3:0] n9309;
  wire [31:0] n9312;
  wire [31:0] n9314;
  wire [30:0] n9315;
  wire [7:0] n9316;
  wire [7:0] n9317;
  wire [7:0] n9318;
  wire [7:0] n9319;
  wire n9321;
  wire n9323;
  wire [4:0] n9325;
  wire [4:0] n9327;
  wire [31:0] n9329;
  wire [511:0] n9330;
  wire [575:0] n9331;
  wire [31:0] n9333;
  wire [511:0] n9334;
  wire [575:0] n9335;
  wire [575:0] n9336;
  wire [31:0] n9337;
  wire [511:0] n9338;
  wire [575:0] n9339;
  wire [575:0] n9340;
  wire [31:0] n9341;
  wire [31:0] n9342;
  wire [30:0] n9344;
  wire n9346;
  wire n9348;
  wire n9350;
  wire n9352;
  wire n9354;
  wire n9356;
  wire n9358;
  wire [6:0] n9359;
  reg [31:0] n9360;
  reg [31:0] n9361;
  reg [31:0] n9362;
  reg [31:0] n9363;
  reg [31:0] n9364;
  reg [31:0] n9365;
  reg [31:0] n9366;
  wire [31:0] n9367;
  wire [31:0] n9368;
  wire [31:0] n9369;
  wire [31:0] n9370;
  wire [31:0] n9371;
  wire [31:0] n9372;
  wire [31:0] n9373;
  wire n9375;
  wire n9377;
  wire n9378;
  wire n9379;
  wire [31:0] n9380;
  wire [31:0] n9381;
  wire n9383;
  wire [31:0] n9384;
  wire [31:0] n9385;
  wire [31:0] n9386;
  wire [31:0] n9387;
  wire [31:0] n9388;
  wire [31:0] n9389;
  wire [31:0] n9390;
  wire [31:0] n9391;
  wire [31:0] n9392;
  wire [31:0] n9393;
  wire n9395;
  wire [31:0] n9396;
  wire [31:0] n9397;
  wire [31:0] n9398;
  wire [31:0] n9399;
  wire [31:0] n9400;
  wire [31:0] n9401;
  wire [31:0] n9402;
  wire [31:0] n9403;
  wire [31:0] n9404;
  wire [31:0] n9405;
  wire [31:0] n9406;
  wire [31:0] n9407;
  wire [31:0] n9408;
  wire [31:0] n9409;
  wire n9411;
  wire n9413;
  wire n9414;
  wire [31:0] n9415;
  wire [31:0] n9416;
  wire n9418;
  wire [31:0] n9419;
  wire [31:0] n9420;
  wire [31:0] n9421;
  wire n9423;
  wire [31:0] n9424;
  wire [31:0] n9425;
  wire [31:0] n9426;
  wire n9428;
  wire [31:0] n9429;
  wire [31:0] n9430;
  wire [31:0] n9431;
  wire n9433;
  wire [31:0] n9434;
  wire [31:0] n9435;
  wire [31:0] n9436;
  wire n9438;
  wire [5:0] n9439;
  reg [31:0] n9440;
  reg [31:0] n9441;
  reg [31:0] n9442;
  reg [31:0] n9443;
  reg [31:0] n9444;
  reg [31:0] n9445;
  reg [31:0] n9446;
  reg [31:0] n9447;
  reg [31:0] n9448;
  reg [31:0] n9449;
  reg [31:0] n9450;
  reg [31:0] n9451;
  reg [31:0] n9452;
  reg [31:0] n9453;
  reg [31:0] n9454;
  reg [31:0] n9455;
  wire n9457;
  wire [159:0] n9458;
  wire [159:0] n9459;
  wire [159:0] n9460;
  wire n9462;
  wire [159:0] n9463;
  wire [159:0] n9464;
  wire n9466;
  wire n9468;
  wire n9469;
  wire n9470;
  wire [31:0] n9471;
  wire n9473;
  wire n9474;
  wire [31:0] n9475;
  wire [31:0] n9476;
  wire n9477;
  wire [31:0] n9478;
  wire n9480;
  wire n9481;
  wire [31:0] n9482;
  wire [31:0] n9483;
  wire n9484;
  wire [31:0] n9485;
  wire n9487;
  wire n9488;
  wire [31:0] n9489;
  wire n9491;
  wire n9492;
  wire [31:0] n9493;
  wire n9495;
  wire [5:0] n9496;
  reg [31:0] n9497;
  wire [31:0] n9498;
  reg [31:0] n9499;
  wire [31:0] n9500;
  reg [31:0] n9501;
  wire [223:0] n9502;
  wire [31:0] n9503;
  wire [223:0] n9504;
  wire [223:0] n9505;
  wire [255:0] n9506;
  wire n9508;
  wire n9509;
  wire n9510;
  wire n9511;
  wire n9512;
  wire [31:0] n9513;
  wire [31:0] n9514;
  wire n9515;
  wire n9516;
  wire n9517;
  wire n9518;
  wire n9519;
  wire n9520;
  wire [31:0] n9521;
  wire [31:0] n9522;
  wire [31:0] n9523;
  wire [31:0] n9524;
  wire [31:0] n9525;
  wire [31:0] n9526;
  wire [31:0] n9527;
  wire [31:0] n9528;
  wire [31:0] n9529;
  wire [31:0] n9530;
  wire [31:0] n9531;
  wire [31:0] n9532;
  wire [31:0] n9533;
  wire [31:0] n9534;
  wire n9535;
  wire n9536;
  wire [31:0] n9537;
  wire n9539;
  wire n9540;
  wire n9541;
  wire n9542;
  wire n9543;
  wire n9544;
  wire [2:0] n9546;
  wire [31:0] n9547;
  wire n9549;
  wire n9550;
  wire [31:0] n9551;
  wire [30:0] n9552;
  wire [31:0] n9553;
  wire [31:0] n9554;
  wire n9556;
  wire [31:0] n9557;
  wire [30:0] n9558;
  wire [31:0] n9559;
  wire [31:0] n9560;
  wire [2:0] n9561;
  wire [2:0] n9563;
  wire n9565;
  wire [2:0] n9566;
  wire n9567;
  wire n9568;
  wire n9569;
  wire n9570;
  wire n9571;
  wire n9572;
  wire n9573;
  wire n9575;
  wire [31:0] n9577;
  wire [31:0] n9579;
  wire [31:0] n9580;
  wire n9582;
  wire [7:0] n9584;
  wire [31:0] n9585;
  wire n9588;
  wire n9590;
  wire n9592;
  wire n9593;
  wire n9594;
  wire n9595;
  wire n9596;
  wire [31:0] n9597;
  wire n9599;
  wire [31:0] n9600;
  wire [31:0] n9602;
  wire [2:0] n9603;
  wire [7:0] n9605;
  wire n9607;
  wire [2:0] n9609;
  wire [7:0] n9610;
  wire n9611;
  wire [2:0] n9612;
  wire n9614;
  wire n9615;
  wire n9616;
  wire n9617;
  wire n9618;
  wire n9619;
  wire n9620;
  wire n9621;
  wire [31:0] n9623;
  wire [31:0] n9625;
  wire [31:0] n9626;
  wire [31:0] n9628;
  wire [31:0] n9630;
  wire [31:0] n9632;
  wire [31:0] n9633;
  wire n9636;
  wire n9638;
  wire n9639;
  wire n9642;
  wire n9644;
  wire n9647;
  wire n9649;
  wire n9650;
  wire n9653;
  wire n9655;
  wire n9658;
  wire n9660;
  wire n9661;
  wire n9664;
  wire n9666;
  wire n9669;
  wire n9671;
  wire n9672;
  wire n9675;
  wire n9677;
  wire n9678;
  wire n9679;
  wire n9682;
  wire n9684;
  wire n9685;
  wire n9686;
  wire n9689;
  wire n9691;
  wire n9692;
  wire n9695;
  wire n9697;
  wire n9698;
  wire n9701;
  wire n9703;
  wire n9704;
  wire n9705;
  wire n9706;
  wire n9709;
  wire n9711;
  wire n9712;
  wire n9713;
  wire n9716;
  wire n9718;
  wire n9720;
  wire [14:0] n9721;
  reg n9724;
  wire [7:0] n9727;
  wire n9730;
  wire [7:0] n9731;
  wire n9733;
  wire n9736;
  wire n9739;
  wire [31:0] n9741;
  wire [31:0] n9743;
  wire [31:0] n9744;
  wire n9746;
  wire n9747;
  wire n9748;
  wire [31:0] n9749;
  wire [31:0] n9750;
  wire [31:0] n9751;
  wire [31:0] n9752;
  wire [7:0] n9754;
  wire n9756;
  wire [31:0] n9757;
  wire [31:0] n9758;
  wire n9759;
  wire [4:0] n9760;
  wire [2:0] n9761;
  wire n9762;
  wire [3:0] n9763;
  wire [3:0] n9764;
  wire [3:0] n9765;
  wire n9766;
  wire n9767;
  wire [31:0] n9768;
  wire [7:0] n9769;
  wire n9770;
  wire n9771;
  wire n9772;
  wire [3:0] n9773;
  wire n9774;
  wire n9775;
  wire n9776;
  wire n9777;
  wire n9778;
  wire n9779;
  wire n9780;
  wire n9781;
  wire [25:0] n9782;
  wire [1:0] n9783;
  wire n9784;
  wire n9785;
  wire n9786;
  wire [11:0] n9787;
  wire n9788;
  wire n9789;
  wire n9790;
  wire n9791;
  wire n9792;
  wire [7:0] n9793;
  wire [7:0] n9794;
  wire [7:0] n9795;
  wire [15:0] n9796;
  wire n9797;
  wire n9798;
  wire n9799;
  wire n9800;
  wire n9803;
  wire [7:0] n9804;
  wire n9805;
  wire [31:0] n9806;
  wire [31:0] n9807;
  wire [31:0] n9808;
  wire [31:0] n9809;
  wire [7:0] n9810;
  wire n9812;
  wire [31:0] n9813;
  wire [31:0] n9814;
  wire n9815;
  wire n9816;
  wire [4:0] n9817;
  wire [2:0] n9818;
  wire n9819;
  wire [3:0] n9820;
  wire [3:0] n9821;
  wire [3:0] n9822;
  wire n9823;
  wire n9824;
  wire [31:0] n9825;
  wire [7:0] n9826;
  wire n9827;
  wire n9828;
  wire n9829;
  wire [3:0] n9830;
  wire n9831;
  wire n9832;
  wire n9833;
  wire n9834;
  wire n9835;
  wire n9836;
  wire n9837;
  wire n9838;
  wire [25:0] n9839;
  wire [1:0] n9840;
  wire n9841;
  wire n9842;
  wire n9843;
  wire [11:0] n9844;
  wire n9845;
  wire n9846;
  wire n9847;
  wire n9848;
  wire n9849;
  wire [7:0] n9850;
  wire [7:0] n9851;
  wire [7:0] n9852;
  wire [15:0] n9853;
  wire n9854;
  wire n9855;
  wire n9856;
  wire n9857;
  wire n9860;
  wire [7:0] n9861;
  wire n9862;
  wire n9863;
  wire [31:0] n9864;
  wire [31:0] n9865;
  wire [31:0] n9866;
  wire [31:0] n9867;
  wire [7:0] n9868;
  wire n9870;
  wire [31:0] n9871;
  wire [31:0] n9872;
  wire [2:0] n9873;
  wire n9875;
  wire n9876;
  wire n9877;
  wire [4:0] n9878;
  wire [2:0] n9879;
  wire n9880;
  wire [3:0] n9881;
  wire [3:0] n9882;
  wire [3:0] n9883;
  wire n9884;
  wire n9885;
  wire [31:0] n9886;
  wire [7:0] n9887;
  wire n9888;
  wire n9889;
  wire n9890;
  wire [3:0] n9891;
  wire n9892;
  wire n9893;
  wire n9894;
  wire n9895;
  wire n9896;
  wire n9897;
  wire n9898;
  wire n9899;
  wire [25:0] n9900;
  wire [1:0] n9901;
  wire n9902;
  wire n9903;
  wire n9904;
  wire [11:0] n9905;
  wire n9906;
  wire n9907;
  wire n9908;
  wire n9909;
  wire n9910;
  wire [7:0] n9911;
  wire [7:0] n9912;
  wire [7:0] n9913;
  wire [15:0] n9914;
  wire n9915;
  wire n9916;
  wire n9917;
  wire n9918;
  wire n9921;
  wire n9922;
  wire n9924;
  wire n9925;
  wire n9926;
  wire n9927;
  wire n9928;
  wire [31:0] n9929;
  wire [31:0] n9930;
  wire [31:0] n9931;
  wire [30:0] n9932;
  wire [31:0] n9933;
  wire [31:0] n9934;
  wire [30:0] n9935;
  wire [7:0] n9936;
  wire n9939;
  wire [7:0] n9940;
  wire n9942;
  wire n9944;
  wire [31:0] n9945;
  wire [31:0] n9946;
  wire [31:0] n9947;
  wire [7:0] n9948;
  wire n9950;
  wire [1:0] n9951;
  reg n9953;
  reg [7:0] n9955;
  reg n9957;
  reg n9959;
  wire [31:0] n9960;
  reg [31:0] n9962;
  wire [31:0] n9963;
  reg [31:0] n9965;
  reg [31:0] n9967;
  reg [7:0] n9969;
  reg n9972;
  reg [31:0] n9974;
  reg [31:0] n9976;
  reg [2:0] n9978;
  reg n9981;
  reg n9984;
  reg n9986;
  reg [4:0] n9988;
  reg [2:0] n9990;
  reg n9992;
  reg [3:0] n9994;
  reg [3:0] n9996;
  reg [3:0] n9998;
  reg n10000;
  reg n10002;
  reg [31:0] n10004;
  reg [7:0] n10006;
  reg n10008;
  reg n10010;
  reg n10012;
  reg [3:0] n10014;
  reg n10016;
  reg n10018;
  reg n10020;
  reg n10022;
  reg n10024;
  reg n10026;
  reg n10028;
  reg n10030;
  reg [25:0] n10032;
  reg [1:0] n10034;
  reg n10036;
  reg n10038;
  reg n10040;
  reg [11:0] n10042;
  reg n10044;
  reg n10046;
  reg n10048;
  reg n10050;
  reg n10052;
  reg [7:0] n10054;
  reg [7:0] n10056;
  reg [7:0] n10058;
  reg [15:0] n10060;
  reg n10062;
  reg n10064;
  reg n10066;
  reg n10068;
  wire n10072;
  wire [31:0] n10073;
  wire [7:0] n10074;
  wire n10076;
  wire n10077;
  wire [575:0] n10078;
  wire [575:0] n10079;
  wire [31:0] n10080;
  wire [31:0] n10081;
  wire [31:0] n10082;
  wire [31:0] n10083;
  wire [31:0] n10084;
  wire [31:0] n10085;
  wire [31:0] n10086;
  wire [31:0] n10087;
  wire [31:0] n10088;
  wire [31:0] n10089;
  wire n10090;
  wire n10091;
  wire n10092;
  wire n10093;
  wire n10094;
  wire n10095;
  wire n10096;
  wire n10097;
  wire n10098;
  wire n10099;
  wire n10100;
  wire n10101;
  wire n10102;
  wire n10103;
  wire n10104;
  wire n10105;
  wire n10106;
  wire n10107;
  wire n10108;
  wire n10109;
  wire [3:0] n10110;
  wire [7:0] n10111;
  wire [4:0] n10112;
  wire [4:0] n10113;
  wire n10114;
  wire n10115;
  wire n10116;
  wire n10117;
  wire [31:0] n10118;
  wire n10119;
  wire [31:0] n10120;
  wire [31:0] n10121;
  wire [1:0] n10122;
  wire n10124;
  wire [31:0] n10125;
  wire [31:0] n10126;
  wire [2:0] n10127;
  wire n10128;
  wire [2:0] n10129;
  wire n10130;
  wire n10131;
  wire [4:0] n10132;
  wire [2:0] n10133;
  wire n10134;
  wire [3:0] n10135;
  wire [3:0] n10136;
  wire [3:0] n10137;
  wire n10138;
  wire n10139;
  wire [31:0] n10140;
  wire [7:0] n10141;
  wire n10142;
  wire n10143;
  wire n10144;
  wire [3:0] n10145;
  wire n10146;
  wire n10147;
  wire n10148;
  wire n10149;
  wire n10150;
  wire n10151;
  wire n10152;
  wire n10153;
  wire [25:0] n10154;
  wire [1:0] n10155;
  wire n10156;
  wire n10157;
  wire n10158;
  wire [11:0] n10159;
  wire n10160;
  wire n10161;
  wire n10162;
  wire n10163;
  wire n10164;
  wire [7:0] n10165;
  wire [7:0] n10166;
  wire [7:0] n10167;
  wire [15:0] n10168;
  wire n10169;
  wire n10170;
  wire n10171;
  wire n10172;
  wire [31:0] n10173;
  wire n10174;
  wire [1:0] n10175;
  wire n10178;
  wire [31:0] n10180;
  wire [7:0] n10181;
  wire n10183;
  wire n10185;
  wire [575:0] n10186;
  wire [575:0] n10187;
  wire [31:0] n10188;
  wire [31:0] n10189;
  wire [31:0] n10190;
  wire [31:0] n10191;
  wire [31:0] n10192;
  wire [31:0] n10193;
  wire [31:0] n10194;
  wire [31:0] n10195;
  wire [31:0] n10196;
  wire [31:0] n10197;
  wire [31:0] n10198;
  wire [31:0] n10199;
  wire [31:0] n10200;
  wire [31:0] n10201;
  wire [31:0] n10202;
  wire [31:0] n10203;
  wire [31:0] n10204;
  wire [31:0] n10205;
  wire [31:0] n10206;
  wire [31:0] n10207;
  wire [31:0] n10208;
  wire [31:0] n10209;
  wire [31:0] n10210;
  wire [31:0] n10211;
  wire [31:0] n10212;
  wire [31:0] n10213;
  wire [31:0] n10214;
  wire [31:0] n10215;
  wire [31:0] n10216;
  wire [31:0] n10217;
  wire [3:0] n10218;
  wire [7:0] n10219;
  wire [4:0] n10220;
  wire [4:0] n10221;
  wire n10223;
  wire n10225;
  wire n10227;
  wire n10229;
  wire [31:0] n10230;
  wire n10232;
  wire [31:0] n10233;
  wire [31:0] n10234;
  wire [1:0] n10236;
  wire n10238;
  wire [31:0] n10240;
  wire [31:0] n10241;
  wire [2:0] n10242;
  wire n10243;
  wire [2:0] n10244;
  wire n10245;
  wire n10247;
  wire [4:0] n10248;
  wire [2:0] n10249;
  wire n10250;
  wire [3:0] n10251;
  wire [3:0] n10252;
  wire [3:0] n10253;
  wire n10254;
  wire n10255;
  wire [31:0] n10256;
  wire [7:0] n10257;
  wire n10258;
  wire n10259;
  wire n10260;
  wire [3:0] n10261;
  wire n10262;
  wire n10263;
  wire n10264;
  wire n10265;
  wire n10266;
  wire n10267;
  wire n10268;
  wire n10269;
  wire [25:0] n10270;
  wire [1:0] n10271;
  wire n10272;
  wire n10273;
  wire n10274;
  wire [11:0] n10275;
  wire n10276;
  wire n10277;
  wire n10278;
  wire n10279;
  wire n10280;
  wire [7:0] n10281;
  wire [7:0] n10282;
  wire [7:0] n10283;
  wire [15:0] n10284;
  wire n10285;
  wire n10286;
  wire n10287;
  wire n10288;
  wire [31:0] n10289;
  wire n10290;
  wire [1:0] n10291;
  wire [3:0] n10397_decode_functions;
  wire [27:0] n10418;
  wire n10419;
  wire [3:0] n10422;
  wire n10424;
  wire [3:0] n10427;
  wire n10429;
  wire [31:0] n10430;
  wire [31:0] n10432;
  wire [3:0] n10433;
  wire [3:0] n10434;
  wire n10435;
  wire [31:0] n10436;
  wire [31:0] n10438;
  wire [3:0] n10439;
  wire [3:0] n10440;
  wire n10441;
  wire [31:0] n10442;
  wire [31:0] n10444;
  wire [3:0] n10445;
  wire [3:0] n10446;
  wire n10447;
  wire [31:0] n10448;
  wire [31:0] n10450;
  wire [3:0] n10451;
  wire [3:0] n10452;
  wire n10453;
  wire [31:0] n10454;
  wire [31:0] n10456;
  wire [3:0] n10457;
  wire [3:0] n10458;
  wire n10459;
  wire [31:0] n10460;
  wire [31:0] n10462;
  wire [3:0] n10463;
  wire [3:0] n10464;
  wire n10465;
  wire [31:0] n10466;
  wire [31:0] n10468;
  wire [3:0] n10469;
  wire [3:0] n10470;
  wire n10471;
  wire [31:0] n10472;
  wire [31:0] n10474;
  wire [3:0] n10475;
  wire [3:0] n10476;
  wire n10477;
  wire [31:0] n10478;
  wire [31:0] n10480;
  wire [3:0] n10481;
  wire [3:0] n10482;
  wire n10483;
  wire [31:0] n10484;
  wire [31:0] n10486;
  wire [3:0] n10487;
  wire [3:0] n10488;
  wire n10489;
  wire [31:0] n10490;
  wire [31:0] n10492;
  wire [3:0] n10493;
  wire [3:0] n10494;
  wire n10495;
  wire [31:0] n10496;
  wire [31:0] n10498;
  wire [3:0] n10499;
  wire [3:0] n10500;
  wire n10501;
  wire [31:0] n10502;
  wire [31:0] n10504;
  wire [3:0] n10505;
  wire [3:0] n10506;
  wire n10507;
  wire [31:0] n10508;
  wire [31:0] n10510;
  wire [3:0] n10511;
  wire [3:0] n10512;
  wire n10513;
  wire [3:0] n10514;
  wire [2:0] n10515;
  wire [3:0] n10516;
  wire [3:0] n10517;
  wire [30:0] n10518;
  wire [16:0] n10519;
  wire n10521;
  wire [3:0] n10524;
  wire n10526;
  wire n10528;
  wire n10530;
  wire [3:0] n10533;
  wire [3:0] n10535;
  wire n10537;
  wire n10538;
  wire [3:0] n10541;
  wire n10543;
  wire n10545;
  wire n10546;
  wire n10548;
  wire n10549;
  wire [2:0] n10550;
  reg [3:0] n10552;
  wire n10554;
  wire n10556;
  wire n10558;
  wire n10560;
  wire n10561;
  wire n10563;
  wire n10565;
  wire n10567;
  wire [5:0] n10568;
  reg [3:0] n10574;
  wire [2:0] n10575;
  wire [30:0] n10576;
  wire [1:0] n10577;
  wire n10579;
  wire n10581;
  wire n10582;
  wire [3:0] n10585;
  wire [2:0] n10587;
  wire [3:0] n10589;
  wire [2:0] n10590;
  wire [3:0] n10592;
  wire n10593;
  wire [2:0] n10594;
  wire [11:0] n10596;
  wire [2:0] n10598;
  wire [3:0] n10600;
  wire [11:0] n10601;
  wire [11:0] n10602;
  wire [2:0] n10608;
  wire [3:0] n10610;
  wire [4:0] n10611;
  wire [1:0] n10612;
  wire [2:0] n10614;
  wire [3:0] n10616;
  wire [27:0] n10617;
  wire [27:0] n10618;
  wire [27:0] n10619;
  wire n10621;
  wire [1:0] n10624;
  wire n10627;
  wire n10630;
  wire n10633;
  wire n10636;
  wire [3:0] n10637;
  wire [3:0] n10638;
  reg [3:0] n10639;
  wire [2:0] n10641;
  wire [3:0] n10643;
  wire [2:0] n10644;
  wire [3:0] n10646;
  wire [7:0] n10647;
  wire [11:0] n10649;
  wire n10651;
  wire [2:0] n10652;
  wire [30:0] n10653;
  wire [2:0] n10657;
  wire [3:0] n10659;
  wire [2:0] n10660;
  wire [3:0] n10662;
  wire [2:0] n10663;
  wire [11:0] n10665;
  wire [3:0] n10666;
  wire n10669;
  wire n10672;
  wire [2:0] n10674;
  wire [3:0] n10676;
  wire [7:0] n10678;
  wire [8:0] n10680;
  wire [2:0] n10681;
  wire [11:0] n10682;
  wire n10684;
  wire [2:0] n10686;
  wire [3:0] n10688;
  wire [7:0] n10690;
  wire [8:0] n10692;
  wire [2:0] n10693;
  wire [11:0] n10694;
  wire n10696;
  wire [2:0] n10698;
  wire [3:0] n10700;
  wire [7:0] n10702;
  wire [8:0] n10704;
  wire [2:0] n10705;
  wire [11:0] n10706;
  wire n10708;
  wire n10711;
  wire n10714;
  wire [2:0] n10716;
  wire [3:0] n10718;
  wire [7:0] n10720;
  wire [8:0] n10722;
  wire [2:0] n10723;
  wire [11:0] n10724;
  wire n10726;
  wire n10729;
  localparam [11:0] n10732 = 12'b000000000000;
  wire [2:0] n10733;
  wire [3:0] n10735;
  wire n10737;
  wire n10740;
  wire n10743;
  wire n10746;
  localparam [7:0] n10747 = 8'b00000001;
  wire [2:0] n10749;
  wire [3:0] n10751;
  wire n10753;
  wire n10756;
  wire n10759;
  wire [15:0] n10760;
  reg [3:0] n10763;
  wire [3:0] n10765;
  wire [3:0] n10766;
  wire [3:0] n10767;
  wire [3:0] n10768;
  wire [3:0] n10769;
  wire [3:0] n10770;
  reg [3:0] n10771;
  wire [3:0] n10772;
  wire [3:0] n10773;
  wire [3:0] n10774;
  wire [3:0] n10775;
  wire [3:0] n10776;
  wire [3:0] n10777;
  reg [3:0] n10778;
  wire [3:0] n10779;
  wire [3:0] n10780;
  wire [3:0] n10781;
  wire [3:0] n10782;
  wire [3:0] n10783;
  wire [3:0] n10784;
  reg [3:0] n10785;
  reg [3:0] n10786;
  wire n10787;
  reg n10788;
  wire [3:0] n10789;
  wire [3:0] n10790;
  reg [3:0] n10791;
  wire n10792;
  reg n10793;
  wire [1:0] n10794;
  reg [1:0] n10795;
  wire n10799;
  wire [2:0] n10803;
  wire [3:0] n10805;
  wire [2:0] n10806;
  wire [3:0] n10808;
  wire [2:0] n10809;
  wire [11:0] n10811;
  wire [3:0] n10812;
  wire n10816;
  wire n10821;
  wire n10827;
  wire n10832;
  wire n10838;
  wire n10845;
  wire n10848;
  wire n10852;
  wire n10857;
  wire n10863;
  wire n10865;
  wire n10868;
  wire [11:0] n10869;
  reg [3:0] n10873;
  wire n10875;
  reg n10876;
  wire n10877;
  reg n10878;
  wire n10879;
  reg n10880;
  reg n10881;
  wire [3:0] n10882;
  reg [3:0] n10883;
  wire [7:0] n10884;
  wire [2:0] n10885;
  wire [2:0] n10886;
  wire [2:0] n10887;
  wire n10889;
  wire n10896;
  localparam [3:0] n10897 = 4'b1111;
  wire [2:0] n10898;
  wire [3:0] n10900;
  wire [7:0] n10901;
  wire [9:0] n10903;
  wire [11:0] n10905;
  wire n10907;
  wire n10909;
  wire n10910;
  wire n10911;
  wire n10912;
  wire n10917;
  wire n10919;
  wire [2:0] n10920;
  wire [3:0] n10922;
  wire [2:0] n10923;
  wire [3:0] n10925;
  wire [2:0] n10927;
  wire [3:0] n10929;
  wire [2:0] n10935;
  wire [3:0] n10937;
  wire [2:0] n10938;
  wire [3:0] n10940;
  wire [2:0] n10944;
  wire [3:0] n10946;
  wire [1:0] n10947;
  wire n10952;
  wire n10957;
  wire n10962;
  wire n10967;
  wire [3:0] n10968;
  wire n10969;
  reg n10970;
  wire n10971;
  reg n10972;
  wire n10973;
  reg n10974;
  wire [3:0] n10977;
  wire [27:0] n10978;
  wire [27:0] n10979;
  wire [27:0] n10980;
  wire n10982;
  wire n10984;
  wire n10985;
  wire n10987;
  wire n10988;
  wire n10990;
  wire n10991;
  wire [3:0] n10992;
  reg n10995;
  reg [3:0] n10997;
  wire [2:0] n10998;
  wire [2:0] n10999;
  wire [2:0] n11000;
  wire [2:0] n11001;
  reg [2:0] n11002;
  wire n11003;
  wire n11004;
  wire n11005;
  wire n11006;
  reg n11007;
  wire [3:0] n11008;
  wire [3:0] n11009;
  wire [3:0] n11010;
  wire [3:0] n11011;
  reg [3:0] n11012;
  wire [3:0] n11013;
  wire [3:0] n11014;
  wire [3:0] n11015;
  wire [3:0] n11016;
  reg [3:0] n11017;
  wire [2:0] n11018;
  wire [2:0] n11019;
  wire [2:0] n11020;
  wire [2:0] n11021;
  reg [2:0] n11022;
  wire n11023;
  wire n11024;
  wire n11025;
  wire n11026;
  reg n11027;
  wire [2:0] n11028;
  wire [2:0] n11029;
  wire [2:0] n11030;
  wire [2:0] n11031;
  reg [2:0] n11032;
  wire n11033;
  wire n11034;
  wire n11035;
  wire n11036;
  reg n11037;
  wire n11038;
  wire n11039;
  reg n11040;
  wire n11041;
  wire n11042;
  wire n11043;
  wire n11044;
  reg n11045;
  wire n11046;
  wire n11047;
  wire n11048;
  wire n11049;
  reg n11050;
  wire n11051;
  wire n11052;
  wire n11053;
  wire n11054;
  reg n11055;
  wire n11056;
  wire n11057;
  wire n11058;
  wire n11059;
  reg n11060;
  wire n11061;
  wire n11062;
  reg n11063;
  wire [1:0] n11064;
  wire [1:0] n11065;
  reg [1:0] n11066;
  wire n11068;
  wire n11073;
  wire n11075;
  wire [2:0] n11076;
  wire [3:0] n11078;
  wire [2:0] n11079;
  wire [3:0] n11081;
  wire n11082;
  wire [4:0] n11083;
  wire [11:0] n11085;
  wire [4:0] n11086;
  wire [9:0] n11088;
  wire [11:0] n11090;
  wire [11:0] n11091;
  wire n11093;
  wire n11094;
  wire n11095;
  wire n11101;
  wire [2:0] n11102;
  wire [3:0] n11104;
  wire [2:0] n11105;
  wire [3:0] n11107;
  wire [1:0] n11108;
  wire [3:0] n11110;
  wire [2:0] n11115;
  wire [3:0] n11117;
  wire n11124;
  wire [2:0] n11126;
  wire [3:0] n11128;
  wire [7:0] n11129;
  wire [9:0] n11131;
  wire [11:0] n11133;
  wire [3:0] n11136;
  wire [27:0] n11137;
  wire [27:0] n11138;
  wire [27:0] n11139;
  wire n11141;
  wire n11142;
  wire n11143;
  wire n11148;
  wire n11153;
  wire [3:0] n11154;
  wire [2:0] n11155;
  wire [3:0] n11157;
  wire [7:0] n11158;
  wire [11:0] n11160;
  wire n11161;
  wire n11162;
  wire n11165;
  wire [3:0] n11168;
  wire [6:0] n11172;
  wire [11:0] n11174;
  wire n11178;
  wire [7:0] n11179;
  wire [15:0] n11181;
  wire n11183;
  wire n11184;
  wire n11187;
  wire n11188;
  wire n11189;
  wire n11190;
  wire [3:0] n11193;
  wire [1:0] n11195;
  wire [1:0] n11196;
  wire [1:0] n11197;
  wire [13:0] n11198;
  wire n11199;
  wire n11200;
  wire n11201;
  wire [3:0] n11202;
  wire [3:0] n11205;
  wire [27:0] n11206;
  wire [27:0] n11207;
  wire [27:0] n11208;
  wire n11210;
  wire [3:0] n11211;
  wire [3:0] n11213;
  wire [27:0] n11214;
  wire [27:0] n11215;
  wire n11217;
  wire n11218;
  wire n11219;
  wire n11225;
  wire [2:0] n11226;
  wire [3:0] n11228;
  wire [7:0] n11229;
  wire [15:0] n11231;
  wire [3:0] n11232;
  wire n11234;
  wire [7:0] n11237;
  wire [23:0] n11238;
  wire [3:0] n11239;
  wire [3:0] n11241;
  wire [3:0] n11244;
  wire [27:0] n11245;
  wire [27:0] n11246;
  wire [3:0] n11248;
  wire [3:0] n11250;
  wire [3:0] n11252;
  wire [27:0] n11253;
  wire [27:0] n11254;
  wire n11256;
  wire n11257;
  wire n11258;
  wire [10:0] n11261;
  wire [23:0] n11262;
  wire [3:0] n11265;
  wire [27:0] n11266;
  wire [27:0] n11267;
  wire n11269;
  wire [7:0] n11270;
  reg [3:0] n11272;
  reg n11275;
  reg [3:0] n11276;
  reg [3:0] n11280;
  wire [2:0] n11281;
  wire [2:0] n11282;
  wire [2:0] n11283;
  wire [2:0] n11284;
  wire [2:0] n11285;
  wire [2:0] n11286;
  wire [2:0] n11287;
  wire [2:0] n11288;
  reg [2:0] n11289;
  wire n11290;
  wire n11291;
  wire n11292;
  wire n11293;
  wire n11294;
  wire n11295;
  wire n11296;
  wire n11297;
  reg n11298;
  wire [3:0] n11299;
  wire [3:0] n11300;
  wire [3:0] n11301;
  wire [3:0] n11302;
  wire [3:0] n11303;
  wire [3:0] n11304;
  wire [3:0] n11305;
  wire [3:0] n11306;
  reg [3:0] n11307;
  wire [3:0] n11308;
  wire [3:0] n11309;
  wire [3:0] n11310;
  wire [3:0] n11311;
  wire [3:0] n11312;
  wire [3:0] n11313;
  wire [3:0] n11314;
  wire [3:0] n11315;
  reg [3:0] n11316;
  wire [2:0] n11317;
  wire [2:0] n11318;
  wire [2:0] n11319;
  wire [2:0] n11320;
  wire [2:0] n11321;
  wire [2:0] n11322;
  wire [2:0] n11323;
  wire [2:0] n11324;
  reg [2:0] n11325;
  wire n11326;
  wire n11327;
  wire n11328;
  wire n11329;
  wire n11330;
  wire n11331;
  wire n11332;
  wire n11333;
  reg n11334;
  wire [2:0] n11335;
  wire [2:0] n11336;
  wire [2:0] n11337;
  wire [2:0] n11338;
  wire [2:0] n11339;
  wire [2:0] n11340;
  wire [2:0] n11341;
  wire [2:0] n11342;
  reg [2:0] n11343;
  wire n11344;
  wire n11345;
  wire n11346;
  wire n11347;
  wire n11348;
  wire n11349;
  wire n11350;
  wire n11351;
  reg n11352;
  wire n11353;
  wire n11354;
  wire n11355;
  wire n11356;
  wire n11357;
  wire n11358;
  reg n11359;
  wire n11360;
  wire n11361;
  wire n11362;
  wire n11363;
  wire n11364;
  wire n11365;
  wire n11366;
  reg n11367;
  wire n11368;
  wire n11369;
  wire n11370;
  wire n11371;
  wire n11372;
  wire n11373;
  wire n11374;
  reg n11375;
  wire n11376;
  wire n11377;
  wire n11378;
  wire n11379;
  wire n11380;
  wire n11381;
  wire n11382;
  reg n11383;
  wire n11384;
  wire n11385;
  wire n11386;
  wire n11387;
  wire n11388;
  wire n11389;
  wire n11390;
  reg n11391;
  wire n11392;
  wire n11393;
  wire n11394;
  wire n11395;
  wire n11396;
  wire n11397;
  reg n11398;
  wire [1:0] n11399;
  wire [1:0] n11400;
  wire [1:0] n11401;
  wire [1:0] n11402;
  wire [1:0] n11403;
  wire [1:0] n11404;
  reg [1:0] n11405;
  wire [3:0] n11406;
  wire n11408;
  wire [3:0] n11413;
  wire [3:0] n11414;
  wire [27:0] n11415;
  wire [27:0] n11416;
  wire n11417;
  wire n11418;
  wire [3:0] n11419;
  wire [3:0] n11420;
  wire [3:0] n11421;
  wire [11:0] n11422;
  wire [3:0] n11423;
  wire [7:0] n11424;
  wire [3:0] n11425;
  wire [4:0] n11427;
  wire [7:0] n11428;
  wire [31:0] n11430;
  wire n11432;
  wire [30:0] n11433;
  wire [31:0] n11434;
  wire [31:0] n11436;
  wire [4:0] n11437;
  wire n11441;
  wire n11445;
  wire [30:0] n11447;
  wire [4:0] n11449;
  wire n11451;
  wire n11452;
  wire n11454;
  wire n11455;
  wire n11457;
  wire n11458;
  wire n11459;
  wire [5:0] n11460;
  wire n11462;
  wire [4:0] n11465;
  wire n11467;
  wire n11469;
  wire n11471;
  wire n11473;
  wire n11475;
  wire n11477;
  wire n11479;
  wire n11481;
  wire n11483;
  wire n11485;
  wire n11487;
  wire n11489;
  wire n11491;
  wire n11493;
  wire n11495;
  wire n11497;
  wire [15:0] n11498;
  reg [4:0] n11515;
  reg n11532;
  reg n11550;
  wire n11552;
  wire n11553;
  wire n11555;
  wire n11557;
  wire n11558;
  wire n11560;
  wire n11563;
  wire n11564;
  wire n11567;
  wire n11569;
  wire [4:0] n11570;
  wire n11571;
  wire n11572;
  wire n11574;
  wire n11575;
  wire n11577;
  wire n11579;
  wire n11581;
  wire [3:0] n11582;
  wire [3:0] n11583;
  wire [3:0] n11584;
  wire n11585;
  wire [3:0] n11586;
  wire n11587;
  wire n11588;
  wire n11590;
  wire n11593;
  wire n11596;
  wire n11598;
  wire n11599;
  wire n11600;
  wire [23:0] n11601;
  wire [24:0] n11602;
  wire [25:0] n11604;
  wire [23:0] n11605;
  wire [25:0] n11607;
  wire [25:0] n11608;
  wire n11610;
  wire n11612;
  wire n11613;
  wire [4:0] n11616;
  wire n11617;
  wire n11618;
  wire n11619;
  wire n11620;
  wire n11621;
  wire n11622;
  wire n11623;
  wire n11624;
  wire n11625;
  wire n11627;
  wire n11629;
  wire n11630;
  wire [2:0] n11633;
  wire [1:0] n11636;
  wire n11638;
  wire n11640;
  wire n11641;
  wire [1:0] n11642;
  wire n11644;
  wire n11646;
  wire n11648;
  wire [2:0] n11649;
  reg [2:0] n11653;
  reg [1:0] n11657;
  wire [3:0] n11658;
  wire [7:0] n11660;
  wire [3:0] n11661;
  wire [11:0] n11662;
  wire n11664;
  wire n11667;
  wire n11669;
  wire n11670;
  wire [2:0] n11673;
  wire [1:0] n11676;
  wire [4:0] n11678;
  wire [2:0] n11679;
  wire [1:0] n11680;
  wire n11682;
  wire n11685;
  wire [4:0] n11686;
  wire [2:0] n11687;
  wire [1:0] n11688;
  wire n11689;
  wire [11:0] n11691;
  wire n11693;
  wire n11695;
  wire [4:0] n11696;
  wire [2:0] n11697;
  wire [1:0] n11698;
  wire n11699;
  wire [11:0] n11700;
  wire n11703;
  wire n11705;
  wire n11708;
  wire n11711;
  wire n11713;
  wire n11714;
  wire n11716;
  wire n11717;
  wire n11719;
  wire n11720;
  wire n11721;
  wire [4:0] n11724;
  wire n11726;
  wire n11727;
  wire n11728;
  wire [4:0] n11730;
  wire n11733;
  wire n11734;
  wire n11736;
  wire [15:0] n11737;
  wire n11739;
  wire n11741;
  wire n11742;
  wire [14:0] n11743;
  wire n11746;
  wire n11747;
  wire n11748;
  wire n11749;
  wire n11750;
  wire n11751;
  wire n11752;
  wire n11753;
  wire n11754;
  wire n11757;
  wire n11758;
  wire n11759;
  wire n11760;
  wire n11763;
  wire n11765;
  wire n11768;
  wire n11770;
  wire n11771;
  wire [15:0] n11772;
  wire n11774;
  wire n11775;
  wire n11776;
  wire [7:0] n11779;
  wire [31:0] n11781;
  wire [31:0] n11782;
  wire [31:0] n11783;
  wire [31:0] n11785;
  wire [7:0] n11786;
  wire n11787;
  wire n11788;
  wire [31:0] n11789;
  wire [31:0] n11790;
  wire [31:0] n11791;
  wire [31:0] n11793;
  wire [31:0] n11795;
  wire [7:0] n11796;
  wire [31:0] n11797;
  wire [31:0] n11798;
  wire [31:0] n11799;
  wire [31:0] n11801;
  wire [7:0] n11802;
  wire [7:0] n11803;
  wire [31:0] n11804;
  wire [31:0] n11805;
  wire [31:0] n11806;
  wire [31:0] n11808;
  wire [7:0] n11809;
  wire [7:0] n11810;
  wire [7:0] n11812;
  wire [7:0] n11813;
  wire n11814;
  wire [7:0] n11817;
  wire [7:0] n11818;
  wire [7:0] n11821;
  wire [7:0] n11823;
  wire n11824;
  wire [31:0] n11825;
  wire [31:0] n11826;
  wire [31:0] n11827;
  wire [31:0] n11829;
  wire [7:0] n11830;
  wire [15:0] n11831;
  wire n11833;
  wire [7:0] n11835;
  wire n11836;
  wire [7:0] n11837;
  wire n11839;
  wire n11841;
  wire n11842;
  wire n11843;
  wire [10:0] n11844;
  wire [19:0] n11845;
  wire [31:0] n11847;
  wire [10:0] n11848;
  wire [31:0] n11850;
  wire [4:0] n11853;
  wire [3:0] n11855;
  wire [3:0] n11857;
  wire n11860;
  wire [31:0] n11861;
  wire n11864;
  wire n11866;
  wire n11868;
  wire [7:0] n11869;
  reg [4:0] n11875;
  reg [2:0] n11877;
  reg [3:0] n11881;
  reg [3:0] n11883;
  reg [3:0] n11885;
  reg n11888;
  reg n11892;
  reg [31:0] n11895;
  reg n11897;
  reg n11899;
  reg n11902;
  reg [3:0] n11905;
  reg n11907;
  reg n11909;
  reg n11911;
  reg n11913;
  reg n11916;
  reg n11921;
  reg n11925;
  reg n11928;
  reg [25:0] n11930;
  reg [1:0] n11932;
  reg n11934;
  reg n11936;
  reg n11939;
  reg [11:0] n11942;
  reg n11945;
  reg n11949;
  reg n11953;
  reg n11956;
  reg n11958;
  reg [7:0] n11960;
  reg [7:0] n11962;
  reg [7:0] n11964;
  wire [14:0] n11965;
  reg [14:0] n11967;
  wire n11968;
  reg n11970;
  reg n11972;
  reg n11974;
  reg n11977;
  reg n11981;
  wire [15:0] n12028;
  wire n12056;
  wire [1:0] n12057;
  wire [4:0] n12064;
  wire [1:0] n12065;
  wire [4:0] n12071;
  wire [1:0] n12072;
  wire [4:0] n12079;
  wire n12080;
  wire [4:0] n12087;
  wire [1:0] n12088;
  wire [4:0] n12094;
  wire n12095;
  wire [4:0] n12101;
  wire [1:0] n12102;
  wire [4:0] n12108;
  wire n12109;
  wire [4:0] n12116;
  wire [1:0] n12117;
  wire [4:0] n12123;
  wire n12124;
  wire [4:0] n12130;
  wire [1:0] n12131;
  wire [4:0] n12137;
  wire n12138;
  wire [4:0] n12145;
  wire [1:0] n12146;
  wire [4:0] n12152;
  wire n12153;
  wire [4:0] n12159;
  wire n12160;
  wire [34:0] n12161;
  wire [34:0] n12162;
  wire [34:0] n12163;
  wire [34:0] n12164;
  wire [34:0] n12165;
  wire [34:0] n12166;
  wire n12167;
  wire [4:0] n12168;
  wire [31:0] n12169;
  wire [4:0] n12170;
  wire [31:0] n12171;
  wire [31:0] n12172;
  wire [31:0] n12174;
  wire [4:0] n12175;
  wire [4:0] n12176;
  wire [31:0] n12177;
  wire [4:0] n12178;
  wire [31:0] n12179;
  wire [31:0] n12180;
  wire [31:0] n12182;
  wire [4:0] n12183;
  wire [4:0] n12184;
  wire [31:0] n12185;
  wire [4:0] n12186;
  wire [31:0] n12187;
  wire [31:0] n12188;
  wire [31:0] n12190;
  wire [4:0] n12191;
  wire [4:0] n12192;
  wire [31:0] n12193;
  wire [4:0] n12194;
  wire [31:0] n12195;
  wire [31:0] n12196;
  wire [31:0] n12198;
  wire [4:0] n12199;
  wire [4:0] n12200;
  wire [31:0] n12201;
  wire [4:0] n12202;
  wire [31:0] n12203;
  wire [31:0] n12204;
  wire [31:0] n12206;
  wire [4:0] n12207;
  wire [4:0] n12208;
  wire [31:0] n12209;
  wire [4:0] n12210;
  wire [31:0] n12211;
  wire [31:0] n12212;
  wire [31:0] n12214;
  wire [4:0] n12215;
  wire [4:0] n12216;
  wire [31:0] n12217;
  wire [4:0] n12218;
  wire [31:0] n12219;
  wire [31:0] n12220;
  wire [31:0] n12222;
  wire [4:0] n12223;
  wire [4:0] n12224;
  wire [31:0] n12225;
  wire [4:0] n12226;
  wire [31:0] n12227;
  wire [31:0] n12228;
  wire [31:0] n12230;
  wire [4:0] n12231;
  wire [4:0] n12232;
  wire [31:0] n12233;
  wire [4:0] n12234;
  wire [31:0] n12235;
  wire [31:0] n12236;
  wire [31:0] n12238;
  wire [4:0] n12239;
  wire [4:0] n12240;
  wire [31:0] n12241;
  wire [4:0] n12242;
  wire [31:0] n12243;
  wire [31:0] n12244;
  wire [31:0] n12246;
  wire [4:0] n12247;
  wire [4:0] n12248;
  wire [31:0] n12249;
  wire [4:0] n12250;
  wire [31:0] n12251;
  wire [31:0] n12252;
  wire [31:0] n12254;
  wire [4:0] n12255;
  wire [4:0] n12256;
  wire [31:0] n12257;
  wire [4:0] n12258;
  wire [31:0] n12259;
  wire [31:0] n12260;
  wire [31:0] n12262;
  wire [4:0] n12263;
  wire [4:0] n12264;
  wire [31:0] n12265;
  wire [4:0] n12266;
  wire [31:0] n12267;
  wire [31:0] n12268;
  wire [31:0] n12270;
  wire [4:0] n12271;
  wire [4:0] n12272;
  wire [31:0] n12273;
  wire [4:0] n12274;
  wire [31:0] n12275;
  wire [31:0] n12276;
  wire [31:0] n12278;
  wire [4:0] n12279;
  wire [34:0] n12280;
  wire [34:0] n12281;
  wire [34:0] n12282;
  wire [34:0] n12283;
  wire [34:0] n12284;
  wire [34:0] n12285;
  wire [4:0] n12287;
  wire [4:0] n12288;
  wire [34:0] n12290;
  wire [39:0] n12292;
  wire [39:0] n12293;
  wire [4:0] n12295;
  wire [4:0] n12296;
  wire [34:0] n12298;
  wire [39:0] n12300;
  wire [39:0] n12301;
  wire [4:0] n12303;
  wire [4:0] n12304;
  wire [34:0] n12306;
  wire [39:0] n12308;
  wire [39:0] n12309;
  wire [4:0] n12311;
  wire [4:0] n12312;
  wire [34:0] n12314;
  wire [39:0] n12316;
  wire [39:0] n12317;
  wire n12319;
  wire [3:0] n12320;
  wire [3:0] n12323;
  wire [31:0] n12326;
  wire [31:0] n12328;
  wire [6:0] n12329;
  wire n12330;
  wire [31:0] n12331;
  wire [31:0] n12332;
  wire [31:0] n12333;
  wire [31:0] n12334;
  wire n12335;
  wire [31:0] n12336;
  wire [31:0] n12337;
  wire [31:0] n12338;
  wire [6:0] n12339;
  wire [6:0] n12340;
  wire [6:0] n12341;
  wire [31:0] n12342;
  wire [31:0] n12343;
  wire [31:0] n12344;
  wire n12346;
  wire [31:0] n12347;
  wire [31:0] n12348;
  wire [31:0] n12349;
  wire [6:0] n12350;
  wire [6:0] n12352;
  wire [6:0] n12353;
  wire [3:0] n12354;
  wire n12356;
  wire n12357;
  wire [6:0] n12359;
  wire [79:0] n12360;
  wire [79:0] n12362;
  wire [79:0] n12364;
  wire [79:0] n12366;
  wire [3:0] n12373;
  wire [3:0] n12376;
  wire [3:0] n12379;
  wire [3:0] n12382;
  wire [3:0] n12385;
  wire [3:0] n12388;
  wire [3:0] n12391;
  wire [3:0] n12394;
  wire [3:0] n12397;
  wire [3:0] n12400;
  wire [3:0] n12403;
  wire [3:0] n12406;
  wire [3:0] n12409;
  wire [3:0] n12412;
  wire [3:0] n12415;
  wire [3:0] n12418;
  wire [3:0] n12421;
  wire [3:0] n12424;
  wire [3:0] n12427;
  wire [3:0] n12430;
  wire [3:0] n12433;
  wire [3:0] n12436;
  wire [31:0] n12441;
  wire [31:0] n12442;
  wire n12443;
  wire [31:0] n12444;
  wire [31:0] n12445;
  wire [31:0] n12446;
  wire [4:0] n12447;
  wire [4:0] n12449;
  wire [31:0] n12450;
  wire [31:0] n12451;
  wire n12452;
  wire [31:0] n12453;
  wire [31:0] n12454;
  wire [31:0] n12455;
  wire [4:0] n12456;
  wire [4:0] n12458;
  wire [31:0] n12459;
  wire [31:0] n12460;
  wire n12461;
  wire [31:0] n12462;
  wire [31:0] n12463;
  wire [31:0] n12464;
  wire [4:0] n12465;
  wire [4:0] n12467;
  wire [31:0] n12468;
  wire [31:0] n12469;
  wire n12470;
  wire [31:0] n12471;
  wire [31:0] n12472;
  wire [31:0] n12473;
  wire [4:0] n12474;
  wire [4:0] n12476;
  wire [4:0] n12477;
  wire [4:0] n12478;
  wire [4:0] n12479;
  wire [4:0] n12480;
  wire n12489;
  wire n12490;
  wire n12491;
  wire n12492;
  wire [30:0] n12493;
  wire [31:0] n12495;
  wire [29:0] n12496;
  wire [31:0] n12498;
  wire [31:0] n12499;
  wire [31:0] n12500;
  wire n12503;
  wire [31:0] n12505;
  wire [31:0] n12507;
  wire [31:0] n12509;
  wire [31:0] n12510;
  wire [31:0] n12511;
  wire [4:0] n12512;
  wire [31:0] n12513;
  wire [31:0] n12515;
  wire [31:0] n12517;
  wire [31:0] n12518;
  wire [31:0] n12519;
  wire [4:0] n12520;
  wire [4:0] n12521;
  wire n12524;
  wire [4:0] n12527;
  wire n12530;
  wire n12533;
  wire [31:0] n12536;
  wire n12538;
  wire n12541;
  wire n12543;
  wire n12545;
  wire [3:0] n12547;
  wire [3:0] n12548;
  wire n12550;
  wire [31:0] n12552;
  wire n12554;
  wire [31:0] n12555;
  wire [3:0] n12557;
  wire n12560;
  wire n12563;
  wire n12567;
  wire n12571;
  wire [2:0] n12575;
  wire [2:0] n12577;
  wire n12580;
  wire [2:0] n12581;
  wire n12583;
  wire [4:0] n12585;
  wire [4:0] n12587;
  wire n12591;
  wire n12592;
  wire [29:0] n12593;
  wire n12594;
  wire [4:0] n12596;
  wire [4:0] n12598;
  wire [4:0] n12602;
  wire [4:0] n12604;
  wire [31:0] n12607;
  wire [31:0] n12608;
  wire [3:0] n12609;
  wire [4:0] n12611;
  wire [4:0] n12613;
  wire n12616;
  wire n12618;
  wire n12620;
  wire [2:0] n12623;
  wire [2:0] n12625;
  wire [1:0] n12627;
  wire n12628;
  wire n12630;
  wire [31:0] n12631;
  wire [4:0] n12633;
  wire n12636;
  wire [4:0] n12639;
  wire n12640;
  wire n12642;
  wire [31:0] n12643;
  wire n12645;
  wire [31:0] n12646;
  wire [31:0] n12648;
  wire [1:0] n12649;
  wire [2:0] n12652;
  wire [2:0] n12653;
  wire [31:0] n12654;
  wire n12655;
  wire [1:0] n12656;
  wire n12658;
  wire n12660;
  wire [31:0] n12661;
  wire n12663;
  wire [31:0] n12664;
  wire n12666;
  wire [31:0] n12667;
  wire n12669;
  wire [31:0] n12670;
  wire [31:0] n12671;
  wire n12673;
  wire n12675;
  wire [31:0] n12676;
  wire n12678;
  wire [32:0] n12680;
  wire [32:0] n12682;
  wire [32:0] n12683;
  wire n12685;
  wire [31:0] n12686;
  wire n12688;
  wire [32:0] n12690;
  wire [32:0] n12692;
  wire [32:0] n12693;
  wire [32:0] n12695;
  wire [32:0] n12697;
  wire [32:0] n12699;
  wire [32:0] n12700;
  wire [32:0] n12701;
  wire n12703;
  wire [31:0] n12704;
  wire [31:0] n12705;
  wire [31:0] n12707;
  wire [31:0] n12708;
  wire n12710;
  wire [9:0] n12711;
  reg [31:0] n12712;
  reg [32:0] n12713;
  wire n12715;
  wire n12717;
  wire [31:0] n12718;
  wire [31:0] n12720;
  wire [4:0] n12721;
  wire [4:0] n12722;
  wire n12725;
  wire [4:0] n12727;
  wire [4:0] n12728;
  wire n12730;
  wire [4:0] n12732;
  wire n12734;
  wire [3:0] n12735;
  wire n12736;
  wire [2:0] n12739;
  wire n12741;
  wire n12744;
  wire n12745;
  wire n12747;
  wire n12749;
  wire n12751;
  wire n12753;
  wire n12755;
  wire n12757;
  wire [31:0] n12758;
  wire n12760;
  wire n12763;
  wire n12764;
  wire n12765;
  wire n12766;
  wire n12767;
  wire n12768;
  wire n12769;
  wire n12770;
  wire n12771;
  wire n12772;
  wire n12775;
  wire n12777;
  wire n12779;
  wire n12780;
  wire n12781;
  wire n12782;
  wire n12783;
  wire n12784;
  wire n12785;
  wire n12786;
  wire n12787;
  wire n12790;
  wire n12791;
  wire n12794;
  wire n12796;
  wire n12797;
  wire n12798;
  wire n12799;
  wire n12800;
  wire n12801;
  wire n12802;
  wire n12803;
  wire n12806;
  wire n12807;
  wire n12810;
  wire n12812;
  wire [31:0] n12814;
  wire n12815;
  wire n12818;
  wire n12820;
  wire n12821;
  wire n12823;
  wire [8:0] n12824;
  reg n12825;
  reg n12826;
  reg n12827;
  reg n12828;
  wire n12829;
  wire n12830;
  wire n12831;
  wire n12832;
  wire n12834;
  wire n12836;
  wire n12837;
  wire [31:0] n12838;
  wire [31:0] n12839;
  wire n12841;
  wire [3:0] n12842;
  wire n12843;
  wire n12845;
  wire n12847;
  wire [3:0] n12848;
  wire n12850;
  wire n12851;
  wire n12853;
  wire [3:0] n12854;
  wire n12856;
  wire n12857;
  wire n12858;
  wire n12860;
  wire n12861;
  wire [3:0] n12862;
  wire n12863;
  wire n12864;
  wire n12865;
  wire n12866;
  wire n12867;
  wire n12868;
  wire n12869;
  wire n12870;
  wire n12871;
  wire n12872;
  wire n12873;
  wire n12874;
  wire n12875;
  wire n12876;
  wire [3:0] n12877;
  wire n12879;
  wire [6:0] n12880;
  reg n12882;
  reg n12884;
  reg n12886;
  reg n12888;
  reg n12890;
  reg n12892;
  reg n12894;
  reg [3:0] n12896;
  reg [3:0] n12898;
  reg [4:0] n12900;
  reg n12903;
  reg n12906;
  reg [4:0] n12909;
  reg [4:0] n12912;
  reg n12915;
  reg [31:0] n12917;
  reg [3:0] n12919;
  reg n12921;
  reg n12923;
  reg n12926;
  reg [2:0] n12931;
  wire n12932;
  wire n12933;
  wire n12934;
  reg n12936;
  wire n12937;
  wire n12938;
  wire n12939;
  reg n12941;
  wire [29:0] n12942;
  wire [29:0] n12943;
  wire [29:0] n12944;
  reg [29:0] n12946;
  reg [31:0] n12948;
  reg [31:0] n12950;
  reg [32:0] n12952;
  reg n12954;
  reg n12957;
  reg [31:0] n12959;
  reg [7:0] n12961;
  reg [1:0] n12963;
  wire n12965;
  wire n12967;
  wire n12968;
  wire n12970;
  wire n12971;
  wire n12973;
  wire n12974;
  wire n12976;
  wire n12977;
  wire n12979;
  wire n12980;
  wire n12982;
  wire n12983;
  wire n12985;
  wire n12986;
  wire n12988;
  wire n12989;
  wire n12991;
  wire n12992;
  wire [4:0] n12994;
  wire [4:0] n12996;
  wire [4:0] n13000;
  wire [4:0] n13002;
  wire [4:0] n13006;
  wire [4:0] n13008;
  wire [4:0] n13012;
  wire [4:0] n13014;
  wire [4:0] n13018;
  wire n13021;
  wire [4:0] n13024;
  wire n13025;
  wire n13027;
  wire [4:0] n13029;
  wire [2:0] n13031;
  wire [31:0] n13032;
  wire [31:0] n13033;
  wire [31:0] n13034;
  wire [31:0] n13035;
  wire [1:0] n13037;
  wire n13039;
  wire n13040;
  wire n13041;
  wire n13042;
  wire [63:0] n13043;
  wire [63:0] n13044;
  wire [63:0] n13045;
  wire [63:0] n13046;
  wire [63:0] n13047;
  wire [63:0] n13048;
  wire [63:0] n13049;
  wire [31:0] n13050;
  wire n13052;
  wire [31:0] n13053;
  wire [31:0] n13055;
  wire [1:0] n13056;
  wire [2:0] n13059;
  wire [2:0] n13061;
  wire [2:0] n13062;
  wire [1:0] n13063;
  wire [31:0] n13064;
  wire n13066;
  wire [23:0] n13067;
  wire n13069;
  wire [23:0] n13070;
  wire n13072;
  wire n13073;
  wire [15:0] n13074;
  wire n13076;
  wire [15:0] n13077;
  wire n13079;
  wire n13080;
  wire [7:0] n13081;
  wire n13083;
  wire [7:0] n13084;
  wire n13086;
  wire n13087;
  wire [4:0] n13090;
  wire [4:0] n13093;
  wire [4:0] n13095;
  wire [4:0] n13097;
  wire [4:0] n13099;
  wire [4:0] n13102;
  wire [4:0] n13104;
  wire n13107;
  wire [4:0] n13109;
  wire [31:0] n13110;
  wire n13112;
  wire n13113;
  wire [4:0] n13115;
  wire n13117;
  wire [4:0] n13119;
  wire n13121;
  wire [63:0] n13122;
  wire [63:0] n13123;
  wire [63:0] n13124;
  wire [2:0] n13127;
  wire [2:0] n13129;
  wire n13131;
  wire [63:0] n13133;
  wire [63:0] n13134;
  wire [2:0] n13137;
  wire n13139;
  wire n13141;
  wire n13144;
  wire n13145;
  wire [31:0] n13146;
  wire n13148;
  wire n13151;
  wire n13152;
  wire n13153;
  wire n13154;
  wire n13156;
  wire [31:0] n13157;
  wire [31:0] n13158;
  wire [31:0] n13160;
  wire [4:0] n13161;
  wire [31:0] n13162;
  wire [31:0] n13164;
  wire [4:0] n13165;
  wire [4:0] n13166;
  wire [4:0] n13167;
  wire [4:0] n13168;
  wire n13171;
  wire [4:0] n13173;
  wire n13175;
  wire [3:0] n13176;
  wire [2:0] n13179;
  wire n13181;
  wire [31:0] n13182;
  wire [31:0] n13183;
  wire [31:0] n13185;
  wire [4:0] n13186;
  wire [31:0] n13187;
  wire [31:0] n13189;
  wire [4:0] n13190;
  wire [4:0] n13191;
  wire [4:0] n13192;
  wire n13194;
  wire [6:0] n13195;
  reg n13197;
  reg n13199;
  reg [4:0] n13201;
  reg n13204;
  reg n13208;
  reg [4:0] n13211;
  reg [4:0] n13214;
  reg n13217;
  reg [31:0] n13219;
  reg [3:0] n13221;
  reg n13225;
  reg [2:0] n13229;
  reg [31:0] n13231;
  reg [31:0] n13233;
  reg [31:0] n13235;
  reg [31:0] n13237;
  reg [63:0] n13239;
  reg [1:0] n13241;
  wire n13243;
  wire [31:0] n13244;
  wire [31:0] n13245;
  wire [31:0] n13246;
  wire [31:0] n13247;
  wire [31:0] n13249;
  wire [4:0] n13250;
  wire [4:0] n13251;
  wire n13254;
  wire [4:0] n13256;
  wire n13258;
  wire [31:0] n13259;
  wire [3:0] n13260;
  wire n13262;
  wire n13264;
  wire [4:0] n13266;
  wire [4:0] n13268;
  wire [31:0] n13271;
  wire [31:0] n13272;
  wire [1:0] n13275;
  wire [1:0] n13276;
  wire [31:0] n13277;
  wire [31:0] n13278;
  wire n13280;
  wire n13282;
  wire n13283;
  wire [7:0] n13284;
  wire [7:0] n13285;
  wire [7:0] n13286;
  wire n13287;
  wire [7:0] n13288;
  wire [7:0] n13289;
  wire [7:0] n13290;
  wire n13291;
  wire [7:0] n13292;
  wire [7:0] n13293;
  wire [7:0] n13294;
  wire n13295;
  wire [7:0] n13296;
  wire [7:0] n13297;
  wire [7:0] n13298;
  wire [31:0] n13299;
  wire [31:0] n13300;
  wire [31:0] n13301;
  wire [31:0] n13303;
  wire [4:0] n13304;
  wire n13306;
  wire n13309;
  wire n13310;
  wire [7:0] n13311;
  wire [7:0] n13312;
  wire [7:0] n13313;
  wire n13314;
  wire [7:0] n13315;
  wire [7:0] n13316;
  wire [7:0] n13317;
  wire n13318;
  wire [7:0] n13319;
  wire [7:0] n13320;
  wire [7:0] n13321;
  wire [23:0] n13322;
  wire [23:0] n13323;
  wire [23:0] n13324;
  wire [7:0] n13325;
  wire n13326;
  wire [7:0] n13327;
  wire [7:0] n13328;
  wire [31:0] n13329;
  wire [3:0] n13330;
  wire n13331;
  wire n13333;
  wire n13335;
  wire [31:0] n13336;
  wire [3:0] n13337;
  wire n13339;
  wire n13340;
  wire n13342;
  wire [31:0] n13343;
  wire [3:0] n13344;
  wire n13346;
  wire n13347;
  wire n13348;
  wire n13350;
  wire [31:0] n13351;
  wire [3:0] n13352;
  wire [31:0] n13353;
  wire n13354;
  wire [31:0] n13355;
  wire n13356;
  wire [31:0] n13357;
  wire n13358;
  wire [31:0] n13359;
  wire n13360;
  wire [31:0] n13361;
  wire n13362;
  wire [31:0] n13363;
  wire n13364;
  wire [31:0] n13365;
  wire n13366;
  wire [31:0] n13367;
  wire n13368;
  wire n13369;
  wire [31:0] n13370;
  wire [31:0] n13372;
  wire [4:0] n13373;
  wire n13375;
  wire [31:0] n13376;
  wire [4:0] n13377;
  wire n13380;
  wire [4:0] n13382;
  wire n13384;
  wire [2:0] n13385;
  reg n13387;
  reg n13389;
  reg n13391;
  reg n13393;
  reg n13395;
  reg n13397;
  reg n13399;
  reg [3:0] n13401;
  reg [3:0] n13403;
  reg n13405;
  reg [31:0] n13407;
  reg [4:0] n13409;
  reg n13413;
  reg [4:0] n13416;
  reg n13420;
  reg n13424;
  reg n13426;
  reg [1:0] n13430;
  reg [31:0] n13432;
  reg [31:0] n13434;
  wire n13442;
  wire [31:0] n13443;
  wire [3:0] n13444;
  wire n13446;
  wire [4:0] n13448;
  wire [4:0] n13450;
  wire [31:0] n13453;
  wire [30:0] n13454;
  wire [31:0] n13455;
  wire [31:0] n13456;
  wire [31:0] n13457;
  wire [30:0] n13458;
  wire [31:0] n13459;
  wire [31:0] n13460;
  wire n13461;
  wire n13462;
  wire [30:0] n13463;
  wire [31:0] n13465;
  wire [29:0] n13466;
  wire [31:0] n13468;
  wire [31:0] n13469;
  wire [30:0] n13470;
  wire [31:0] n13472;
  wire [29:0] n13473;
  wire [31:0] n13475;
  wire [31:0] n13476;
  wire n13477;
  wire [31:0] n13478;
  wire n13479;
  wire [31:0] n13480;
  wire n13482;
  wire n13483;
  wire n13484;
  wire n13485;
  wire n13488;
  wire [4:0] n13490;
  wire [4:0] n13492;
  wire n13496;
  wire [4:0] n13498;
  wire [4:0] n13500;
  wire [31:0] n13503;
  wire [31:0] n13504;
  wire [4:0] n13506;
  wire [4:0] n13508;
  wire n13512;
  wire n13514;
  wire n13515;
  wire [29:0] n13516;
  wire n13517;
  wire [4:0] n13519;
  wire [4:0] n13521;
  wire [4:0] n13525;
  wire [4:0] n13527;
  wire [31:0] n13531;
  wire [31:0] n13532;
  wire [31:0] n13533;
  wire [3:0] n13534;
  wire [4:0] n13536;
  wire [4:0] n13538;
  wire n13543;
  wire [2:0] n13546;
  wire [31:0] n13547;
  wire n13549;
  wire n13550;
  wire [7:0] n13551;
  wire [2:0] n13552;
  wire [31:0] n13553;
  wire [31:0] n13554;
  wire [31:0] n13555;
  wire n13557;
  wire n13559;
  wire n13561;
  wire [1:0] n13563;
  wire [2:0] n13566;
  wire n13567;
  wire [4:0] n13569;
  wire n13572;
  wire [4:0] n13575;
  wire n13577;
  wire [31:0] n13578;
  wire n13580;
  wire [31:0] n13581;
  wire [31:0] n13583;
  wire [1:0] n13584;
  wire [1:0] n13585;
  wire [2:0] n13587;
  wire [31:0] n13588;
  wire n13590;
  wire [31:0] n13591;
  wire [31:0] n13592;
  wire [31:0] n13593;
  wire [31:0] n13594;
  wire n13596;
  wire n13597;
  wire n13598;
  wire n13600;
  wire n13601;
  wire [29:0] n13602;
  wire n13603;
  wire n13605;
  wire n13606;
  wire n13607;
  wire n13610;
  wire n13611;
  wire n13612;
  wire n13613;
  wire [31:0] n13614;
  wire [31:0] n13616;
  wire [31:0] n13617;
  wire [31:0] n13618;
  wire [4:0] n13619;
  wire [31:0] n13620;
  wire [31:0] n13622;
  wire [31:0] n13623;
  wire [31:0] n13624;
  wire [31:0] n13625;
  wire [31:0] n13626;
  wire [31:0] n13627;
  wire [31:0] n13629;
  wire [31:0] n13630;
  wire [4:0] n13631;
  wire n13632;
  wire n13633;
  wire n13635;
  wire [31:0] n13636;
  wire [31:0] n13638;
  wire [4:0] n13639;
  wire [31:0] n13640;
  wire [31:0] n13642;
  wire [31:0] n13643;
  wire [31:0] n13644;
  wire [31:0] n13645;
  wire [31:0] n13647;
  wire [31:0] n13648;
  wire [4:0] n13649;
  wire n13651;
  wire n13653;
  wire n13654;
  wire [31:0] n13655;
  wire [31:0] n13657;
  wire [4:0] n13658;
  wire [31:0] n13659;
  wire [31:0] n13661;
  wire [31:0] n13662;
  wire [31:0] n13663;
  wire [31:0] n13664;
  wire [31:0] n13666;
  wire [31:0] n13667;
  wire [4:0] n13668;
  wire n13670;
  wire [1:0] n13671;
  reg [4:0] n13672;
  reg [4:0] n13674;
  wire [31:0] n13675;
  wire [31:0] n13677;
  wire [4:0] n13678;
  wire [31:0] n13679;
  wire [31:0] n13681;
  wire [31:0] n13682;
  wire [31:0] n13683;
  wire [31:0] n13684;
  wire [31:0] n13686;
  wire [31:0] n13687;
  wire [4:0] n13688;
  wire n13690;
  wire n13692;
  wire n13693;
  wire [31:0] n13694;
  wire [31:0] n13696;
  wire [4:0] n13697;
  wire [31:0] n13698;
  wire [31:0] n13700;
  wire [31:0] n13701;
  wire [31:0] n13702;
  wire [31:0] n13703;
  wire [31:0] n13705;
  wire [31:0] n13706;
  wire [4:0] n13707;
  wire n13709;
  wire [1:0] n13710;
  reg [4:0] n13711;
  reg [4:0] n13713;
  wire [4:0] n13714;
  wire [4:0] n13715;
  wire [4:0] n13716;
  wire n13719;
  wire n13720;
  wire [4:0] n13722;
  wire [4:0] n13723;
  wire n13725;
  wire n13726;
  wire [4:0] n13727;
  wire [4:0] n13728;
  wire n13730;
  wire n13731;
  wire [4:0] n13733;
  wire n13735;
  wire [31:0] n13736;
  wire [31:0] n13737;
  wire n13738;
  wire n13741;
  wire [1:0] n13742;
  wire [2:0] n13744;
  wire n13746;
  wire n13748;
  wire [7:0] n13749;
  wire [31:0] n13751;
  wire n13753;
  wire n13755;
  wire n13757;
  wire [7:0] n13758;
  wire [31:0] n13759;
  wire n13761;
  wire n13762;
  wire n13763;
  wire [15:0] n13764;
  wire [31:0] n13765;
  wire [7:0] n13766;
  wire [31:0] n13767;
  wire [31:0] n13768;
  wire n13770;
  wire [4:0] n13771;
  reg [31:0] n13773;
  wire [31:0] n13774;
  wire [3:0] n13775;
  wire n13777;
  wire n13778;
  wire [31:0] n13779;
  wire [31:0] n13780;
  wire [31:0] n13781;
  wire [31:0] n13782;
  wire n13783;
  wire n13784;
  wire n13786;
  wire [2:0] n13789;
  wire [4:0] n13790;
  wire n13793;
  wire [4:0] n13795;
  wire n13796;
  wire [2:0] n13798;
  wire n13800;
  wire n13801;
  wire n13803;
  wire n13805;
  wire n13806;
  wire [4:0] n13807;
  wire n13809;
  wire [4:0] n13810;
  wire n13811;
  wire n13812;
  wire n13813;
  wire [4:0] n13814;
  wire n13816;
  wire [4:0] n13818;
  wire n13819;
  wire n13821;
  wire n13822;
  wire n13823;
  wire n13824;
  wire [2:0] n13825;
  wire n13826;
  wire n13827;
  wire n13829;
  wire n13831;
  wire [6:0] n13832;
  reg [31:0] n13834;
  reg [4:0] n13836;
  reg n13839;
  reg n13842;
  reg n13844;
  reg [4:0] n13847;
  reg [4:0] n13850;
  reg n13853;
  reg n13855;
  reg [31:0] n13857;
  reg [3:0] n13859;
  reg n13862;
  reg n13865;
  reg [31:0] n13867;
  reg [7:0] n13869;
  reg [1:0] n13871;
  reg [31:0] n13873;
  reg n13875;
  reg n13878;
  reg [1:0] n13880;
  reg [2:0] n13884;
  reg [31:0] n13886;
  reg [31:0] n13888;
  reg n13890;
  wire n13892;
  wire n13894;
  wire n13895;
  wire [4:0] n13897;
  wire [4:0] n13899;
  wire [30:0] n13902;
  wire [31:0] n13903;
  wire [31:0] n13904;
  wire [31:0] n13905;
  wire [30:0] n13906;
  wire [31:0] n13907;
  wire [4:0] n13909;
  wire [4:0] n13911;
  wire [30:0] n13914;
  wire [31:0] n13915;
  wire [31:0] n13916;
  wire [31:0] n13917;
  wire [30:0] n13918;
  wire [31:0] n13919;
  wire [4:0] n13921;
  wire [4:0] n13923;
  wire [30:0] n13926;
  wire [31:0] n13927;
  wire [31:0] n13928;
  wire [31:0] n13929;
  wire [30:0] n13930;
  wire [31:0] n13931;
  wire [31:0] n13932;
  wire n13934;
  wire [2:0] n13936;
  wire [3:0] n13938;
  wire [31:0] n13939;
  wire [31:0] n13940;
  wire [15:0] n13941;
  wire [31:0] n13942;
  wire n13944;
  wire n13945;
  wire [3:0] n13948;
  wire n13950;
  wire [3:0] n13952;
  wire n13953;
  wire [3:0] n13955;
  wire n13956;
  wire [3:0] n13958;
  wire n13959;
  wire [3:0] n13961;
  wire n13962;
  wire [3:0] n13964;
  wire n13965;
  wire [3:0] n13967;
  wire n13968;
  wire [3:0] n13970;
  wire n13971;
  wire [3:0] n13973;
  wire n13974;
  wire [3:0] n13976;
  wire n13977;
  wire [3:0] n13979;
  wire n13980;
  wire [3:0] n13982;
  wire n13983;
  wire [3:0] n13985;
  wire n13986;
  wire [3:0] n13988;
  wire n13989;
  wire [3:0] n13991;
  wire n13992;
  wire [14:0] n13993;
  wire [15:0] n13995;
  wire n13997;
  wire [2:0] n14000;
  wire [31:0] n14001;
  wire [15:0] n14002;
  wire [31:0] n14003;
  wire [31:0] n14004;
  wire [31:0] n14005;
  wire [3:0] n14006;
  wire [2:0] n14007;
  wire [3:0] n14008;
  wire [15:0] n14009;
  wire n14011;
  wire [31:0] n14013;
  wire [31:0] n14014;
  wire [31:0] n14015;
  wire [31:0] n14016;
  wire n14017;
  wire n14018;
  wire n14020;
  wire n14021;
  wire [31:0] n14022;
  wire [31:0] n14024;
  wire [4:0] n14025;
  wire [4:0] n14026;
  wire n14029;
  wire [4:0] n14031;
  wire [4:0] n14032;
  wire n14034;
  wire [4:0] n14036;
  wire n14038;
  wire [2:0] n14041;
  wire [4:0] n14042;
  wire n14044;
  wire [4:0] n14046;
  wire n14047;
  wire [31:0] n14048;
  wire [2:0] n14050;
  wire [4:0] n14051;
  wire n14053;
  wire [4:0] n14055;
  wire n14056;
  wire n14057;
  wire [2:0] n14058;
  wire n14060;
  wire n14061;
  wire n14063;
  wire n14064;
  wire n14066;
  wire n14068;
  wire n14070;
  wire n14072;
  wire n14074;
  wire n14076;
  wire n14078;
  wire [6:0] n14079;
  reg [31:0] n14081;
  wire [31:0] n14082;
  wire n14084;
  wire n14085;
  wire [30:0] n14086;
  wire [31:0] n14087;
  wire [31:0] n14088;
  wire n14089;
  wire n14090;
  wire [4:0] n14091;
  wire [4:0] n14093;
  wire [31:0] n14096;
  wire [31:0] n14097;
  wire [31:0] n14098;
  wire n14100;
  wire n14101;
  wire n14102;
  wire [29:0] n14103;
  wire [31:0] n14105;
  wire [1:0] n14106;
  wire n14107;
  wire [31:0] n14108;
  wire [31:0] n14110;
  wire [4:0] n14111;
  wire [31:0] n14112;
  wire [31:0] n14114;
  wire [31:0] n14115;
  wire [31:0] n14116;
  wire [31:0] n14117;
  wire [31:0] n14119;
  wire [31:0] n14120;
  wire [4:0] n14121;
  wire [31:0] n14122;
  wire [31:0] n14124;
  wire [4:0] n14125;
  wire [31:0] n14126;
  wire [31:0] n14128;
  wire [31:0] n14129;
  wire [31:0] n14130;
  wire [31:0] n14131;
  wire [31:0] n14133;
  wire [31:0] n14134;
  wire [4:0] n14135;
  wire [4:0] n14136;
  wire [4:0] n14137;
  wire [31:0] n14138;
  wire [1:0] n14140;
  wire [4:0] n14141;
  wire n14144;
  wire n14145;
  wire [4:0] n14147;
  wire n14149;
  wire [31:0] n14150;
  wire n14152;
  wire n14155;
  wire [1:0] n14157;
  wire n14159;
  wire [2:0] n14161;
  wire n14163;
  wire [31:0] n14165;
  wire [31:0] n14166;
  wire n14168;
  wire [31:0] n14169;
  wire [31:0] n14171;
  wire [3:0] n14172;
  wire [3:0] n14173;
  wire n14175;
  wire [31:0] n14176;
  wire [2:0] n14178;
  wire n14179;
  wire n14181;
  wire n14182;
  wire n14183;
  wire [29:0] n14184;
  wire [31:0] n14186;
  wire [1:0] n14187;
  wire n14188;
  wire [31:0] n14189;
  wire [31:0] n14191;
  wire [4:0] n14192;
  wire [31:0] n14193;
  wire [31:0] n14195;
  wire [31:0] n14196;
  wire [31:0] n14197;
  wire [31:0] n14198;
  wire [31:0] n14200;
  wire [31:0] n14201;
  wire [4:0] n14202;
  wire [31:0] n14203;
  wire [31:0] n14205;
  wire [4:0] n14206;
  wire [31:0] n14207;
  wire [31:0] n14209;
  wire [31:0] n14210;
  wire [31:0] n14211;
  wire [31:0] n14212;
  wire [31:0] n14214;
  wire [31:0] n14215;
  wire [4:0] n14216;
  wire [4:0] n14217;
  wire [4:0] n14218;
  wire [1:0] n14220;
  wire [4:0] n14221;
  wire n14224;
  wire n14225;
  wire [4:0] n14227;
  wire n14229;
  wire [31:0] n14230;
  wire n14232;
  wire n14235;
  wire [1:0] n14237;
  wire n14239;
  wire [2:0] n14241;
  wire n14243;
  wire [31:0] n14245;
  wire [31:0] n14246;
  wire n14248;
  wire [31:0] n14249;
  wire [31:0] n14251;
  wire [3:0] n14252;
  wire [3:0] n14253;
  wire n14255;
  wire n14256;
  wire n14258;
  wire n14259;
  wire n14261;
  wire n14264;
  wire [31:0] n14266;
  wire n14268;
  wire n14270;
  wire [31:0] n14271;
  wire n14273;
  wire n14275;
  wire [31:0] n14276;
  wire [3:0] n14277;
  wire n14278;
  wire n14280;
  wire [31:0] n14281;
  wire [2:0] n14283;
  wire n14284;
  wire n14285;
  wire n14287;
  wire n14288;
  wire n14289;
  wire n14291;
  wire n14292;
  wire [31:0] n14293;
  wire [31:0] n14295;
  wire [4:0] n14296;
  wire [4:0] n14297;
  wire n14300;
  wire [4:0] n14302;
  wire [4:0] n14303;
  wire n14305;
  wire [4:0] n14307;
  wire n14309;
  wire [2:0] n14312;
  wire n14314;
  wire [3:0] n14315;
  wire n14316;
  wire n14318;
  wire n14320;
  wire [3:0] n14321;
  wire n14323;
  wire n14324;
  wire n14326;
  wire [3:0] n14327;
  wire n14329;
  wire n14330;
  wire n14331;
  wire n14333;
  wire [3:0] n14334;
  wire n14335;
  wire n14336;
  wire n14337;
  wire n14338;
  wire n14339;
  wire n14340;
  wire n14341;
  wire n14342;
  wire [30:0] n14343;
  wire [31:0] n14345;
  wire [29:0] n14346;
  wire [31:0] n14348;
  wire [31:0] n14349;
  wire n14350;
  wire n14351;
  wire [31:0] n14352;
  wire [31:0] n14354;
  wire [4:0] n14355;
  wire n14357;
  wire n14359;
  wire [4:0] n14360;
  wire n14363;
  wire [4:0] n14365;
  wire n14367;
  wire [7:0] n14368;
  reg [31:0] n14370;
  reg [1:0] n14373;
  reg n14375;
  reg n14377;
  reg n14379;
  reg n14381;
  reg n14383;
  reg n14385;
  reg n14387;
  reg [3:0] n14389;
  reg [3:0] n14391;
  reg n14393;
  reg [31:0] n14395;
  reg n14397;
  reg n14400;
  reg [4:0] n14402;
  reg n14405;
  reg n14408;
  reg n14410;
  reg [4:0] n14413;
  reg [4:0] n14416;
  reg n14419;
  reg n14421;
  reg [31:0] n14423;
  reg [3:0] n14425;
  reg n14428;
  reg n14431;
  reg n14433;
  reg n14436;
  reg [31:0] n14438;
  reg n14440;
  reg n14443;
  reg [1:0] n14445;
  reg [31:0] n14447;
  reg n14449;
  reg [2:0] n14452;
  reg [3:0] n14454;
  reg [31:0] n14456;
  reg [31:0] n14458;
  reg [31:0] n14460;
  reg [15:0] n14462;
  reg [31:0] n14464;
  wire n14468;
  wire n14470;
  wire n14471;
  wire [31:0] n14473;
  wire [31:0] n14475;
  wire [31:0] n14476;
  wire n14478;
  wire n14480;
  wire n14482;
  wire n14484;
  wire [3:0] n14486;
  wire [3:0] n14487;
  wire [31:0] n14489;
  wire n14491;
  wire [31:0] n14492;
  wire [3:0] n14494;
  wire n14496;
  wire n14497;
  wire n14499;
  wire n14502;
  wire n14504;
  wire [30:0] n14505;
  wire [31:0] n14507;
  wire [10:0] n14508;
  wire [11:0] n14510;
  wire [31:0] n14511;
  wire [31:0] n14512;
  wire [30:0] n14514;
  wire [31:0] n14515;
  wire n14517;
  wire [31:0] n14518;
  wire [31:0] n14519;
  wire [3:0] n14521;
  wire n14523;
  wire n14525;
  wire [8:0] n14526;
  reg [31:0] n14528;
  reg [1:0] n14531;
  reg n14534;
  reg n14536;
  reg n14538;
  reg n14540;
  reg n14542;
  reg n14544;
  reg n14546;
  reg [3:0] n14548;
  reg [3:0] n14550;
  reg n14552;
  reg [31:0] n14554;
  reg n14556;
  reg n14559;
  reg [4:0] n14562;
  reg n14565;
  reg n14568;
  reg n14570;
  reg [4:0] n14573;
  reg [4:0] n14576;
  reg n14578;
  reg n14580;
  reg [31:0] n14582;
  reg [3:0] n14584;
  reg n14586;
  reg n14589;
  reg n14593;
  reg n14596;
  reg n14598;
  reg n14601;
  reg [2:0] n14604;
  wire n14605;
  reg n14607;
  wire n14608;
  reg n14610;
  wire [29:0] n14611;
  reg [29:0] n14613;
  reg [31:0] n14615;
  reg [31:0] n14617;
  reg [32:0] n14619;
  reg n14621;
  reg [2:0] n14623;
  reg [31:0] n14625;
  reg [31:0] n14627;
  reg [31:0] n14629;
  reg [31:0] n14631;
  reg [63:0] n14633;
  reg [1:0] n14635;
  reg n14638;
  reg [31:0] n14641;
  reg [7:0] n14643;
  reg [1:0] n14645;
  reg [31:0] n14647;
  reg n14649;
  reg n14652;
  reg [1:0] n14655;
  reg [2:0] n14657;
  reg [31:0] n14659;
  reg [31:0] n14661;
  reg n14663;
  reg n14665;
  reg [2:0] n14667;
  reg [3:0] n14669;
  reg [31:0] n14671;
  reg [31:0] n14673;
  reg [31:0] n14675;
  reg [15:0] n14677;
  reg [31:0] n14679;
  reg [1:0] n14681;
  reg [31:0] n14683;
  reg [31:0] n14685;
  wire [31:0] n14696;
  wire [1:0] n14697;
  wire n14698;
  wire n14699;
  wire n14700;
  wire n14701;
  wire n14702;
  wire n14703;
  wire n14704;
  wire [3:0] n14705;
  wire [3:0] n14706;
  wire n14707;
  wire [31:0] n14708;
  wire n14709;
  wire n14710;
  wire [4:0] n14712;
  wire n14714;
  wire n14716;
  wire n14718;
  wire [4:0] n14720;
  wire [4:0] n14722;
  wire n14723;
  wire n14724;
  wire [31:0] n14725;
  wire [3:0] n14726;
  wire n14727;
  wire n14728;
  wire n14729;
  wire n14730;
  wire n14731;
  wire n14732;
  wire n14733;
  wire [2:0] n14734;
  wire [31:0] n14735;
  wire [31:0] n14736;
  wire [31:0] n14737;
  wire [31:0] n14738;
  wire [32:0] n14739;
  wire n14740;
  wire [2:0] n14741;
  wire [31:0] n14742;
  wire [31:0] n14743;
  wire [31:0] n14744;
  wire [31:0] n14745;
  wire [63:0] n14746;
  wire [1:0] n14747;
  wire n14748;
  wire [31:0] n14749;
  wire [7:0] n14750;
  wire [1:0] n14751;
  wire [31:0] n14752;
  wire n14753;
  wire n14754;
  wire [1:0] n14755;
  wire [2:0] n14756;
  wire [31:0] n14757;
  wire [31:0] n14758;
  wire n14759;
  wire n14760;
  wire [2:0] n14761;
  wire [3:0] n14762;
  wire [31:0] n14763;
  wire [31:0] n14764;
  wire [31:0] n14765;
  wire [15:0] n14766;
  wire [31:0] n14767;
  wire [1:0] n14768;
  wire [31:0] n14769;
  wire [31:0] n14770;
  wire [31:0] n14775;
  wire [1:0] n14776;
  wire n14777;
  wire n14778;
  wire n14779;
  wire n14780;
  wire n14781;
  wire n14782;
  wire n14783;
  wire [3:0] n14784;
  wire [3:0] n14785;
  wire n14786;
  wire [31:0] n14787;
  wire n14788;
  wire n14789;
  wire [4:0] n14791;
  wire n14794;
  wire n14797;
  wire n14800;
  wire [4:0] n14803;
  wire [4:0] n14806;
  wire n14808;
  wire n14810;
  wire [31:0] n14811;
  wire [3:0] n14812;
  wire n14813;
  wire n14814;
  wire n14815;
  wire n14816;
  wire n14817;
  wire n14818;
  wire n14819;
  wire [2:0] n14820;
  wire [31:0] n14821;
  wire [31:0] n14822;
  wire [31:0] n14823;
  wire [32:0] n14824;
  wire n14825;
  wire [2:0] n14826;
  wire [31:0] n14827;
  wire [31:0] n14828;
  wire [31:0] n14829;
  wire [31:0] n14830;
  wire [63:0] n14831;
  wire [1:0] n14832;
  wire n14833;
  wire [31:0] n14834;
  wire [7:0] n14835;
  wire [1:0] n14836;
  wire [31:0] n14837;
  wire n14838;
  wire n14839;
  wire [1:0] n14840;
  wire [2:0] n14841;
  wire [31:0] n14842;
  wire [31:0] n14843;
  wire n14844;
  wire n14845;
  wire [2:0] n14846;
  wire [3:0] n14847;
  wire [31:0] n14848;
  wire [31:0] n14849;
  wire [31:0] n14850;
  wire [15:0] n14851;
  wire [31:0] n14852;
  wire [1:0] n14853;
  wire [31:0] n14854;
  wire [31:0] n14855;
  wire n14934;
  wire n14935;
  wire [4:0] n14936;
  wire [7:0] n14938;
  wire [1:0] n14939;
  wire n14941;
  wire [1:0] n14942;
  wire n14944;
  wire n14945;
  wire [4:0] n14946;
  wire n14948;
  wire n14949;
  wire [7:0] n14951;
  wire [1:0] n14952;
  wire n14954;
  wire [4:0] n14955;
  wire n14957;
  wire n14958;
  wire n14961;
  wire n14963;
  wire [31:0] n14965;
  wire [31:0] n14966;
  wire [1:0] n14967;
  wire n14969;
  wire n14971;
  wire n14972;
  wire [4:0] n14973;
  wire [7:0] n14975;
  wire [7:0] n14977;
  wire [7:0] n14978;
  wire [31:0] n14979;
  wire n14981;
  wire [31:0] n14986;
  wire n14988;
  wire [31:0] n14989;
  wire n14991;
  wire n14992;
  wire n14994;
  wire [31:0] n14995;
  wire n14997;
  wire [31:0] n14998;
  wire [31:0] n15000;
  wire [4:0] n15001;
  wire [31:0] n15004;
  wire [31:0] n15005;
  wire n15006;
  wire [31:0] n15007;
  wire n15008;
  wire [31:0] n15010;
  wire [31:0] n15011;
  wire n15013;
  wire [31:0] n15014;
  wire n15016;
  wire n15017;
  wire n15019;
  wire [31:0] n15020;
  wire n15022;
  wire [31:0] n15023;
  wire [31:0] n15025;
  wire [4:0] n15026;
  wire [31:0] n15029;
  wire [31:0] n15030;
  wire n15031;
  wire [31:0] n15032;
  wire n15033;
  wire [31:0] n15035;
  wire [31:0] n15036;
  wire n15038;
  wire n15039;
  wire [31:0] n15041;
  wire [31:0] n15042;
  wire n15044;
  wire [31:0] n15045;
  wire [31:0] n15047;
  wire [4:0] n15048;
  wire [30:0] n15051;
  wire [31:0] n15052;
  wire n15053;
  wire [31:0] n15054;
  wire n15055;
  wire [31:0] n15056;
  wire [31:0] n15057;
  wire n15059;
  wire n15060;
  wire [31:0] n15061;
  wire n15063;
  wire [31:0] n15064;
  wire [31:0] n15066;
  wire [4:0] n15067;
  wire [4:0] n15071;
  wire n15073;
  wire [31:0] n15074;
  wire n15075;
  wire [31:0] n15076;
  wire n15077;
  wire [30:0] n15078;
  wire [31:0] n15079;
  wire [1:0] n15080;
  wire n15082;
  wire n15084;
  wire n15086;
  wire n15088;
  wire [3:0] n15089;
  reg [31:0] n15090;
  reg n15091;
  wire [31:0] n15092;
  wire n15093;
  wire [575:0] n15111;
  wire [11:0] n15112;
  wire [101:0] n15113;
  wire [101:0] n15114;
  wire [101:0] n15115;
  wire [101:0] n15116;
  wire [101:0] n15117;
  wire [101:0] n15118;
  wire [101:0] n15119;
  wire [101:0] n15120;
  wire [101:0] n15121;
  wire [101:0] n15122;
  wire [101:0] n15123;
  wire [101:0] n15124;
  wire [101:0] n15125;
  wire [101:0] n15126;
  wire [101:0] n15127;
  wire [101:0] n15128;
  wire [101:0] n15129;
  wire [101:0] n15130;
  wire [101:0] n15131;
  wire [101:0] n15132;
  wire [101:0] n15133;
  wire [101:0] n15134;
  wire [101:0] n15135;
  wire [101:0] n15136;
  wire [101:0] n15137;
  wire [101:0] n15138;
  wire [101:0] n15139;
  wire [101:0] n15140;
  wire [101:0] n15141;
  wire [101:0] n15142;
  wire [101:0] n15143;
  wire [101:0] n15144;
  wire [101:0] n15145;
  wire [101:0] n15146;
  wire [101:0] n15147;
  wire [101:0] n15148;
  wire [101:0] n15149;
  wire [101:0] n15150;
  wire [101:0] n15151;
  wire [101:0] n15152;
  wire [101:0] n15153;
  wire [101:0] n15154;
  wire [101:0] n15155;
  wire [101:0] n15156;
  wire [101:0] n15157;
  wire [101:0] n15158;
  wire [31:0] n15159;
  reg [31:0] n15160;
  reg [1:0] n15161;
  reg n15162;
  reg n15163;
  reg [31:0] n15164;
  reg [7:0] n15165;
  reg n15166;
  reg n15167;
  reg n15168;
  reg n15169;
  reg n15170;
  reg n15171;
  reg n15172;
  reg n15173;
  reg n15174;
  reg [3:0] n15175;
  reg [3:0] n15176;
  reg [575:0] n15177;
  reg [31:0] n15178;
  reg [31:0] n15179;
  reg [31:0] n15180;
  reg [31:0] n15181;
  reg [31:0] n15182;
  reg [31:0] n15183;
  reg [31:0] n15184;
  reg [31:0] n15185;
  reg [31:0] n15186;
  reg [31:0] n15187;
  reg [31:0] n15188;
  reg [31:0] n15189;
  reg [31:0] n15190;
  reg [31:0] n15191;
  reg [31:0] n15192;
  reg [31:0] n15193;
  reg [31:0] n15194;
  reg [31:0] n15195;
  reg [31:0] n15196;
  reg [31:0] n15197;
  reg [31:0] n15198;
  reg [31:0] n15199;
  reg [31:0] n15200;
  reg [31:0] n15201;
  reg [31:0] n15202;
  reg [31:0] n15203;
  reg [31:0] n15204;
  reg [31:0] n15205;
  reg [31:0] n15206;
  reg [31:0] n15207;
  reg n15208;
  reg [31:0] n15209;
  reg n15210;
  reg n15211;
  reg [3:0] n15212;
  reg [7:0] n15213;
  reg [4:0] n15214;
  reg [4:0] n15215;
  reg [4:0] n15216;
  reg [79:0] n15217;
  reg [79:0] n15218;
  reg [79:0] n15219;
  reg [79:0] n15220;
  reg n15221;
  reg n15222;
  reg n15223;
  reg n15224;
  reg n15225;
  reg [6:0] n15226;
  reg [6:0] n15227;
  reg [4:0] n15228;
  reg [4:0] n15229;
  reg n15230;
  reg n15231;
  reg n15232;
  reg n15233;
  reg [31:0] n15234;
  reg n15235;
  reg [31:0] n15236;
  reg [31:0] n15237;
  reg [3:0] n15238;
  reg [1:0] n15239;
  reg n15240;
  reg n15241;
  reg n15242;
  reg [31:0] n15243;
  reg [31:0] n15244;
  reg [2:0] n15245;
  reg n15246;
  reg [2:0] n15247;
  reg n15248;
  reg [31:0] n15249;
  reg [3:0] n15250;
  reg n15251;
  reg n15252;
  reg n15253;
  reg n15254;
  reg n15255;
  reg n15256;
  reg n15257;
  reg n15258;
  reg [4:0] n15259;
  reg [2:0] n15260;
  reg n15261;
  reg [3:0] n15262;
  reg [3:0] n15263;
  reg [3:0] n15264;
  reg n15265;
  reg n15266;
  reg [31:0] n15267;
  reg [7:0] n15268;
  reg n15269;
  reg n15270;
  reg n15271;
  reg [3:0] n15272;
  reg n15273;
  reg n15274;
  reg n15275;
  reg n15276;
  reg n15277;
  reg n15278;
  reg n15279;
  reg n15280;
  reg [25:0] n15281;
  reg [1:0] n15282;
  reg n15283;
  reg n15284;
  reg n15285;
  reg [11:0] n15286;
  reg n15287;
  reg n15288;
  reg n15289;
  reg n15290;
  reg n15291;
  reg [7:0] n15292;
  reg [7:0] n15293;
  reg [7:0] n15294;
  reg [15:0] n15295;
  reg n15296;
  reg n15297;
  reg n15298;
  reg n15299;
  reg [4:0] n15300;
  reg [2:0] n15301;
  reg n15302;
  reg [3:0] n15303;
  reg [3:0] n15304;
  reg [3:0] n15305;
  reg n15306;
  reg n15307;
  reg [31:0] n15308;
  reg [7:0] n15309;
  reg n15310;
  reg n15311;
  reg n15312;
  reg [3:0] n15313;
  reg n15314;
  reg n15315;
  reg n15316;
  reg n15317;
  reg n15318;
  reg n15319;
  reg n15320;
  reg n15321;
  reg [25:0] n15322;
  reg [1:0] n15323;
  reg n15324;
  reg n15325;
  reg n15326;
  reg [11:0] n15327;
  reg n15328;
  reg n15329;
  reg n15330;
  reg n15331;
  reg n15332;
  reg [7:0] n15333;
  reg [7:0] n15334;
  reg [7:0] n15335;
  reg [15:0] n15336;
  reg n15337;
  reg n15338;
  reg n15339;
  reg n15340;
  reg [2:0] n15341;
  reg [31:0] n15342;
  reg [31:0] n15343;
  reg [31:0] n15344;
  reg [32:0] n15345;
  reg n15346;
  reg [2:0] n15347;
  reg [31:0] n15348;
  reg [31:0] n15349;
  reg [31:0] n15350;
  reg [31:0] n15351;
  reg [63:0] n15352;
  reg [1:0] n15353;
  reg n15354;
  reg [31:0] n15355;
  reg [7:0] n15356;
  reg [31:0] n15357;
  reg n15358;
  reg [1:0] n15359;
  wire [7:0] n15360;
  reg [7:0] n15361;
  wire [31:0] n15362;
  reg [31:0] n15363;
  wire n15364;
  reg n15365;
  reg n15366;
  reg n15367;
  reg n15368;
  reg n15369;
  reg n15370;
  reg [31:0] n15371;
  reg [31:0] n15372;
  reg [31:0] n15373;
  reg [31:0] n15374;
  reg [31:0] n15375;
  reg [31:0] n15376;
  reg n15377;
  reg [1:0] n15378;
  reg [31:0] n15379;
  reg n15380;
  reg n15381;
  reg [1:0] n15382;
  reg [2:0] n15383;
  reg [31:0] n15384;
  reg [31:0] n15385;
  reg n15386;
  reg n15387;
  reg [2:0] n15388;
  reg [3:0] n15389;
  reg [31:0] n15390;
  reg [31:0] n15391;
  reg [31:0] n15392;
  reg [15:0] n15393;
  reg [31:0] n15394;
  reg [1:0] n15395;
  reg [31:0] n15396;
  reg [31:0] n15397;
  reg [3:0] n15398;
  wire [3:0] n15401; // mem_rd
  wire [3:0] n15402; // mem_rd
  wire [3:0] n15405; // mem_rd
  wire [3:0] n15406; // mem_rd
  wire [3:0] n15407; // mem_rd
  wire [3:0] n15408; // mem_rd
  wire [3:0] n15409; // mem_rd
  wire [3:0] n15410; // mem_rd
  wire [3:0] n15413; // mem_rd
  wire [3:0] n15414; // mem_rd
  wire [3:0] n15417; // mem_rd
  wire [3:0] n15418; // mem_rd
  wire [3:0] n15421; // mem_rd
  wire [3:0] n15422; // mem_rd
  wire [4:0] n15423;
  wire [4:0] n15424;
  wire [4:0] n15425;
  wire [4:0] n15426;
  wire [4:0] n15427;
  wire [4:0] n15428;
  wire [4:0] n15429;
  wire [4:0] n15430;
  wire n15431;
  wire n15432;
  wire n15433;
  wire n15434;
  wire n15435;
  wire n15436;
  wire n15437;
  wire n15438;
  wire n15439;
  wire n15440;
  wire n15441;
  wire n15442;
  wire n15443;
  wire n15444;
  wire n15445;
  wire n15446;
  wire n15447;
  wire n15448;
  wire n15449;
  wire n15450;
  wire n15451;
  wire n15452;
  wire n15453;
  wire n15454;
  wire n15455;
  wire n15456;
  wire n15457;
  wire n15458;
  wire n15459;
  wire n15460;
  wire n15461;
  wire n15462;
  wire n15463;
  wire n15464;
  wire n15465;
  wire n15466;
  wire n15467;
  wire n15468;
  wire n15469;
  wire n15470;
  wire n15471;
  wire n15472;
  wire n15473;
  wire n15474;
  wire n15475;
  wire [31:0] n15476;
  wire [31:0] n15477;
  wire [31:0] n15478;
  wire [31:0] n15479;
  wire [31:0] n15480;
  wire [31:0] n15481;
  wire [31:0] n15482;
  wire [31:0] n15483;
  wire [31:0] n15484;
  wire [31:0] n15485;
  wire [31:0] n15486;
  wire [31:0] n15487;
  wire [31:0] n15488;
  wire [31:0] n15489;
  wire [31:0] n15490;
  wire [31:0] n15491;
  wire [31:0] n15492;
  wire [31:0] n15493;
  wire [31:0] n15494;
  wire [31:0] n15495;
  wire [31:0] n15496;
  wire [31:0] n15497;
  wire [31:0] n15498;
  wire [31:0] n15499;
  wire [31:0] n15500;
  wire [31:0] n15501;
  wire [31:0] n15502;
  wire [31:0] n15503;
  wire [31:0] n15504;
  wire [31:0] n15505;
  wire [31:0] n15506;
  wire [31:0] n15507;
  wire [31:0] n15508;
  wire [31:0] n15509;
  wire [31:0] n15510;
  wire [31:0] n15511;
  wire [575:0] n15512;
  wire n15513;
  wire [31:0] n15514;
  wire [4:0] n15516;
  wire [31:0] n15517;
  wire [31:0] n15518;
  wire [31:0] n15520;
  wire n15521;
  wire [4:0] n15522;
  wire [4:0] n15523;
  wire [4:0] n15524;
  wire [4:0] n15525;
  wire [4:0] n15526;
  wire [4:0] n15527;
  wire [4:0] n15528;
  wire [4:0] n15529;
  wire [4:0] n15530;
  wire [4:0] n15531;
  wire [4:0] n15532;
  wire [4:0] n15533;
  wire [1023:0] n15535;
  wire [31:0] n15536;
  wire [1023:0] n15538;
  wire [31:0] n15539;
  wire [1023:0] n15541;
  wire [31:0] n15542;
  wire [1023:0] n15544;
  wire [31:0] n15545;
  wire [7:0] n15546;
  wire [1023:0] n15548;
  wire [31:0] n15549;
  wire [1023:0] n15551;
  wire [31:0] n15552;
  wire [1023:0] n15554;
  wire [31:0] n15555;
  wire [1023:0] n15557;
  wire [31:0] n15558;
  wire [1023:0] n15560;
  wire [31:0] n15561;
  wire [1023:0] n15563;
  wire [31:0] n15564;
  wire [1023:0] n15566;
  wire [31:0] n15567;
  wire [1023:0] n15569;
  wire [31:0] n15570;
  wire [1023:0] n15572;
  wire [31:0] n15573;
  wire [1023:0] n15575;
  wire [31:0] n15576;
  wire [1023:0] n15578;
  wire [31:0] n15579;
  wire [1023:0] n15581;
  wire [31:0] n15582;
  wire [7:0] n15583;
  wire [1023:0] n15585;
  wire [31:0] n15586;
  wire [1023:0] n15588;
  wire [31:0] n15589;
  wire [1023:0] n15591;
  wire [31:0] n15592;
  wire [1023:0] n15594;
  wire [31:0] n15595;
  wire n15596;
  wire n15597;
  wire n15598;
  wire n15599;
  wire [31:0] n15600;
  wire [4:0] n15602;
  wire [31:0] n15603;
  wire [31:0] n15604;
  assign gb_bus_adr = n9013; //(module output)
  assign gb_bus_rnw = n9014; //(module output)
  assign gb_bus_ena = n9016; //(module output)
  assign gb_bus_acc = n9017; //(module output)
  assign gb_bus_dout = n15160; //(module output)
  assign bus_lowbits = n15161; //(module output)
  assign pause_safe = n9011; //(module output)
  assign done = n15162; //(module output)
  assign cpu_bus_idle = n15163; //(module output)
  assign pc_in_bios = n9022; //(module output)
  assign lastread = n15164; //(module output)
  assign jump_out = jump; //(module output)
  assign new_cycles_out = n15165; //(module output)
  assign new_cycles_valid = n15166; //(module output)
  assign debug_cpu_pc = pc; //(module output)
  assign debug_cpu_mixed = n15159; //(module output)
  assign tx_savestate_bus = n15158; // (inout - port)
  assign esc_n8555_o  = rx_savestate_bus; // (inout - read)
  assign thumbmode = n15167;
  assign halt = n15168;
  assign irq_disable = n15169;
  assign fiq_disable = n15170;
  assign flag_zero = n15171;
  assign flag_carry = n15172;
  assign flag_negative = n15173;
  assign flag_v_overflow = n15174;
  assign cpu_mode = n15175;
  assign cpu_mode_old = n15176;
  assign regs = n15177;
  assign regs_plus_12 = n15178; // (signal)
  assign block_pc_next = n15179; // (signal)
  assign pc = n15180;
  assign regs_0_8 = n15181;
  assign regs_0_9 = n15182;
  assign regs_0_10 = n15183;
  assign regs_0_11 = n15184;
  assign regs_0_12 = n15185;
  assign regs_0_13 = n15186;
  assign regs_0_14 = n15187;
  assign regs_1_8 = n15188;
  assign regs_1_9 = n15189;
  assign regs_1_10 = n15190;
  assign regs_1_11 = n15191;
  assign regs_1_12 = n15192;
  assign regs_1_13 = n15193;
  assign regs_1_14 = n15194;
  assign regs_1_17 = n15195;
  assign regs_2_13 = n15196;
  assign regs_2_14 = n15197;
  assign regs_2_17 = n15198;
  assign regs_3_13 = n15199;
  assign regs_3_14 = n15200;
  assign regs_3_17 = n15201;
  assign regs_4_13 = n15202;
  assign regs_4_14 = n15203;
  assign regs_4_17 = n15204;
  assign regs_5_13 = n15205;
  assign regs_5_14 = n15206;
  assign regs_5_17 = n15207;
  assign jump = n15208;
  assign new_pc = n15209;
  assign branchnext = n15210;
  assign blockr15jump = n15211;
  assign decode_cycles = n15212;
  assign execute_cycles = n15213;
  assign execute_addcycles = n15214;
  assign dataticksaccess16 = n15523;
  assign dataticksaccess32 = n15524;
  assign dataticksaccessseq32 = n15525;
  assign codeticksaccess16 = n15526;
  assign codeticksaccess32 = n15527;
  assign codeticksaccessseq16 = n15528;
  assign codeticksaccessseq32 = n15529;
  assign codeticksaccessjump16 = n15530;
  assign codeticksaccessjump32 = n15531;
  assign codeticksaccessseqjump16 = n15532;
  assign codeticksaccessseqjump32 = n15533;
  assign codeticksaccess1632 = n12477;
  assign codeticksaccessseq1632 = n12478;
  assign codebaseaccess1632 = n12479;
  assign codebaseaccessseq1632 = n12480;
  assign nextopcodeaccessseq16 = n15215;
  assign nextopcodeaccessseq32 = n15216;
  assign memorywait16 = n15217;
  assign memorywait32 = n15218;
  assign memorywaitseq16 = n15219;
  assign memorywaitseq32 = n15220;
  assign wait_cnt_update_1 = n15221;
  assign busprefetchenable = n15222;
  assign busprefetchadd = n15223;
  assign busprefetchsub = n15224;
  assign busprefetchclear = n15225;
  assign busprefetchcnt = n15226; // (signal)
  assign busprefetchmax = n15227; // (signal)
  assign prefetch_addcycles = n15228; // (signal)
  assign prefetch_subcycles = n15229; // (signal)
  assign wait_fetch = n15230;
  assign skip_pending_fetch = n15231;
  assign fetch_ack = n15232;
  assign fetch_available = n15233;
  assign fetch_data = n15234;
  assign decode_request = n15235;
  assign decode_data = n15236;
  assign decode_pc = n15237;
  assign decode_condition = n15238; // (signal)
  assign state_decode = n15239; // (signal)
  assign execute_start = n15240;
  assign calc_done = n15241;
  assign executebus = n15242;
  assign execute_pc = n15243;
  assign execute_pcprev = n15244;
  assign halt_cnt = n15245;
  assign irq_calc = n15246;
  assign irq_delay = n15247; // (signal)
  assign irq_triggerhold = n15248;
  assign calc_result = n15249; // (signal)
  assign writeback_reg = n15250;
  assign execute_writeback_calc = n15251;
  assign execute_writeback_r17 = n15252;
  assign execute_writeback_userreg = n15253;
  assign execute_switchregs = n15254;
  assign execute_savestate = n15255;
  assign execute_swi = n15256;
  assign execute_irp = n15257;
  assign state_execute = n15258; // (signal)
  assign decode_functions_detail = n15259; // (signal)
  assign decode_datareceivetype = n15260; // (signal)
  assign decode_clearbit1 = n15261;
  assign decode_rdest = n15262;
  assign decode_rn_op1 = n15263;
  assign decode_rm_op2 = n15264;
  assign decode_alu_use_immi = n15265;
  assign decode_alu_use_shift = n15266;
  assign decode_immidiate = n15267;
  assign decode_shiftsettings = n15268;
  assign decode_shiftcarry = n15269;
  assign decode_useoldcarry = n15270;
  assign decode_updateflags = n15271;
  assign decode_muladd = n15272;
  assign decode_mul_signed = n15273;
  assign decode_mul_useadd = n15274;
  assign decode_mul_long = n15275;
  assign decode_writeback = n15276;
  assign decode_switch_op = n15277;
  assign decode_set_thumbmode = n15278;
  assign decode_branch_usereg = n15279;
  assign decode_branch_link = n15280;
  assign decode_branch_immi = n15281;
  assign decode_datatransfer_type = n15282;
  assign decode_datatransfer_preadd = n15283;
  assign decode_datatransfer_addup = n15284;
  assign decode_datatransfer_writeback = n15285;
  assign decode_datatransfer_addvalue = n15286;
  assign decode_datatransfer_shiftval = n15287;
  assign decode_datatransfer_regoffset = n15288;
  assign decode_datatransfer_swap = n15289;
  assign decode_block_usermoderegs = n15290;
  assign decode_block_switchmode = n15291;
  assign decode_block_addrmod = n15292;
  assign decode_block_endmod = n15293;
  assign decode_block_addrmod_baserlist = n15294;
  assign decode_block_reglist = n15295;
  assign decode_block_emptylist = n15296;
  assign decode_psr_with_spsr = n15297;
  assign decode_leaveirp = n15298;
  assign decode_leaveirp_user = n15299;
  assign execute_functions_detail = n15300; // (signal)
  assign execute_datareceivetype = n15301; // (signal)
  assign execute_clearbit1 = n15302;
  assign execute_rdest = n15303;
  assign execute_rn_op1 = n15304;
  assign execute_rm_op2 = n15305;
  assign execute_alu_use_immi = n15306;
  assign execute_alu_use_shift = n15307;
  assign execute_immidiate = n15308;
  assign execute_shiftsettings = n15309;
  assign execute_shiftcarry = n15310;
  assign execute_useoldcarry = n15311;
  assign execute_updateflags = n15312;
  assign execute_muladd = n15313;
  assign execute_mul_signed = n15314;
  assign execute_mul_useadd = n15315;
  assign execute_mul_long = n15316;
  assign execute_writeback = n15317;
  assign execute_switch_op = n15318;
  assign execute_set_thumbmode = n15319;
  assign execute_branch_usereg = n15320;
  assign execute_branch_link = n15321;
  assign execute_branch_immi = n15322;
  assign execute_datatransfer_type = n15323;
  assign execute_datatransfer_preadd = n15324;
  assign execute_datatransfer_addup = n15325;
  assign execute_datatransfer_writeback = n15326;
  assign execute_datatransfer_addvalue = n15327;
  assign execute_datatransfer_shiftval = n15328;
  assign execute_datatransfer_regoffset = n15329;
  assign execute_datatransfer_swap = n15330;
  assign execute_block_usermoderegs = n15331;
  assign execute_block_switchmode = n15332;
  assign execute_block_addrmod = n15333;
  assign execute_block_endmod = n15334;
  assign execute_block_addrmod_baserlist = n15335;
  assign execute_block_reglist = n15336;
  assign execute_block_emptylist = n15337;
  assign execute_psr_with_spsr = n15338;
  assign execute_leaveirp = n15339;
  assign execute_leaveirp_user = n15340;
  assign alu_stage = n15341;
  assign alu_op1 = n15342; // (signal)
  assign alu_op2 = n15343; // (signal)
  assign alu_result = n15344; // (signal)
  assign alu_result_add = n15345; // (signal)
  assign alu_shiftercarry = n15346; // (signal)
  assign mul_stage = n15347;
  assign mul_op1 = n15348; // (signal)
  assign mul_op2 = n15349; // (signal)
  assign mul_opaddlow = n15350; // (signal)
  assign mul_opaddhigh = n15351; // (signal)
  assign mul_result = n15352; // (signal)
  assign mul_wait = n15353; // (signal)
  assign shifter_start = n15354;
  assign shiftreg = n15355;
  assign shiftbyreg = n15356;
  assign shiftresult = n15357;
  assign shiftercarry = n15358;
  assign shiftwait = n15359;
  assign shiftamount = n15361;
  assign shiftervalue = n15363;
  assign shift_rrx = n15365;
  assign shiftercarry_lsl = n15366;
  assign shiftercarry_rsl = n15367;
  assign shiftercarry_ars = n15368;
  assign shiftercarry_ror = n15369;
  assign shiftercarry_rrx = n15370;
  assign shiftresult_lsl = n15371;
  assign shiftresult_rsl = n15372;
  assign shiftresult_ars = n15373;
  assign shiftresult_ror = n15374;
  assign shiftresult_rrx = n15375;
  assign bus_fetch_adr = n15376; // (signal)
  assign bus_fetch_rnw = n15377; // (signal)
  assign bus_fetch_acc = n15378; // (signal)
  assign bus_execute_adr = n15379;
  assign bus_execute_rnw = n15380;
  assign bus_execute_ena = n15381;
  assign bus_execute_acc = n15382;
  assign data_rw_stage = n15383;
  assign busaddress = n15384; // (signal)
  assign busaddmod = n15385; // (signal)
  assign swap_write = n15386; // (signal)
  assign first_mem_access = n15387; // (signal)
  assign block_rw_stage = n15388;
  assign block_regindex = n15389; // (signal)
  assign endaddress = n15390;
  assign endaddressrlist = n15391;
  assign block_writevalue = n15392;
  assign block_reglist = n15393;
  assign block_switch_pc = n15394;
  assign msr_stage = n15395;
  assign msr_value = n15396; // (signal)
  assign msr_writebackvalue = n15397; // (signal)
  assign savestate_pc = esc_isavestate_pc_dout;
  assign savestate_regs = n15111;
  assign savestate_regs_0_8 = esc_isavestate_regs_0_8_dout;
  assign savestate_regs_0_9 = esc_isavestate_regs_0_9_dout;
  assign savestate_regs_0_10 = esc_isavestate_regs_0_10_dout;
  assign savestate_regs_0_11 = esc_isavestate_regs_0_11_dout;
  assign savestate_regs_0_12 = esc_isavestate_regs_0_12_dout;
  assign savestate_regs_0_13 = esc_isavestate_regs_0_13_dout;
  assign savestate_regs_0_14 = esc_isavestate_regs_0_14_dout;
  assign savestate_regs_1_8 = esc_isavestate_regs_1_8_dout;
  assign savestate_regs_1_9 = esc_isavestate_regs_1_9_dout;
  assign savestate_regs_1_10 = esc_isavestate_regs_1_10_dout;
  assign savestate_regs_1_11 = esc_isavestate_regs_1_11_dout;
  assign savestate_regs_1_12 = esc_isavestate_regs_1_12_dout;
  assign savestate_regs_1_13 = esc_isavestate_regs_1_13_dout;
  assign savestate_regs_1_14 = esc_isavestate_regs_1_14_dout;
  assign savestate_regs_1_17 = esc_isavestate_regs_1_17_dout;
  assign savestate_regs_2_13 = esc_isavestate_regs_2_13_dout;
  assign savestate_regs_2_14 = esc_isavestate_regs_2_14_dout;
  assign savestate_regs_2_17 = esc_isavestate_regs_2_17_dout;
  assign savestate_regs_3_13 = esc_isavestate_regs_3_13_dout;
  assign savestate_regs_3_14 = esc_isavestate_regs_3_14_dout;
  assign savestate_regs_3_17 = esc_isavestate_regs_3_17_dout;
  assign savestate_regs_4_13 = esc_isavestate_regs_4_13_dout;
  assign savestate_regs_4_14 = esc_isavestate_regs_4_14_dout;
  assign savestate_regs_4_17 = esc_isavestate_regs_4_17_dout;
  assign savestate_regs_5_13 = esc_isavestate_regs_5_13_dout;
  assign savestate_regs_5_14 = esc_isavestate_regs_5_14_dout;
  assign savestate_regs_5_17 = esc_isavestate_regs_5_17_dout;
  assign savestate_halt = n8981; // (signal)
  assign savestate_flag_zero = n8982; // (signal)
  assign savestate_flag_carry = n8983; // (signal)
  assign savestate_flag_negative = n8984; // (signal)
  assign savestate_flag_v_overflow = n8985; // (signal)
  assign savestate_thumbmode = n8986; // (signal)
  assign savestate_cpu_mode = n8987; // (signal)
  assign savestate_irq_disable = n8988; // (signal)
  assign savestate_fiq_disable = n8989; // (signal)
  assign savestate_mixed_out = n15112; // (signal)
  eprocreg_gba_Barch_0_2b3faf9321e02449a9e1957d2988cb3ec61151dd isavestate_pc (
    .clk(clk100),
    .din(new_pc),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8822),
    .dout(esc_isavestate_pc_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n1_isavestate_regs (
    .clk(clk100),
    .din(n8827),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8825),
    .dout(esc_gsavestate_regs_n1_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8827 = regs[575:544]; // extract
  eprocreg_gba_Barch_1_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n2_isavestate_regs (
    .clk(clk100),
    .din(n8831),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8829),
    .dout(esc_gsavestate_regs_n2_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8831 = regs[543:512]; // extract
  eprocreg_gba_Barch_2_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n3_isavestate_regs (
    .clk(clk100),
    .din(n8835),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8833),
    .dout(esc_gsavestate_regs_n3_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8835 = regs[511:480]; // extract
  eprocreg_gba_Barch_3_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n4_isavestate_regs (
    .clk(clk100),
    .din(n8839),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8837),
    .dout(esc_gsavestate_regs_n4_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8839 = regs[479:448]; // extract
  eprocreg_gba_Barch_4_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n5_isavestate_regs (
    .clk(clk100),
    .din(n8843),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8841),
    .dout(esc_gsavestate_regs_n5_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8843 = regs[447:416]; // extract
  eprocreg_gba_Barch_5_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n6_isavestate_regs (
    .clk(clk100),
    .din(n8847),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8845),
    .dout(esc_gsavestate_regs_n6_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8847 = regs[415:384]; // extract
  eprocreg_gba_Barch_6_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n7_isavestate_regs (
    .clk(clk100),
    .din(n8851),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8849),
    .dout(esc_gsavestate_regs_n7_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8851 = regs[383:352]; // extract
  eprocreg_gba_Barch_7_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n8_isavestate_regs (
    .clk(clk100),
    .din(n8855),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8853),
    .dout(esc_gsavestate_regs_n8_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8855 = regs[351:320]; // extract
  eprocreg_gba_Barch_8_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n9_isavestate_regs (
    .clk(clk100),
    .din(n8859),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8857),
    .dout(esc_gsavestate_regs_n9_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8859 = regs[319:288]; // extract
  eprocreg_gba_Barch_9_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n10_isavestate_regs (
    .clk(clk100),
    .din(n8863),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8861),
    .dout(esc_gsavestate_regs_n10_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8863 = regs[287:256]; // extract
  eprocreg_gba_Barch_10_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n11_isavestate_regs (
    .clk(clk100),
    .din(n8867),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8865),
    .dout(esc_gsavestate_regs_n11_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8867 = regs[255:224]; // extract
  eprocreg_gba_Barch_11_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n12_isavestate_regs (
    .clk(clk100),
    .din(n8871),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8869),
    .dout(esc_gsavestate_regs_n12_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8871 = regs[223:192]; // extract
  eprocreg_gba_Barch_12_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n13_isavestate_regs (
    .clk(clk100),
    .din(n8875),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8873),
    .dout(esc_gsavestate_regs_n13_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8875 = regs[191:160]; // extract
  eprocreg_gba_Barch_13_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n14_isavestate_regs (
    .clk(clk100),
    .din(n8879),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8877),
    .dout(esc_gsavestate_regs_n14_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8879 = regs[159:128]; // extract
  eprocreg_gba_Barch_14_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n15_isavestate_regs (
    .clk(clk100),
    .din(n8883),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8881),
    .dout(esc_gsavestate_regs_n15_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8883 = regs[127:96]; // extract
  eprocreg_gba_Barch_15_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n16_isavestate_regs (
    .clk(clk100),
    .din(n8887),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8885),
    .dout(esc_gsavestate_regs_n16_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8887 = regs[95:64]; // extract
  eprocreg_gba_Barch_16_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n17_isavestate_regs (
    .clk(clk100),
    .din(n8891),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8889),
    .dout(esc_gsavestate_regs_n17_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8891 = regs[63:32]; // extract
  eprocreg_gba_Barch_17_375a1b0fb621b7632d09956dbf3c9d4f6336d221 gsavestate_regs_n18_isavestate_regs (
    .clk(clk100),
    .din(n8895),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8893),
    .dout(esc_gsavestate_regs_n18_isavestate_regs_dout ),
    .written(),
    .bena());
  assign n8895 = regs[31:0]; // extract
  eprocreg_gba_Barch_0_d6e15c0cf383e452677c23831996c08f42f60bc9 isavestate_regs_0_8 (
    .clk(clk100),
    .din(regs_0_8),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8897),
    .dout(esc_isavestate_regs_0_8_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_b5781fa4f2888ebe3ac27d43c4874162951e1ccd isavestate_regs_0_9 (
    .clk(clk100),
    .din(regs_0_9),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8900),
    .dout(esc_isavestate_regs_0_9_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_c601c4d9758d0b3404fc0148e5df424bdceae15a isavestate_regs_0_10 (
    .clk(clk100),
    .din(regs_0_10),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8903),
    .dout(esc_isavestate_regs_0_10_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_dc7bf5839772c846a244b7b3b7acb516da9ff03d isavestate_regs_0_11 (
    .clk(clk100),
    .din(regs_0_11),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8906),
    .dout(esc_isavestate_regs_0_11_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_b9d139be9c2f407b6c38a5e9865f8f222aa2e129 isavestate_regs_0_12 (
    .clk(clk100),
    .din(regs_0_12),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8909),
    .dout(esc_isavestate_regs_0_12_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_f3c1395de49e0def529bd7bb13a3b200c0e83fc1 isavestate_regs_0_13 (
    .clk(clk100),
    .din(regs_0_13),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8912),
    .dout(esc_isavestate_regs_0_13_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_01426a439d86bab5e1e614c1a8bc81c671209ad1 isavestate_regs_0_14 (
    .clk(clk100),
    .din(regs_0_14),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8915),
    .dout(esc_isavestate_regs_0_14_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_d79b30613f8679f9c6e4e5aacc9f63e395cee5ae isavestate_regs_1_8 (
    .clk(clk100),
    .din(regs_1_8),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8918),
    .dout(esc_isavestate_regs_1_8_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_af8ee1e3185e1260427897020ac27e4fa96f2cd3 isavestate_regs_1_9 (
    .clk(clk100),
    .din(regs_1_9),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8921),
    .dout(esc_isavestate_regs_1_9_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_62f154d223707751de1b403c1f29a46ea2bddd85 isavestate_regs_1_10 (
    .clk(clk100),
    .din(regs_1_10),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8924),
    .dout(esc_isavestate_regs_1_10_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_259f591fb8d07d6e3615f73c25edfb8a31b7601f isavestate_regs_1_11 (
    .clk(clk100),
    .din(regs_1_11),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8927),
    .dout(esc_isavestate_regs_1_11_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_6804ff060d1f58acb6572621b1c964b23ada8920 isavestate_regs_1_12 (
    .clk(clk100),
    .din(regs_1_12),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8930),
    .dout(esc_isavestate_regs_1_12_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_dbed04b13f03f9bbf2fbaffcdacdeb58939c5f48 isavestate_regs_1_13 (
    .clk(clk100),
    .din(regs_1_13),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8933),
    .dout(esc_isavestate_regs_1_13_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_46b80cd8250c5406bc6a48942227bffdbe812e46 isavestate_regs_1_14 (
    .clk(clk100),
    .din(regs_1_14),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8936),
    .dout(esc_isavestate_regs_1_14_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_e8f8636a8099c39114a6c65d509fcf02305789af isavestate_regs_1_17 (
    .clk(clk100),
    .din(regs_1_17),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8939),
    .dout(esc_isavestate_regs_1_17_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_3d6f856be9677ea7f2278747ae4de129f9fdd2d8 isavestate_regs_2_13 (
    .clk(clk100),
    .din(regs_2_13),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8942),
    .dout(esc_isavestate_regs_2_13_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_bba48bb8846917ea1480692f05cfbe46f949e836 isavestate_regs_2_14 (
    .clk(clk100),
    .din(regs_2_14),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8945),
    .dout(esc_isavestate_regs_2_14_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_f9ac188f3417a2c61abfbbe00ba744f110d8b1ea isavestate_regs_2_17 (
    .clk(clk100),
    .din(regs_2_17),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8948),
    .dout(esc_isavestate_regs_2_17_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_ebd36a4b6a723963abcbb1d5043150ecf5dd220a isavestate_regs_3_13 (
    .clk(clk100),
    .din(regs_3_13),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8951),
    .dout(esc_isavestate_regs_3_13_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_1249bb855861cd3277653914c9eac6b749face20 isavestate_regs_3_14 (
    .clk(clk100),
    .din(regs_3_14),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8954),
    .dout(esc_isavestate_regs_3_14_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_1e677f8da04bef24c5d75e3cd17f7ce7cf04ef44 isavestate_regs_3_17 (
    .clk(clk100),
    .din(regs_3_17),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8957),
    .dout(esc_isavestate_regs_3_17_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_b2d8f984968d51f5498e568740c8e819dfb808c5 isavestate_regs_4_13 (
    .clk(clk100),
    .din(regs_4_13),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8960),
    .dout(esc_isavestate_regs_4_13_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_9e3c6ceaa80a2ccfb3f9475ff53895a90aa590e8 isavestate_regs_4_14 (
    .clk(clk100),
    .din(regs_4_14),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8963),
    .dout(esc_isavestate_regs_4_14_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_1832151040d4095567dd238c0dd3f3cbe5a9ac17 isavestate_regs_4_17 (
    .clk(clk100),
    .din(regs_4_17),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8966),
    .dout(esc_isavestate_regs_4_17_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_c7fef38f1e6e422849857a8c90c10f4d751d46dd isavestate_regs_5_13 (
    .clk(clk100),
    .din(regs_5_13),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8969),
    .dout(esc_isavestate_regs_5_13_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_43fe04020c51bcbb1068fdbd31d4b6e489aee6b8 isavestate_regs_5_14 (
    .clk(clk100),
    .din(regs_5_14),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8972),
    .dout(esc_isavestate_regs_5_14_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_5736f229d76dfac624299fbc2caea9864257857a isavestate_regs_5_17 (
    .clk(clk100),
    .din(regs_5_17),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8975),
    .dout(esc_isavestate_regs_5_17_dout ),
    .written(),
    .bena());
  eprocreg_gba_Barch_0_adf59069fd72f01193f4a8b51bf06e36fe09fe7d isavestate_cpumixed (
    .clk(clk100),
    .din(savestate_mixed_out),
    .rx_proc_bus(rx_savestate_bus), .tx_proc_bus(n8978),
    .dout(savestate_mixed_in),
    .written(),
    .bena());
  assign n8981 = savestate_mixed_in[0]; // extract
  assign n8982 = savestate_mixed_in[1]; // extract
  assign n8983 = savestate_mixed_in[2]; // extract
  assign n8984 = savestate_mixed_in[3]; // extract
  assign n8985 = savestate_mixed_in[4]; // extract
  assign n8986 = savestate_mixed_in[5]; // extract
  assign n8987 = savestate_mixed_in[9:6]; // extract
  assign n8988 = savestate_mixed_in[10]; // extract
  assign n8989 = savestate_mixed_in[11]; // extract
  assign n8992 = state_decode == 2'b10;
  assign n8994 = state_execute == 1'b0;
  assign n8995 = n8994 & n8992;
  assign n8996 = fetch_available & n8995;
  assign n8997 = ~wait_fetch;
  assign n8998 = n8997 & n8996;
  assign n8999 = ~jump;
  assign n9000 = n8999 & n8998;
  assign n9001 = ~executebus;
  assign n9002 = n9001 & n9000;
  assign n9003 = ~fetch_ack;
  assign n9004 = n9003 & n9002;
  assign n9005 = ~bus_execute_ena;
  assign n9006 = n9005 & n9004;
  assign n9007 = ~dma_on;
  assign n9008 = n9007 & n9006;
  assign n9009 = ~settle;
  assign n9010 = n9009 & n9008;
  assign n9011 = n9010 ? 1'b1 : 1'b0;
  assign n9013 = fetch_ack ? bus_fetch_adr : bus_execute_adr;
  assign n9014 = fetch_ack ? bus_fetch_rnw : bus_execute_rnw;
  assign n9016 = fetch_ack ? 1'b1 : bus_execute_ena;
  assign n9017 = fetch_ack ? bus_fetch_acc : bus_execute_acc;
  assign n9019 = bus_fetch_adr[27:24]; // extract
  assign n9021 = n9019 == 4'b0000;
  assign n9022 = n9021 ? 1'b1 : 1'b0;
  assign n9028 = fetch_available & dma_on;
  assign n9030 = state_decode == 2'b10;
  assign n9031 = n9030 & n9028;
  assign n9033 = state_execute == 1'b0;
  assign n9034 = n9033 & n9031;
  assign n9035 = ~jump;
  assign n9036 = n9035 & n9034;
  assign n9039 = n9036 ? 1'b1 : 1'b0;
  assign n9040 = savestate_regs[575:544]; // extract
  assign n9041 = savestate_regs[543:512]; // extract
  assign n9042 = savestate_regs[511:480]; // extract
  assign n9043 = savestate_regs[479:448]; // extract
  assign n9044 = savestate_regs[447:416]; // extract
  assign n9045 = savestate_regs[415:384]; // extract
  assign n9046 = savestate_regs[383:352]; // extract
  assign n9047 = savestate_regs[351:320]; // extract
  assign n9048 = savestate_regs[319:288]; // extract
  assign n9049 = savestate_regs[287:256]; // extract
  assign n9050 = savestate_regs[255:224]; // extract
  assign n9051 = savestate_regs[223:192]; // extract
  assign n9052 = savestate_regs[191:160]; // extract
  assign n9053 = savestate_regs[159:128]; // extract
  assign n9054 = savestate_regs[127:96]; // extract
  assign n9055 = savestate_regs[95:64]; // extract
  assign n9056 = savestate_regs[63:32]; // extract
  assign n9057 = savestate_regs[31:0]; // extract
  assign n9058 = ~gb_bus_done;
  assign n9059 = wait_fetch & n9058;
  assign n9060 = ~wait_fetch;
  assign n9061 = n9060 | gb_bus_done;
  assign n9063 = new_pc + 32'b00000000000000000000000000000010;
  assign n9065 = new_pc + 32'b00000000000000000000000000000100;
  assign n9066 = thumbmode ? n9063 : n9065;
  assign n9069 = thumbmode ? 2'b01 : 2'b10;
  assign n9070 = n9061 ? n9066 : new_pc;
  assign n9073 = n9061 ? 1'b1 : 1'b0;
  assign n9077 = n9061 ? 1'b1 : 1'b0;
  assign n9078 = n9061 ? new_pc : bus_fetch_adr;
  assign n9080 = n9061 ? 1'b1 : bus_fetch_rnw;
  assign n9081 = n9061 ? n9069 : bus_fetch_acc;
  assign n9082 = wait_fetch & gb_bus_done;
  assign n9083 = ~decode_request;
  assign n9084 = pc[27:24]; // extract
  assign n9086 = n9084 == 4'b0011;
  assign n9087 = pc[1]; // extract
  assign n9088 = ~n9087;
  assign n9089 = gb_bus_din[15:0]; // extract
  assign n9090 = gb_bus_din[15:0]; // extract
  assign n9091 = n15164[15:0]; // extract
  assign n9092 = n9088 ? n9091 : n9090;
  assign n9093 = n15164[31:16]; // extract
  assign n9094 = n9088 ? n9089 : n9093;
  assign n9095 = gb_bus_din[15:0]; // extract
  assign n9096 = gb_bus_din[15:0]; // extract
  assign n9097 = {n9095, n9096};
  assign n9098 = {n9094, n9092};
  assign n9099 = n9086 ? n9098 : n9097;
  assign n9100 = thumbmode ? n9099 : gb_bus_din;
  assign n9101 = n9105 ? n9100 : n15164;
  assign n9103 = n9108 ? 1'b1 : fetch_available;
  assign n9104 = n9109 ? gb_bus_din : fetch_data;
  assign n9105 = n9083 & n9082;
  assign n9107 = n9082 ? 1'b0 : wait_fetch;
  assign n9108 = n9083 & n9082;
  assign n9109 = n9083 & n9082;
  assign n9110 = ~executebus;
  assign n9111 = ~fetch_available;
  assign n9112 = n9111 | decode_request;
  assign n9113 = ~wait_fetch;
  assign n9114 = decode_request & gb_bus_done;
  assign n9115 = n9113 | n9114;
  assign n9116 = n9115 & n9112;
  assign n9117 = ~skip_pending_fetch;
  assign n9118 = n9117 | gb_bus_done;
  assign n9119 = n9118 & n9116;
  assign n9121 = pc + 32'b00000000000000000000000000000010;
  assign n9123 = pc + 32'b00000000000000000000000000000100;
  assign n9124 = thumbmode ? n9121 : n9123;
  assign n9127 = thumbmode ? 2'b01 : 2'b10;
  assign n9128 = n9138 ? n9124 : pc;
  assign n9130 = n9139 ? 1'b1 : n9107;
  assign n9133 = n9119 ? 1'b1 : 1'b0;
  assign n9134 = n9142 ? pc : bus_fetch_adr;
  assign n9136 = n9143 ? 1'b1 : bus_fetch_rnw;
  assign n9137 = n9144 ? n9127 : bus_fetch_acc;
  assign n9138 = n9119 & n9110;
  assign n9139 = n9119 & n9110;
  assign n9141 = n9110 ? n9133 : 1'b0;
  assign n9142 = n9119 & n9110;
  assign n9143 = n9119 & n9110;
  assign n9144 = n9119 & n9110;
  assign n9145 = skip_pending_fetch & gb_bus_done;
  assign n9147 = n9145 ? 1'b0 : skip_pending_fetch;
  assign n9148 = decode_request & fetch_available;
  assign n9150 = n9148 ? 1'b0 : n9103;
  assign n9151 = jump ? n15164 : n9101;
  assign n9152 = jump ? n9070 : n9128;
  assign n9153 = jump ? n9073 : n9130;
  assign n9154 = jump ? n9059 : n9147;
  assign n9155 = jump ? n9077 : n9141;
  assign n9158 = jump ? 1'b0 : n9150;
  assign n9159 = jump ? fetch_data : n9104;
  assign n9160 = jump ? n9078 : n9134;
  assign n9161 = jump ? n9080 : n9136;
  assign n9162 = jump ? n9081 : n9137;
  assign n9163 = pc[27:24]; // extract
  assign n9166 = 4'b1111 - n9163;
  assign n9169 = {27'b0, n15423};  // uext
  assign n9171 = 32'b00000000000000000000000000000001 + n9169;
  assign n9172 = n9171[4:0];  // trunc
  assign n9173 = pc[27:24]; // extract
  assign n9176 = 4'b1111 - n9173;
  assign n9179 = {27'b0, n15424};  // uext
  assign n9181 = 32'b00000000000000000000000000000001 + n9179;
  assign n9182 = n9181[4:0];  // trunc
  assign n9183 = ~skip_pending_fetch;
  assign n9184 = n9183 & gb_bus_done;
  assign n9185 = wait_fetch & n9184;
  assign n9186 = fetch_available | n9185;
  assign n9187 = fetch_available ? fetch_data : gb_bus_din;
  assign n9188 = nextopcodeaccessseq16[3:0];  // trunc
  assign n9189 = nextopcodeaccessseq32[3:0];  // trunc
  assign n9190 = thumbmode ? n9188 : n9189;
  assign n9191 = n9186 ? n9190 : decode_cycles;
  assign n9193 = n9186 ? 1'b0 : decode_request;
  assign n9194 = n9186 ? n9187 : decode_data;
  assign n9195 = n9186 ? pc : decode_pc;
  assign n9197 = n9186 ? 2'b01 : state_decode;
  assign n9199 = state_decode == 2'b00;
  assign n9201 = state_decode == 2'b01;
  assign n9203 = state_execute == 1'b0;
  assign n9204 = do_step & n9203;
  assign n9205 = ~dma_on;
  assign n9206 = n9205 & n9204;
  assign n9207 = ~settle;
  assign n9208 = n9207 & n9206;
  assign n9209 = ~halt;
  assign n9210 = n9209 & n9208;
  assign n9212 = n9210 ? 1'b1 : decode_request;
  assign n9214 = n9210 ? 2'b00 : state_decode;
  assign n9216 = state_decode == 2'b10;
  assign n9217 = {n9216, n9201, n9199};
  always @*
    case (n9217)
      3'b100: n9219 = decode_cycles;
      3'b010: n9219 = decode_cycles;
      3'b001: n9219 = n9191;
      default: n9219 = 4'bX;
    endcase
  always @*
    case (n9217)
      3'b100: n9221 = n9212;
      3'b010: n9221 = decode_request;
      3'b001: n9221 = n9193;
      default: n9221 = 1'bX;
    endcase
  always @*
    case (n9217)
      3'b100: n9223 = decode_data;
      3'b010: n9223 = decode_data;
      3'b001: n9223 = n9194;
      default: n9223 = 32'bX;
    endcase
  always @*
    case (n9217)
      3'b100: n9225 = decode_pc;
      3'b010: n9225 = decode_pc;
      3'b001: n9225 = n9195;
      default: n9225 = 32'bX;
    endcase
  always @*
    case (n9217)
      3'b100: n9228 = n9214;
      3'b010: n9228 = 2'b10;
      3'b001: n9228 = n9197;
      default: n9228 = 2'bX;
    endcase
  assign n9229 = jump ? decode_cycles : n9219;
  assign n9231 = jump ? 1'b1 : n9221;
  assign n9232 = jump ? decode_data : n9223;
  assign n9233 = jump ? decode_pc : n9225;
  assign n9235 = jump ? 2'b00 : n9228;
  assign n9237 = new_halt ? 1'b1 : halt;
  assign n9238 = {flag_negative, flag_zero};
  assign n9239 = {n9238, flag_carry};
  assign n9240 = {n9239, flag_v_overflow};
  assign n9242 = {n9240, 20'b00000000000000000000};
  assign n9243 = {n9242, irq_disable};
  assign n9244 = {n9243, fiq_disable};
  assign n9245 = {n9244, thumbmode};
  assign n9247 = {n9245, 1'b1};
  assign n9248 = {n9247, cpu_mode};
  assign n9250 = dma_init_cycles ? 8'b00000010 : n15165;
  assign n9253 = dma_init_cycles ? 1'b1 : 1'b0;
  assign n9256 = 4'b1111 - dma_cycles_adrup;
  assign n9259 = {27'b0, n15425};  // uext
  assign n9261 = 32'b00000000000000000000000000000011 + n9259;
  assign n9262 = n9261[30:0];  // trunc
  assign n9263 = n9262[7:0];  // trunc
  assign n9266 = 4'b1111 - dma_cycles_adrup;
  assign n9269 = {27'b0, n15426};  // uext
  assign n9271 = 32'b00000000000000000000000000000001 + n9269;
  assign n9272 = n9271[30:0];  // trunc
  assign n9273 = n9272[7:0];  // trunc
  assign n9274 = dma_torom ? n9263 : n9273;
  assign n9277 = 4'b1111 - dma_cycles_adrup;
  assign n9280 = {27'b0, n15427};  // uext
  assign n9282 = 32'b00000000000000000000000000000001 + n9280;
  assign n9283 = n9282[30:0];  // trunc
  assign n9284 = n9283[7:0];  // trunc
  assign n9285 = dma_first_cycles ? n9274 : n9284;
  assign n9288 = 4'b1111 - dma_cycles_adrup;
  assign n9291 = {27'b0, n15428};  // uext
  assign n9293 = 32'b00000000000000000000000000000011 + n9291;
  assign n9294 = n9293[30:0];  // trunc
  assign n9295 = n9294[7:0];  // trunc
  assign n9298 = 4'b1111 - dma_cycles_adrup;
  assign n9301 = {27'b0, n15429};  // uext
  assign n9303 = 32'b00000000000000000000000000000001 + n9301;
  assign n9304 = n9303[30:0];  // trunc
  assign n9305 = n9304[7:0];  // trunc
  assign n9306 = dma_torom ? n9295 : n9305;
  assign n9309 = 4'b1111 - dma_cycles_adrup;
  assign n9312 = {27'b0, n15430};  // uext
  assign n9314 = 32'b00000000000000000000000000000001 + n9312;
  assign n9315 = n9314[30:0];  // trunc
  assign n9316 = n9315[7:0];  // trunc
  assign n9317 = dma_first_cycles ? n9306 : n9316;
  assign n9318 = dma_dword_cycles ? n9285 : n9317;
  assign n9319 = dma_new_cycles ? n9318 : n9250;
  assign n9321 = dma_new_cycles ? 1'b1 : n9253;
  assign n9323 = writeback_reg != 4'b1111;
  assign n9325 = {1'b0, writeback_reg};  // uext
  assign n9327 = 5'b10001 - n9325;
  assign n9329 = regs[31:0]; // extract
  assign n9330 = regs[575:64]; // extract
  assign n9331 = {n9330, n9248, n9329};
  assign n9333 = regs[31:0]; // extract
  assign n9334 = regs[575:64]; // extract
  assign n9335 = {n9334, n9248, n9333};
  assign n9336 = n9323 ? n15512 : n9335;
  assign n9337 = regs[31:0]; // extract
  assign n9338 = regs[575:64]; // extract
  assign n9339 = {n9338, n9248, n9337};
  assign n9340 = execute_writeback_calc ? n9336 : n9339;
  assign n9341 = n9340[31:0]; // extract
  assign n9342 = execute_writeback_r17 ? msr_writebackvalue : n9341;
  assign n9344 = {27'b0, writeback_reg};  // uext
  assign n9346 = n9344 == 31'b0000000000000000000000000001000;
  assign n9348 = n9344 == 31'b0000000000000000000000000001001;
  assign n9350 = n9344 == 31'b0000000000000000000000000001010;
  assign n9352 = n9344 == 31'b0000000000000000000000000001011;
  assign n9354 = n9344 == 31'b0000000000000000000000000001100;
  assign n9356 = n9344 == 31'b0000000000000000000000000001101;
  assign n9358 = n9344 == 31'b0000000000000000000000000001110;
  assign n9359 = {n9358, n9356, n9354, n9352, n9350, n9348, n9346};
  always @*
    case (n9359)
      7'b1000000: n9360 = regs_0_8;
      7'b0100000: n9360 = regs_0_8;
      7'b0010000: n9360 = regs_0_8;
      7'b0001000: n9360 = regs_0_8;
      7'b0000100: n9360 = regs_0_8;
      7'b0000010: n9360 = regs_0_8;
      7'b0000001: n9360 = calc_result;
      default: n9360 = regs_0_8;
    endcase
  always @*
    case (n9359)
      7'b1000000: n9361 = regs_0_9;
      7'b0100000: n9361 = regs_0_9;
      7'b0010000: n9361 = regs_0_9;
      7'b0001000: n9361 = regs_0_9;
      7'b0000100: n9361 = regs_0_9;
      7'b0000010: n9361 = calc_result;
      7'b0000001: n9361 = regs_0_9;
      default: n9361 = regs_0_9;
    endcase
  always @*
    case (n9359)
      7'b1000000: n9362 = regs_0_10;
      7'b0100000: n9362 = regs_0_10;
      7'b0010000: n9362 = regs_0_10;
      7'b0001000: n9362 = regs_0_10;
      7'b0000100: n9362 = calc_result;
      7'b0000010: n9362 = regs_0_10;
      7'b0000001: n9362 = regs_0_10;
      default: n9362 = regs_0_10;
    endcase
  always @*
    case (n9359)
      7'b1000000: n9363 = regs_0_11;
      7'b0100000: n9363 = regs_0_11;
      7'b0010000: n9363 = regs_0_11;
      7'b0001000: n9363 = calc_result;
      7'b0000100: n9363 = regs_0_11;
      7'b0000010: n9363 = regs_0_11;
      7'b0000001: n9363 = regs_0_11;
      default: n9363 = regs_0_11;
    endcase
  always @*
    case (n9359)
      7'b1000000: n9364 = regs_0_12;
      7'b0100000: n9364 = regs_0_12;
      7'b0010000: n9364 = calc_result;
      7'b0001000: n9364 = regs_0_12;
      7'b0000100: n9364 = regs_0_12;
      7'b0000010: n9364 = regs_0_12;
      7'b0000001: n9364 = regs_0_12;
      default: n9364 = regs_0_12;
    endcase
  always @*
    case (n9359)
      7'b1000000: n9365 = regs_0_13;
      7'b0100000: n9365 = calc_result;
      7'b0010000: n9365 = regs_0_13;
      7'b0001000: n9365 = regs_0_13;
      7'b0000100: n9365 = regs_0_13;
      7'b0000010: n9365 = regs_0_13;
      7'b0000001: n9365 = regs_0_13;
      default: n9365 = regs_0_13;
    endcase
  always @*
    case (n9359)
      7'b1000000: n9366 = calc_result;
      7'b0100000: n9366 = regs_0_14;
      7'b0010000: n9366 = regs_0_14;
      7'b0001000: n9366 = regs_0_14;
      7'b0000100: n9366 = regs_0_14;
      7'b0000010: n9366 = regs_0_14;
      7'b0000001: n9366 = regs_0_14;
      default: n9366 = regs_0_14;
    endcase
  assign n9367 = execute_writeback_userreg ? n9360 : regs_0_8;
  assign n9368 = execute_writeback_userreg ? n9361 : regs_0_9;
  assign n9369 = execute_writeback_userreg ? n9362 : regs_0_10;
  assign n9370 = execute_writeback_userreg ? n9363 : regs_0_11;
  assign n9371 = execute_writeback_userreg ? n9364 : regs_0_12;
  assign n9372 = execute_writeback_userreg ? n9365 : regs_0_13;
  assign n9373 = execute_writeback_userreg ? n9366 : regs_0_14;
  assign n9375 = cpu_mode == 4'b0000;
  assign n9377 = cpu_mode == 4'b1111;
  assign n9378 = n9375 | n9377;
  assign n9379 = execute_savestate | n9378;
  assign n9380 = regs[63:32]; // extract
  assign n9381 = n9379 ? n9380 : n9342;
  assign n9383 = cpu_mode == 4'b0001;
  assign n9384 = regs[319:288]; // extract
  assign n9385 = regs[287:256]; // extract
  assign n9386 = regs[255:224]; // extract
  assign n9387 = regs[223:192]; // extract
  assign n9388 = regs[191:160]; // extract
  assign n9389 = n9508 ? n9384 : n9367;
  assign n9390 = n9509 ? n9385 : n9368;
  assign n9391 = n9510 ? n9386 : n9369;
  assign n9392 = n9511 ? n9387 : n9370;
  assign n9393 = n9512 ? n9388 : n9371;
  assign n9395 = cpu_mode_old == 4'b0001;
  assign n9396 = regs[319:288]; // extract
  assign n9397 = regs[287:256]; // extract
  assign n9398 = regs[255:224]; // extract
  assign n9399 = regs[223:192]; // extract
  assign n9400 = regs[191:160]; // extract
  assign n9401 = regs[159:128]; // extract
  assign n9402 = n10090 ? n9396 : regs_1_8;
  assign n9403 = n10091 ? n9397 : regs_1_9;
  assign n9404 = n10092 ? n9398 : regs_1_10;
  assign n9405 = n10093 ? n9399 : regs_1_11;
  assign n9406 = n10094 ? n9400 : regs_1_12;
  assign n9407 = n10095 ? n9401 : regs_1_13;
  assign n9408 = regs[159:128]; // extract
  assign n9409 = regs[127:96]; // extract
  assign n9411 = cpu_mode_old == 4'b0000;
  assign n9413 = cpu_mode_old == 4'b1111;
  assign n9414 = n9411 | n9413;
  assign n9415 = regs[127:96]; // extract
  assign n9416 = regs[31:0]; // extract
  assign n9418 = cpu_mode_old == 4'b0001;
  assign n9419 = regs[159:128]; // extract
  assign n9420 = regs[127:96]; // extract
  assign n9421 = regs[31:0]; // extract
  assign n9423 = cpu_mode_old == 4'b0010;
  assign n9424 = regs[159:128]; // extract
  assign n9425 = regs[127:96]; // extract
  assign n9426 = regs[31:0]; // extract
  assign n9428 = cpu_mode_old == 4'b0011;
  assign n9429 = regs[159:128]; // extract
  assign n9430 = regs[127:96]; // extract
  assign n9431 = regs[31:0]; // extract
  assign n9433 = cpu_mode_old == 4'b0111;
  assign n9434 = regs[159:128]; // extract
  assign n9435 = regs[127:96]; // extract
  assign n9436 = regs[31:0]; // extract
  assign n9438 = cpu_mode_old == 4'b1011;
  assign n9439 = {n9438, n9433, n9428, n9423, n9418, n9414};
  always @*
    case (n9439)
      6'b100000: n9440 = n9372;
      6'b010000: n9440 = n9372;
      6'b001000: n9440 = n9372;
      6'b000100: n9440 = n9372;
      6'b000010: n9440 = n9372;
      6'b000001: n9440 = n9408;
      default: n9440 = n9372;
    endcase
  always @*
    case (n9439)
      6'b100000: n9441 = n9373;
      6'b010000: n9441 = n9373;
      6'b001000: n9441 = n9373;
      6'b000100: n9441 = n9373;
      6'b000010: n9441 = n9373;
      6'b000001: n9441 = n9409;
      default: n9441 = n9373;
    endcase
  always @*
    case (n9439)
      6'b100000: n9442 = regs_1_14;
      6'b010000: n9442 = regs_1_14;
      6'b001000: n9442 = regs_1_14;
      6'b000100: n9442 = regs_1_14;
      6'b000010: n9442 = n9415;
      6'b000001: n9442 = regs_1_14;
      default: n9442 = regs_1_14;
    endcase
  always @*
    case (n9439)
      6'b100000: n9443 = regs_1_17;
      6'b010000: n9443 = regs_1_17;
      6'b001000: n9443 = regs_1_17;
      6'b000100: n9443 = regs_1_17;
      6'b000010: n9443 = n9416;
      6'b000001: n9443 = regs_1_17;
      default: n9443 = regs_1_17;
    endcase
  always @*
    case (n9439)
      6'b100000: n9444 = regs_2_13;
      6'b010000: n9444 = regs_2_13;
      6'b001000: n9444 = regs_2_13;
      6'b000100: n9444 = n9419;
      6'b000010: n9444 = regs_2_13;
      6'b000001: n9444 = regs_2_13;
      default: n9444 = regs_2_13;
    endcase
  always @*
    case (n9439)
      6'b100000: n9445 = regs_2_14;
      6'b010000: n9445 = regs_2_14;
      6'b001000: n9445 = regs_2_14;
      6'b000100: n9445 = n9420;
      6'b000010: n9445 = regs_2_14;
      6'b000001: n9445 = regs_2_14;
      default: n9445 = regs_2_14;
    endcase
  always @*
    case (n9439)
      6'b100000: n9446 = regs_2_17;
      6'b010000: n9446 = regs_2_17;
      6'b001000: n9446 = regs_2_17;
      6'b000100: n9446 = n9421;
      6'b000010: n9446 = regs_2_17;
      6'b000001: n9446 = regs_2_17;
      default: n9446 = regs_2_17;
    endcase
  always @*
    case (n9439)
      6'b100000: n9447 = regs_3_13;
      6'b010000: n9447 = regs_3_13;
      6'b001000: n9447 = n9424;
      6'b000100: n9447 = regs_3_13;
      6'b000010: n9447 = regs_3_13;
      6'b000001: n9447 = regs_3_13;
      default: n9447 = regs_3_13;
    endcase
  always @*
    case (n9439)
      6'b100000: n9448 = regs_3_14;
      6'b010000: n9448 = regs_3_14;
      6'b001000: n9448 = n9425;
      6'b000100: n9448 = regs_3_14;
      6'b000010: n9448 = regs_3_14;
      6'b000001: n9448 = regs_3_14;
      default: n9448 = regs_3_14;
    endcase
  always @*
    case (n9439)
      6'b100000: n9449 = regs_3_17;
      6'b010000: n9449 = regs_3_17;
      6'b001000: n9449 = n9426;
      6'b000100: n9449 = regs_3_17;
      6'b000010: n9449 = regs_3_17;
      6'b000001: n9449 = regs_3_17;
      default: n9449 = regs_3_17;
    endcase
  always @*
    case (n9439)
      6'b100000: n9450 = regs_4_13;
      6'b010000: n9450 = n9429;
      6'b001000: n9450 = regs_4_13;
      6'b000100: n9450 = regs_4_13;
      6'b000010: n9450 = regs_4_13;
      6'b000001: n9450 = regs_4_13;
      default: n9450 = regs_4_13;
    endcase
  always @*
    case (n9439)
      6'b100000: n9451 = regs_4_14;
      6'b010000: n9451 = n9430;
      6'b001000: n9451 = regs_4_14;
      6'b000100: n9451 = regs_4_14;
      6'b000010: n9451 = regs_4_14;
      6'b000001: n9451 = regs_4_14;
      default: n9451 = regs_4_14;
    endcase
  always @*
    case (n9439)
      6'b100000: n9452 = regs_4_17;
      6'b010000: n9452 = n9431;
      6'b001000: n9452 = regs_4_17;
      6'b000100: n9452 = regs_4_17;
      6'b000010: n9452 = regs_4_17;
      6'b000001: n9452 = regs_4_17;
      default: n9452 = regs_4_17;
    endcase
  always @*
    case (n9439)
      6'b100000: n9453 = n9434;
      6'b010000: n9453 = regs_5_13;
      6'b001000: n9453 = regs_5_13;
      6'b000100: n9453 = regs_5_13;
      6'b000010: n9453 = regs_5_13;
      6'b000001: n9453 = regs_5_13;
      default: n9453 = regs_5_13;
    endcase
  always @*
    case (n9439)
      6'b100000: n9454 = n9435;
      6'b010000: n9454 = regs_5_14;
      6'b001000: n9454 = regs_5_14;
      6'b000100: n9454 = regs_5_14;
      6'b000010: n9454 = regs_5_14;
      6'b000001: n9454 = regs_5_14;
      default: n9454 = regs_5_14;
    endcase
  always @*
    case (n9439)
      6'b100000: n9455 = n9436;
      6'b010000: n9455 = regs_5_17;
      6'b001000: n9455 = regs_5_17;
      6'b000100: n9455 = regs_5_17;
      6'b000010: n9455 = regs_5_17;
      6'b000001: n9455 = regs_5_17;
      default: n9455 = regs_5_17;
    endcase
  assign n9457 = cpu_mode_old == 4'b0001;
  assign n9458 = {regs_0_8, regs_0_9, regs_0_10, regs_0_11, regs_0_12};
  assign n9459 = n9340[319:160]; // extract
  assign n9460 = n9457 ? n9458 : n9459;
  assign n9462 = cpu_mode == 4'b0001;
  assign n9463 = {regs_1_8, regs_1_9, regs_1_10, regs_1_11, regs_1_12};
  assign n9464 = n9462 ? n9463 : n9460;
  assign n9466 = cpu_mode == 4'b0000;
  assign n9468 = cpu_mode == 4'b1111;
  assign n9469 = n9466 | n9468;
  assign n9470 = ~execute_savestate;
  assign n9471 = n9470 ? regs_1_17 : n9381;
  assign n9473 = cpu_mode == 4'b0001;
  assign n9474 = ~execute_irp;
  assign n9475 = n9340[127:96]; // extract
  assign n9476 = n9474 ? regs_2_14 : n9475;
  assign n9477 = ~execute_savestate;
  assign n9478 = n9477 ? regs_2_17 : n9381;
  assign n9480 = cpu_mode == 4'b0010;
  assign n9481 = ~execute_swi;
  assign n9482 = n9340[127:96]; // extract
  assign n9483 = n9481 ? regs_3_14 : n9482;
  assign n9484 = ~execute_savestate;
  assign n9485 = n9484 ? regs_3_17 : n9381;
  assign n9487 = cpu_mode == 4'b0011;
  assign n9488 = ~execute_savestate;
  assign n9489 = n9488 ? regs_4_17 : n9381;
  assign n9491 = cpu_mode == 4'b0111;
  assign n9492 = ~execute_savestate;
  assign n9493 = n9492 ? regs_5_17 : n9381;
  assign n9495 = cpu_mode == 4'b1011;
  assign n9496 = {n9495, n9491, n9487, n9480, n9473, n9469};
  always @*
    case (n9496)
      6'b100000: n9497 = n9493;
      6'b010000: n9497 = n9489;
      6'b001000: n9497 = n9485;
      6'b000100: n9497 = n9478;
      6'b000010: n9497 = n9471;
      6'b000001: n9497 = n9381;
      default: n9497 = n9381;
    endcase
  assign n9498 = n9340[127:96]; // extract
  always @*
    case (n9496)
      6'b100000: n9499 = regs_5_14;
      6'b010000: n9499 = regs_4_14;
      6'b001000: n9499 = n9483;
      6'b000100: n9499 = n9476;
      6'b000010: n9499 = regs_1_14;
      6'b000001: n9499 = regs_0_14;
      default: n9499 = n9498;
    endcase
  assign n9500 = n9340[159:128]; // extract
  always @*
    case (n9496)
      6'b100000: n9501 = regs_5_13;
      6'b010000: n9501 = regs_4_13;
      6'b001000: n9501 = regs_3_13;
      6'b000100: n9501 = regs_2_13;
      6'b000010: n9501 = regs_1_13;
      6'b000001: n9501 = regs_0_13;
      default: n9501 = n9500;
    endcase
  assign n9502 = {n9464, n9501, n9499};
  assign n9503 = execute_switchregs ? n9497 : n9381;
  assign n9504 = n9340[319:96]; // extract
  assign n9505 = execute_switchregs ? n9502 : n9504;
  assign n9506 = n9340[575:320]; // extract
  assign n9508 = n9383 & execute_switchregs;
  assign n9509 = n9383 & execute_switchregs;
  assign n9510 = n9383 & execute_switchregs;
  assign n9511 = n9383 & execute_switchregs;
  assign n9512 = n9383 & execute_switchregs;
  assign n9513 = execute_switchregs ? n9440 : n9372;
  assign n9514 = execute_switchregs ? n9441 : n9373;
  assign n9515 = n9395 & execute_switchregs;
  assign n9516 = n9395 & execute_switchregs;
  assign n9517 = n9395 & execute_switchregs;
  assign n9518 = n9395 & execute_switchregs;
  assign n9519 = n9395 & execute_switchregs;
  assign n9520 = n9395 & execute_switchregs;
  assign n9521 = n10096 ? n9442 : regs_1_14;
  assign n9522 = n10097 ? n9443 : regs_1_17;
  assign n9523 = n10098 ? n9444 : regs_2_13;
  assign n9524 = n10099 ? n9445 : regs_2_14;
  assign n9525 = n10100 ? n9446 : regs_2_17;
  assign n9526 = n10101 ? n9447 : regs_3_13;
  assign n9527 = n10102 ? n9448 : regs_3_14;
  assign n9528 = n10103 ? n9449 : regs_3_17;
  assign n9529 = n10104 ? n9450 : regs_4_13;
  assign n9530 = n10105 ? n9451 : regs_4_14;
  assign n9531 = n10106 ? n9452 : regs_4_17;
  assign n9532 = n10107 ? n9453 : regs_5_13;
  assign n9533 = n10108 ? n9454 : regs_5_14;
  assign n9534 = n10109 ? n9455 : regs_5_17;
  assign n9535 = ~irq_disable;
  assign n9536 = n9535 & cpu_irp;
  assign n9537 = {29'b0, irq_delay};  // uext
  assign n9539 = n9537 == 32'b00000000000000000000000000000000;
  assign n9540 = n9539 & n9536;
  assign n9541 = ~irq_calc;
  assign n9542 = n9541 & n9540;
  assign n9543 = ~irq_triggerhold;
  assign n9544 = n9543 & n9542;
  assign n9546 = n9544 ? 3'b100 : irq_delay;
  assign n9547 = {29'b0, irq_delay};  // uext
  assign n9549 = $signed(n9547) > $signed(32'b00000000000000000000000000000000);
  assign n9550 = n15166 & n9549;
  assign n9551 = {29'b0, irq_delay};  // uext
  assign n9552 = {23'b0, n15165};  // uext
  assign n9553 = {1'b0, n9552};  // uext
  assign n9554 = n9551 - n9553;
  assign n9556 = $signed(n9554) > $signed(32'b00000000000000000000000000000000);
  assign n9557 = {29'b0, irq_delay};  // uext
  assign n9558 = {23'b0, n15165};  // uext
  assign n9559 = {1'b0, n9558};  // uext
  assign n9560 = n9557 - n9559;
  assign n9561 = n9560[2:0];  // trunc
  assign n9563 = n9556 ? n9561 : 3'b000;
  assign n9565 = n9556 ? irq_triggerhold : 1'b1;
  assign n9566 = n9550 ? n9563 : n9546;
  assign n9567 = n9550 ? n9565 : irq_triggerhold;
  assign n9568 = ~irq_disable;
  assign n9569 = n9568 & irq_triggerhold;
  assign n9570 = ~dma_on;
  assign n9571 = n9570 & n9569;
  assign n9572 = ~settle;
  assign n9573 = n9572 & n9571;
  assign n9575 = state_decode != 2'b00;
  assign n9577 = decode_pc - 32'b00000000000000000000000000000010;
  assign n9579 = decode_pc - 32'b00000000000000000000000000000100;
  assign n9580 = thumbmode ? n9577 : n9579;
  assign n9582 = n9863 ? 1'b0 : n9237;
  assign n9584 = n9575 ? 8'b00000000 : execute_cycles;
  assign n9585 = n9575 ? n9580 : execute_pcprev;
  assign n9588 = n9575 ? 1'b1 : 1'b0;
  assign n9590 = n9876 ? 1'b0 : n9567;
  assign n9592 = n9575 ? 1'b1 : state_execute;
  assign n9593 = ~dma_on;
  assign n9594 = n9593 & halt;
  assign n9595 = ~settle;
  assign n9596 = n9595 & n9594;
  assign n9597 = {29'b0, halt_cnt};  // uext
  assign n9599 = $signed(n9597) < $signed(32'b00000000000000000000000000000101);
  assign n9600 = {29'b0, halt_cnt};  // uext
  assign n9602 = n9600 + 32'b00000000000000000000000000000001;
  assign n9603 = n9602[2:0];  // trunc
  assign n9605 = n9599 ? n9319 : 8'b00000110;
  assign n9607 = n9599 ? n9321 : 1'b1;
  assign n9609 = n9599 ? n9603 : 3'b000;
  assign n9610 = do_step ? n9605 : n9319;
  assign n9611 = do_step ? n9607 : n9321;
  assign n9612 = n9815 ? n9609 : halt_cnt;
  assign n9614 = state_decode == 2'b10;
  assign n9615 = do_step & n9614;
  assign n9616 = ~dma_on;
  assign n9617 = n9616 & n9615;
  assign n9618 = ~settle;
  assign n9619 = n9618 & n9617;
  assign n9620 = ~jump;
  assign n9621 = n9620 & n9619;
  assign n9623 = decode_pc + 32'b00000000000000000000000000000010;
  assign n9625 = decode_pc + 32'b00000000000000000000000000000100;
  assign n9626 = thumbmode ? n9623 : n9625;
  assign n9628 = decode_pc + 32'b00000000000000000000000000001000;
  assign n9630 = decode_pc + 32'b00000000000000000000000000000100;
  assign n9632 = decode_pc + 32'b00000000000000000000000000001000;
  assign n9633 = thumbmode ? n9630 : n9632;
  assign n9636 = flag_zero ? 1'b0 : 1'b1;
  assign n9638 = decode_condition == 4'b0000;
  assign n9639 = ~flag_zero;
  assign n9642 = n9639 ? 1'b0 : 1'b1;
  assign n9644 = decode_condition == 4'b0001;
  assign n9647 = flag_carry ? 1'b0 : 1'b1;
  assign n9649 = decode_condition == 4'b0010;
  assign n9650 = ~flag_carry;
  assign n9653 = n9650 ? 1'b0 : 1'b1;
  assign n9655 = decode_condition == 4'b0011;
  assign n9658 = flag_negative ? 1'b0 : 1'b1;
  assign n9660 = decode_condition == 4'b0100;
  assign n9661 = ~flag_negative;
  assign n9664 = n9661 ? 1'b0 : 1'b1;
  assign n9666 = decode_condition == 4'b0101;
  assign n9669 = flag_v_overflow ? 1'b0 : 1'b1;
  assign n9671 = decode_condition == 4'b0110;
  assign n9672 = ~flag_v_overflow;
  assign n9675 = n9672 ? 1'b0 : 1'b1;
  assign n9677 = decode_condition == 4'b0111;
  assign n9678 = ~flag_zero;
  assign n9679 = n9678 & flag_carry;
  assign n9682 = n9679 ? 1'b0 : 1'b1;
  assign n9684 = decode_condition == 4'b1000;
  assign n9685 = ~flag_carry;
  assign n9686 = n9685 | flag_zero;
  assign n9689 = n9686 ? 1'b0 : 1'b1;
  assign n9691 = decode_condition == 4'b1001;
  assign n9692 = flag_negative == flag_v_overflow;
  assign n9695 = n9692 ? 1'b0 : 1'b1;
  assign n9697 = decode_condition == 4'b1010;
  assign n9698 = flag_negative != flag_v_overflow;
  assign n9701 = n9698 ? 1'b0 : 1'b1;
  assign n9703 = decode_condition == 4'b1011;
  assign n9704 = ~flag_zero;
  assign n9705 = flag_negative == flag_v_overflow;
  assign n9706 = n9705 & n9704;
  assign n9709 = n9706 ? 1'b0 : 1'b1;
  assign n9711 = decode_condition == 4'b1100;
  assign n9712 = flag_negative != flag_v_overflow;
  assign n9713 = flag_zero | n9712;
  assign n9716 = n9713 ? 1'b0 : 1'b1;
  assign n9718 = decode_condition == 4'b1101;
  assign n9720 = decode_condition == 4'b1110;
  assign n9721 = {n9720, n9718, n9711, n9703, n9697, n9691, n9684, n9677, n9671, n9666, n9660, n9655, n9649, n9644, n9638};
  always @*
    case (n9721)
      15'b100000000000000: n9724 = 1'b0;
      15'b010000000000000: n9724 = n9716;
      15'b001000000000000: n9724 = n9709;
      15'b000100000000000: n9724 = n9701;
      15'b000010000000000: n9724 = n9695;
      15'b000001000000000: n9724 = n9689;
      15'b000000100000000: n9724 = n9682;
      15'b000000010000000: n9724 = n9675;
      15'b000000001000000: n9724 = n9669;
      15'b000000000100000: n9724 = n9664;
      15'b000000000010000: n9724 = n9658;
      15'b000000000001000: n9724 = n9653;
      15'b000000000000100: n9724 = n9647;
      15'b000000000000010: n9724 = n9642;
      15'b000000000000001: n9724 = n9636;
      default: n9724 = 1'b1;
    endcase
  assign n9727 = {4'b0, decode_cycles};  // uext
  assign n9730 = n9724 ? 1'b1 : 1'b0;
  assign n9731 = n9747 ? n9727 : n9319;
  assign n9733 = n9748 ? 1'b1 : n9321;
  assign n9736 = n9724 ? 1'b0 : 1'b1;
  assign n9739 = n9724 ? 1'b0 : 1'b1;
  assign n9741 = decode_pc - 32'b00000000000000000000000000000010;
  assign n9743 = decode_pc - 32'b00000000000000000000000000000100;
  assign n9744 = thumbmode ? n9741 : n9743;
  assign n9746 = n9621 ? n9730 : 1'b0;
  assign n9747 = n9724 & n9621;
  assign n9748 = n9724 & n9621;
  assign n9749 = n9340[95:64]; // extract
  assign n9750 = n9621 ? n9626 : n9749;
  assign n9751 = n9621 ? n9628 : regs_plus_12;
  assign n9752 = n9621 ? n9633 : block_pc_next;
  assign n9754 = n9621 ? 8'b00000000 : execute_cycles;
  assign n9756 = n9621 ? n9736 : 1'b0;
  assign n9757 = n9621 ? decode_pc : execute_pc;
  assign n9758 = n9621 ? n9744 : execute_pcprev;
  assign n9759 = n9621 ? n9739 : state_execute;
  assign n9760 = n9621 ? decode_functions_detail : execute_functions_detail;
  assign n9761 = n9621 ? decode_datareceivetype : execute_datareceivetype;
  assign n9762 = n9621 ? decode_clearbit1 : execute_clearbit1;
  assign n9763 = n9621 ? decode_rdest : execute_rdest;
  assign n9764 = n9621 ? decode_rn_op1 : execute_rn_op1;
  assign n9765 = n9621 ? decode_rm_op2 : execute_rm_op2;
  assign n9766 = n9621 ? decode_alu_use_immi : execute_alu_use_immi;
  assign n9767 = n9621 ? decode_alu_use_shift : execute_alu_use_shift;
  assign n9768 = n9621 ? decode_immidiate : execute_immidiate;
  assign n9769 = n9621 ? decode_shiftsettings : execute_shiftsettings;
  assign n9770 = n9621 ? decode_shiftcarry : execute_shiftcarry;
  assign n9771 = n9621 ? decode_useoldcarry : execute_useoldcarry;
  assign n9772 = n9621 ? decode_updateflags : execute_updateflags;
  assign n9773 = n9621 ? decode_muladd : execute_muladd;
  assign n9774 = n9621 ? decode_mul_signed : execute_mul_signed;
  assign n9775 = n9621 ? decode_mul_useadd : execute_mul_useadd;
  assign n9776 = n9621 ? decode_mul_long : execute_mul_long;
  assign n9777 = n9621 ? decode_writeback : execute_writeback;
  assign n9778 = n9621 ? decode_switch_op : execute_switch_op;
  assign n9779 = n9621 ? decode_set_thumbmode : execute_set_thumbmode;
  assign n9780 = n9621 ? decode_branch_usereg : execute_branch_usereg;
  assign n9781 = n9621 ? decode_branch_link : execute_branch_link;
  assign n9782 = n9621 ? decode_branch_immi : execute_branch_immi;
  assign n9783 = n9621 ? decode_datatransfer_type : execute_datatransfer_type;
  assign n9784 = n9621 ? decode_datatransfer_preadd : execute_datatransfer_preadd;
  assign n9785 = n9621 ? decode_datatransfer_addup : execute_datatransfer_addup;
  assign n9786 = n9621 ? decode_datatransfer_writeback : execute_datatransfer_writeback;
  assign n9787 = n9621 ? decode_datatransfer_addvalue : execute_datatransfer_addvalue;
  assign n9788 = n9621 ? decode_datatransfer_shiftval : execute_datatransfer_shiftval;
  assign n9789 = n9621 ? decode_datatransfer_regoffset : execute_datatransfer_regoffset;
  assign n9790 = n9621 ? decode_datatransfer_swap : execute_datatransfer_swap;
  assign n9791 = n9621 ? decode_block_usermoderegs : execute_block_usermoderegs;
  assign n9792 = n9621 ? decode_block_switchmode : execute_block_switchmode;
  assign n9793 = n9621 ? decode_block_addrmod : execute_block_addrmod;
  assign n9794 = n9621 ? decode_block_endmod : execute_block_endmod;
  assign n9795 = n9621 ? decode_block_addrmod_baserlist : execute_block_addrmod_baserlist;
  assign n9796 = n9621 ? decode_block_reglist : execute_block_reglist;
  assign n9797 = n9621 ? decode_block_emptylist : execute_block_emptylist;
  assign n9798 = n9621 ? decode_psr_with_spsr : execute_psr_with_spsr;
  assign n9799 = n9621 ? decode_leaveirp : execute_leaveirp;
  assign n9800 = n9621 ? decode_leaveirp_user : execute_leaveirp_user;
  assign n9803 = n9596 ? 1'b0 : n9746;
  assign n9804 = n9596 ? n9610 : n9731;
  assign n9805 = n9596 ? n9611 : n9733;
  assign n9806 = n9340[95:64]; // extract
  assign n9807 = n9596 ? n9806 : n9750;
  assign n9808 = n9596 ? regs_plus_12 : n9751;
  assign n9809 = n9596 ? block_pc_next : n9752;
  assign n9810 = n9596 ? execute_cycles : n9754;
  assign n9812 = n9596 ? 1'b0 : n9756;
  assign n9813 = n9596 ? execute_pc : n9757;
  assign n9814 = n9596 ? execute_pcprev : n9758;
  assign n9815 = do_step & n9596;
  assign n9816 = n9596 ? state_execute : n9759;
  assign n9817 = n9596 ? execute_functions_detail : n9760;
  assign n9818 = n9596 ? execute_datareceivetype : n9761;
  assign n9819 = n9596 ? execute_clearbit1 : n9762;
  assign n9820 = n9596 ? execute_rdest : n9763;
  assign n9821 = n9596 ? execute_rn_op1 : n9764;
  assign n9822 = n9596 ? execute_rm_op2 : n9765;
  assign n9823 = n9596 ? execute_alu_use_immi : n9766;
  assign n9824 = n9596 ? execute_alu_use_shift : n9767;
  assign n9825 = n9596 ? execute_immidiate : n9768;
  assign n9826 = n9596 ? execute_shiftsettings : n9769;
  assign n9827 = n9596 ? execute_shiftcarry : n9770;
  assign n9828 = n9596 ? execute_useoldcarry : n9771;
  assign n9829 = n9596 ? execute_updateflags : n9772;
  assign n9830 = n9596 ? execute_muladd : n9773;
  assign n9831 = n9596 ? execute_mul_signed : n9774;
  assign n9832 = n9596 ? execute_mul_useadd : n9775;
  assign n9833 = n9596 ? execute_mul_long : n9776;
  assign n9834 = n9596 ? execute_writeback : n9777;
  assign n9835 = n9596 ? execute_switch_op : n9778;
  assign n9836 = n9596 ? execute_set_thumbmode : n9779;
  assign n9837 = n9596 ? execute_branch_usereg : n9780;
  assign n9838 = n9596 ? execute_branch_link : n9781;
  assign n9839 = n9596 ? execute_branch_immi : n9782;
  assign n9840 = n9596 ? execute_datatransfer_type : n9783;
  assign n9841 = n9596 ? execute_datatransfer_preadd : n9784;
  assign n9842 = n9596 ? execute_datatransfer_addup : n9785;
  assign n9843 = n9596 ? execute_datatransfer_writeback : n9786;
  assign n9844 = n9596 ? execute_datatransfer_addvalue : n9787;
  assign n9845 = n9596 ? execute_datatransfer_shiftval : n9788;
  assign n9846 = n9596 ? execute_datatransfer_regoffset : n9789;
  assign n9847 = n9596 ? execute_datatransfer_swap : n9790;
  assign n9848 = n9596 ? execute_block_usermoderegs : n9791;
  assign n9849 = n9596 ? execute_block_switchmode : n9792;
  assign n9850 = n9596 ? execute_block_addrmod : n9793;
  assign n9851 = n9596 ? execute_block_endmod : n9794;
  assign n9852 = n9596 ? execute_block_addrmod_baserlist : n9795;
  assign n9853 = n9596 ? execute_block_reglist : n9796;
  assign n9854 = n9596 ? execute_block_emptylist : n9797;
  assign n9855 = n9596 ? execute_psr_with_spsr : n9798;
  assign n9856 = n9596 ? execute_leaveirp : n9799;
  assign n9857 = n9596 ? execute_leaveirp_user : n9800;
  assign n9860 = n9573 ? 1'b0 : n9803;
  assign n9861 = n9573 ? n9319 : n9804;
  assign n9862 = n9573 ? n9321 : n9805;
  assign n9863 = n9575 & n9573;
  assign n9864 = n9340[95:64]; // extract
  assign n9865 = n9573 ? n9864 : n9807;
  assign n9866 = n9573 ? regs_plus_12 : n9808;
  assign n9867 = n9573 ? block_pc_next : n9809;
  assign n9868 = n9573 ? n9584 : n9810;
  assign n9870 = n9573 ? 1'b0 : n9812;
  assign n9871 = n9573 ? execute_pc : n9813;
  assign n9872 = n9573 ? n9585 : n9814;
  assign n9873 = n9573 ? halt_cnt : n9612;
  assign n9875 = n9573 ? n9588 : 1'b0;
  assign n9876 = n9575 & n9573;
  assign n9877 = n9573 ? n9592 : n9816;
  assign n9878 = n9573 ? execute_functions_detail : n9817;
  assign n9879 = n9573 ? execute_datareceivetype : n9818;
  assign n9880 = n9573 ? execute_clearbit1 : n9819;
  assign n9881 = n9573 ? execute_rdest : n9820;
  assign n9882 = n9573 ? execute_rn_op1 : n9821;
  assign n9883 = n9573 ? execute_rm_op2 : n9822;
  assign n9884 = n9573 ? execute_alu_use_immi : n9823;
  assign n9885 = n9573 ? execute_alu_use_shift : n9824;
  assign n9886 = n9573 ? execute_immidiate : n9825;
  assign n9887 = n9573 ? execute_shiftsettings : n9826;
  assign n9888 = n9573 ? execute_shiftcarry : n9827;
  assign n9889 = n9573 ? execute_useoldcarry : n9828;
  assign n9890 = n9573 ? execute_updateflags : n9829;
  assign n9891 = n9573 ? execute_muladd : n9830;
  assign n9892 = n9573 ? execute_mul_signed : n9831;
  assign n9893 = n9573 ? execute_mul_useadd : n9832;
  assign n9894 = n9573 ? execute_mul_long : n9833;
  assign n9895 = n9573 ? execute_writeback : n9834;
  assign n9896 = n9573 ? execute_switch_op : n9835;
  assign n9897 = n9573 ? execute_set_thumbmode : n9836;
  assign n9898 = n9573 ? execute_branch_usereg : n9837;
  assign n9899 = n9573 ? execute_branch_link : n9838;
  assign n9900 = n9573 ? execute_branch_immi : n9839;
  assign n9901 = n9573 ? execute_datatransfer_type : n9840;
  assign n9902 = n9573 ? execute_datatransfer_preadd : n9841;
  assign n9903 = n9573 ? execute_datatransfer_addup : n9842;
  assign n9904 = n9573 ? execute_datatransfer_writeback : n9843;
  assign n9905 = n9573 ? execute_datatransfer_addvalue : n9844;
  assign n9906 = n9573 ? execute_datatransfer_shiftval : n9845;
  assign n9907 = n9573 ? execute_datatransfer_regoffset : n9846;
  assign n9908 = n9573 ? execute_datatransfer_swap : n9847;
  assign n9909 = n9573 ? execute_block_usermoderegs : n9848;
  assign n9910 = n9573 ? execute_block_switchmode : n9849;
  assign n9911 = n9573 ? execute_block_addrmod : n9850;
  assign n9912 = n9573 ? execute_block_endmod : n9851;
  assign n9913 = n9573 ? execute_block_addrmod_baserlist : n9852;
  assign n9914 = n9573 ? execute_block_reglist : n9853;
  assign n9915 = n9573 ? execute_block_emptylist : n9854;
  assign n9916 = n9573 ? execute_psr_with_spsr : n9855;
  assign n9917 = n9573 ? execute_leaveirp : n9856;
  assign n9918 = n9573 ? execute_leaveirp_user : n9857;
  assign n9921 = state_execute == 1'b0;
  assign n9922 = ~execute_writeback_calc;
  assign n9924 = writeback_reg != 4'b1111;
  assign n9925 = n9922 | n9924;
  assign n9926 = calc_done & n9925;
  assign n9927 = ~branchnext;
  assign n9928 = n9927 & n9926;
  assign n9929 = {24'b0, execute_cycles};  // uext
  assign n9930 = {27'b0, execute_addcycles};  // uext
  assign n9931 = n9929 + n9930;
  assign n9932 = {29'b0, underclock};  // uext
  assign n9933 = {1'b0, n9932};  // uext
  assign n9934 = n9931 + n9933;
  assign n9935 = n9934[30:0];  // trunc
  assign n9936 = n9935[7:0];  // trunc
  assign n9939 = n9928 ? 1'b1 : 1'b0;
  assign n9940 = n9928 ? n9936 : n9319;
  assign n9942 = n9928 ? 1'b1 : n9321;
  assign n9944 = n9928 ? 1'b0 : state_execute;
  assign n9945 = {24'b0, execute_cycles};  // uext
  assign n9946 = {27'b0, execute_addcycles};  // uext
  assign n9947 = n9945 + n9946;
  assign n9948 = n9947[7:0];  // trunc
  assign n9950 = state_execute == 1'b1;
  assign n9951 = {n9950, n9921};
  always @*
    case (n9951)
      2'b10: n9953 = n9939;
      2'b01: n9953 = n9860;
      default: n9953 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9955 = n9940;
      2'b01: n9955 = n9861;
      default: n9955 = 8'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9957 = n9942;
      2'b01: n9957 = n9862;
      default: n9957 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9959 = n9237;
      2'b01: n9959 = n9582;
      default: n9959 = 1'bX;
    endcase
  assign n9960 = n9340[95:64]; // extract
  always @*
    case (n9951)
      2'b10: n9962 = n9960;
      2'b01: n9962 = n9865;
      default: n9962 = 32'bX;
    endcase
  assign n9963 = n9340[63:32]; // extract
  always @*
    case (n9951)
      2'b10: n9965 = regs_plus_12;
      2'b01: n9965 = n9866;
      default: n9965 = 32'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9967 = block_pc_next;
      2'b01: n9967 = n9867;
      default: n9967 = 32'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9969 = n9948;
      2'b01: n9969 = n9868;
      default: n9969 = 8'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9972 = 1'b0;
      2'b01: n9972 = n9870;
      default: n9972 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9974 = execute_pc;
      2'b01: n9974 = n9871;
      default: n9974 = 32'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9976 = execute_pcprev;
      2'b01: n9976 = n9872;
      default: n9976 = 32'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9978 = halt_cnt;
      2'b01: n9978 = n9873;
      default: n9978 = 3'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9981 = 1'b0;
      2'b01: n9981 = n9875;
      default: n9981 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9984 = n9567;
      2'b01: n9984 = n9590;
      default: n9984 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9986 = n9944;
      2'b01: n9986 = n9877;
      default: n9986 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9988 = execute_functions_detail;
      2'b01: n9988 = n9878;
      default: n9988 = 5'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9990 = execute_datareceivetype;
      2'b01: n9990 = n9879;
      default: n9990 = 3'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9992 = execute_clearbit1;
      2'b01: n9992 = n9880;
      default: n9992 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9994 = execute_rdest;
      2'b01: n9994 = n9881;
      default: n9994 = 4'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9996 = execute_rn_op1;
      2'b01: n9996 = n9882;
      default: n9996 = 4'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n9998 = execute_rm_op2;
      2'b01: n9998 = n9883;
      default: n9998 = 4'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10000 = execute_alu_use_immi;
      2'b01: n10000 = n9884;
      default: n10000 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10002 = execute_alu_use_shift;
      2'b01: n10002 = n9885;
      default: n10002 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10004 = execute_immidiate;
      2'b01: n10004 = n9886;
      default: n10004 = 32'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10006 = execute_shiftsettings;
      2'b01: n10006 = n9887;
      default: n10006 = 8'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10008 = execute_shiftcarry;
      2'b01: n10008 = n9888;
      default: n10008 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10010 = execute_useoldcarry;
      2'b01: n10010 = n9889;
      default: n10010 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10012 = execute_updateflags;
      2'b01: n10012 = n9890;
      default: n10012 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10014 = execute_muladd;
      2'b01: n10014 = n9891;
      default: n10014 = 4'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10016 = execute_mul_signed;
      2'b01: n10016 = n9892;
      default: n10016 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10018 = execute_mul_useadd;
      2'b01: n10018 = n9893;
      default: n10018 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10020 = execute_mul_long;
      2'b01: n10020 = n9894;
      default: n10020 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10022 = execute_writeback;
      2'b01: n10022 = n9895;
      default: n10022 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10024 = execute_switch_op;
      2'b01: n10024 = n9896;
      default: n10024 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10026 = execute_set_thumbmode;
      2'b01: n10026 = n9897;
      default: n10026 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10028 = execute_branch_usereg;
      2'b01: n10028 = n9898;
      default: n10028 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10030 = execute_branch_link;
      2'b01: n10030 = n9899;
      default: n10030 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10032 = execute_branch_immi;
      2'b01: n10032 = n9900;
      default: n10032 = 26'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10034 = execute_datatransfer_type;
      2'b01: n10034 = n9901;
      default: n10034 = 2'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10036 = execute_datatransfer_preadd;
      2'b01: n10036 = n9902;
      default: n10036 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10038 = execute_datatransfer_addup;
      2'b01: n10038 = n9903;
      default: n10038 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10040 = execute_datatransfer_writeback;
      2'b01: n10040 = n9904;
      default: n10040 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10042 = execute_datatransfer_addvalue;
      2'b01: n10042 = n9905;
      default: n10042 = 12'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10044 = execute_datatransfer_shiftval;
      2'b01: n10044 = n9906;
      default: n10044 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10046 = execute_datatransfer_regoffset;
      2'b01: n10046 = n9907;
      default: n10046 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10048 = execute_datatransfer_swap;
      2'b01: n10048 = n9908;
      default: n10048 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10050 = execute_block_usermoderegs;
      2'b01: n10050 = n9909;
      default: n10050 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10052 = execute_block_switchmode;
      2'b01: n10052 = n9910;
      default: n10052 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10054 = execute_block_addrmod;
      2'b01: n10054 = n9911;
      default: n10054 = 8'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10056 = execute_block_endmod;
      2'b01: n10056 = n9912;
      default: n10056 = 8'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10058 = execute_block_addrmod_baserlist;
      2'b01: n10058 = n9913;
      default: n10058 = 8'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10060 = execute_block_reglist;
      2'b01: n10060 = n9914;
      default: n10060 = 16'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10062 = execute_block_emptylist;
      2'b01: n10062 = n9915;
      default: n10062 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10064 = execute_psr_with_spsr;
      2'b01: n10064 = n9916;
      default: n10064 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10066 = execute_leaveirp;
      2'b01: n10066 = n9917;
      default: n10066 = 1'bX;
    endcase
  always @*
    case (n9951)
      2'b10: n10068 = execute_leaveirp_user;
      2'b01: n10068 = n9918;
      default: n10068 = 1'bX;
    endcase
  assign n10072 = gb_on ? n9953 : 1'b0;
  assign n10073 = gb_on ? n9151 : n15164;
  assign n10074 = gb_on ? n9955 : n15165;
  assign n10076 = gb_on ? n9957 : 1'b0;
  assign n10077 = gb_on ? n9959 : halt;
  assign n10078 = {n9506, n9505, n9962, n9963, n9503};
  assign n10079 = gb_on ? n10078 : regs;
  assign n10080 = gb_on ? n9965 : regs_plus_12;
  assign n10081 = gb_on ? n9967 : block_pc_next;
  assign n10082 = gb_on ? n9152 : pc;
  assign n10083 = gb_on ? n9389 : regs_0_8;
  assign n10084 = gb_on ? n9390 : regs_0_9;
  assign n10085 = gb_on ? n9391 : regs_0_10;
  assign n10086 = gb_on ? n9392 : regs_0_11;
  assign n10087 = gb_on ? n9393 : regs_0_12;
  assign n10088 = gb_on ? n9513 : regs_0_13;
  assign n10089 = gb_on ? n9514 : regs_0_14;
  assign n10090 = n9515 & gb_on;
  assign n10091 = n9516 & gb_on;
  assign n10092 = n9517 & gb_on;
  assign n10093 = n9518 & gb_on;
  assign n10094 = n9519 & gb_on;
  assign n10095 = n9520 & gb_on;
  assign n10096 = execute_switchregs & gb_on;
  assign n10097 = execute_switchregs & gb_on;
  assign n10098 = execute_switchregs & gb_on;
  assign n10099 = execute_switchregs & gb_on;
  assign n10100 = execute_switchregs & gb_on;
  assign n10101 = execute_switchregs & gb_on;
  assign n10102 = execute_switchregs & gb_on;
  assign n10103 = execute_switchregs & gb_on;
  assign n10104 = execute_switchregs & gb_on;
  assign n10105 = execute_switchregs & gb_on;
  assign n10106 = execute_switchregs & gb_on;
  assign n10107 = execute_switchregs & gb_on;
  assign n10108 = execute_switchregs & gb_on;
  assign n10109 = execute_switchregs & gb_on;
  assign n10110 = gb_on ? n9229 : decode_cycles;
  assign n10111 = gb_on ? n9969 : execute_cycles;
  assign n10112 = gb_on ? n9172 : nextopcodeaccessseq16;
  assign n10113 = gb_on ? n9182 : nextopcodeaccessseq32;
  assign n10114 = gb_on ? n9153 : wait_fetch;
  assign n10115 = gb_on ? n9154 : skip_pending_fetch;
  assign n10116 = gb_on ? n9155 : fetch_ack;
  assign n10117 = gb_on ? n9158 : fetch_available;
  assign n10118 = gb_on ? n9159 : fetch_data;
  assign n10119 = gb_on ? n9231 : decode_request;
  assign n10120 = gb_on ? n9232 : decode_data;
  assign n10121 = gb_on ? n9233 : decode_pc;
  assign n10122 = gb_on ? n9235 : state_decode;
  assign n10124 = gb_on ? n9972 : 1'b0;
  assign n10125 = gb_on ? n9974 : execute_pc;
  assign n10126 = gb_on ? n9976 : execute_pcprev;
  assign n10127 = gb_on ? n9978 : halt_cnt;
  assign n10128 = gb_on ? n9981 : irq_calc;
  assign n10129 = gb_on ? n9566 : irq_delay;
  assign n10130 = gb_on ? n9984 : irq_triggerhold;
  assign n10131 = gb_on ? n9986 : state_execute;
  assign n10132 = gb_on ? n9988 : execute_functions_detail;
  assign n10133 = gb_on ? n9990 : execute_datareceivetype;
  assign n10134 = gb_on ? n9992 : execute_clearbit1;
  assign n10135 = gb_on ? n9994 : execute_rdest;
  assign n10136 = gb_on ? n9996 : execute_rn_op1;
  assign n10137 = gb_on ? n9998 : execute_rm_op2;
  assign n10138 = gb_on ? n10000 : execute_alu_use_immi;
  assign n10139 = gb_on ? n10002 : execute_alu_use_shift;
  assign n10140 = gb_on ? n10004 : execute_immidiate;
  assign n10141 = gb_on ? n10006 : execute_shiftsettings;
  assign n10142 = gb_on ? n10008 : execute_shiftcarry;
  assign n10143 = gb_on ? n10010 : execute_useoldcarry;
  assign n10144 = gb_on ? n10012 : execute_updateflags;
  assign n10145 = gb_on ? n10014 : execute_muladd;
  assign n10146 = gb_on ? n10016 : execute_mul_signed;
  assign n10147 = gb_on ? n10018 : execute_mul_useadd;
  assign n10148 = gb_on ? n10020 : execute_mul_long;
  assign n10149 = gb_on ? n10022 : execute_writeback;
  assign n10150 = gb_on ? n10024 : execute_switch_op;
  assign n10151 = gb_on ? n10026 : execute_set_thumbmode;
  assign n10152 = gb_on ? n10028 : execute_branch_usereg;
  assign n10153 = gb_on ? n10030 : execute_branch_link;
  assign n10154 = gb_on ? n10032 : execute_branch_immi;
  assign n10155 = gb_on ? n10034 : execute_datatransfer_type;
  assign n10156 = gb_on ? n10036 : execute_datatransfer_preadd;
  assign n10157 = gb_on ? n10038 : execute_datatransfer_addup;
  assign n10158 = gb_on ? n10040 : execute_datatransfer_writeback;
  assign n10159 = gb_on ? n10042 : execute_datatransfer_addvalue;
  assign n10160 = gb_on ? n10044 : execute_datatransfer_shiftval;
  assign n10161 = gb_on ? n10046 : execute_datatransfer_regoffset;
  assign n10162 = gb_on ? n10048 : execute_datatransfer_swap;
  assign n10163 = gb_on ? n10050 : execute_block_usermoderegs;
  assign n10164 = gb_on ? n10052 : execute_block_switchmode;
  assign n10165 = gb_on ? n10054 : execute_block_addrmod;
  assign n10166 = gb_on ? n10056 : execute_block_endmod;
  assign n10167 = gb_on ? n10058 : execute_block_addrmod_baserlist;
  assign n10168 = gb_on ? n10060 : execute_block_reglist;
  assign n10169 = gb_on ? n10062 : execute_block_emptylist;
  assign n10170 = gb_on ? n10064 : execute_psr_with_spsr;
  assign n10171 = gb_on ? n10066 : execute_leaveirp;
  assign n10172 = gb_on ? n10068 : execute_leaveirp_user;
  assign n10173 = gb_on ? n9160 : bus_fetch_adr;
  assign n10174 = gb_on ? n9161 : bus_fetch_rnw;
  assign n10175 = gb_on ? n9162 : bus_fetch_acc;
  assign n10178 = reset ? 1'b0 : n10072;
  assign n10180 = reset ? n15164 : n10073;
  assign n10181 = reset ? n15165 : n10074;
  assign n10183 = reset ? 1'b0 : n10076;
  assign n10185 = reset ? savestate_halt : n10077;
  assign n10186 = {n9040, n9041, n9042, n9043, n9044, n9045, n9046, n9047, n9048, n9049, n9050, n9051, n9052, n9053, n9054, n9055, n9056, n9057};
  assign n10187 = reset ? n10186 : n10079;
  assign n10188 = reset ? regs_plus_12 : n10080;
  assign n10189 = reset ? block_pc_next : n10081;
  assign n10190 = reset ? savestate_pc : n10082;
  assign n10191 = reset ? savestate_regs_0_8 : n10083;
  assign n10192 = reset ? savestate_regs_0_9 : n10084;
  assign n10193 = reset ? savestate_regs_0_10 : n10085;
  assign n10194 = reset ? savestate_regs_0_11 : n10086;
  assign n10195 = reset ? savestate_regs_0_12 : n10087;
  assign n10196 = reset ? savestate_regs_0_13 : n10088;
  assign n10197 = reset ? savestate_regs_0_14 : n10089;
  assign n10198 = reset ? savestate_regs_1_8 : n9402;
  assign n10199 = reset ? savestate_regs_1_9 : n9403;
  assign n10200 = reset ? savestate_regs_1_10 : n9404;
  assign n10201 = reset ? savestate_regs_1_11 : n9405;
  assign n10202 = reset ? savestate_regs_1_12 : n9406;
  assign n10203 = reset ? savestate_regs_1_13 : n9407;
  assign n10204 = reset ? savestate_regs_1_14 : n9521;
  assign n10205 = reset ? savestate_regs_1_17 : n9522;
  assign n10206 = reset ? savestate_regs_2_13 : n9523;
  assign n10207 = reset ? savestate_regs_2_14 : n9524;
  assign n10208 = reset ? savestate_regs_2_17 : n9525;
  assign n10209 = reset ? savestate_regs_3_13 : n9526;
  assign n10210 = reset ? savestate_regs_3_14 : n9527;
  assign n10211 = reset ? savestate_regs_3_17 : n9528;
  assign n10212 = reset ? savestate_regs_4_13 : n9529;
  assign n10213 = reset ? savestate_regs_4_14 : n9530;
  assign n10214 = reset ? savestate_regs_4_17 : n9531;
  assign n10215 = reset ? savestate_regs_5_13 : n9532;
  assign n10216 = reset ? savestate_regs_5_14 : n9533;
  assign n10217 = reset ? savestate_regs_5_17 : n9534;
  assign n10218 = reset ? decode_cycles : n10110;
  assign n10219 = reset ? execute_cycles : n10111;
  assign n10220 = reset ? nextopcodeaccessseq16 : n10112;
  assign n10221 = reset ? nextopcodeaccessseq32 : n10113;
  assign n10223 = reset ? 1'b0 : n10114;
  assign n10225 = reset ? 1'b0 : n10115;
  assign n10227 = reset ? 1'b0 : n10116;
  assign n10229 = reset ? 1'b0 : n10117;
  assign n10230 = reset ? fetch_data : n10118;
  assign n10232 = reset ? 1'b1 : n10119;
  assign n10233 = reset ? decode_data : n10120;
  assign n10234 = reset ? decode_pc : n10121;
  assign n10236 = reset ? 2'b00 : n10122;
  assign n10238 = reset ? 1'b0 : n10124;
  assign n10240 = reset ? execute_pc : n10125;
  assign n10241 = reset ? execute_pcprev : n10126;
  assign n10242 = reset ? halt_cnt : n10127;
  assign n10243 = reset ? irq_calc : n10128;
  assign n10244 = reset ? irq_delay : n10129;
  assign n10245 = reset ? irq_triggerhold : n10130;
  assign n10247 = reset ? 1'b0 : n10131;
  assign n10248 = reset ? execute_functions_detail : n10132;
  assign n10249 = reset ? execute_datareceivetype : n10133;
  assign n10250 = reset ? execute_clearbit1 : n10134;
  assign n10251 = reset ? execute_rdest : n10135;
  assign n10252 = reset ? execute_rn_op1 : n10136;
  assign n10253 = reset ? execute_rm_op2 : n10137;
  assign n10254 = reset ? execute_alu_use_immi : n10138;
  assign n10255 = reset ? execute_alu_use_shift : n10139;
  assign n10256 = reset ? execute_immidiate : n10140;
  assign n10257 = reset ? execute_shiftsettings : n10141;
  assign n10258 = reset ? execute_shiftcarry : n10142;
  assign n10259 = reset ? execute_useoldcarry : n10143;
  assign n10260 = reset ? execute_updateflags : n10144;
  assign n10261 = reset ? execute_muladd : n10145;
  assign n10262 = reset ? execute_mul_signed : n10146;
  assign n10263 = reset ? execute_mul_useadd : n10147;
  assign n10264 = reset ? execute_mul_long : n10148;
  assign n10265 = reset ? execute_writeback : n10149;
  assign n10266 = reset ? execute_switch_op : n10150;
  assign n10267 = reset ? execute_set_thumbmode : n10151;
  assign n10268 = reset ? execute_branch_usereg : n10152;
  assign n10269 = reset ? execute_branch_link : n10153;
  assign n10270 = reset ? execute_branch_immi : n10154;
  assign n10271 = reset ? execute_datatransfer_type : n10155;
  assign n10272 = reset ? execute_datatransfer_preadd : n10156;
  assign n10273 = reset ? execute_datatransfer_addup : n10157;
  assign n10274 = reset ? execute_datatransfer_writeback : n10158;
  assign n10275 = reset ? execute_datatransfer_addvalue : n10159;
  assign n10276 = reset ? execute_datatransfer_shiftval : n10160;
  assign n10277 = reset ? execute_datatransfer_regoffset : n10161;
  assign n10278 = reset ? execute_datatransfer_swap : n10162;
  assign n10279 = reset ? execute_block_usermoderegs : n10163;
  assign n10280 = reset ? execute_block_switchmode : n10164;
  assign n10281 = reset ? execute_block_addrmod : n10165;
  assign n10282 = reset ? execute_block_endmod : n10166;
  assign n10283 = reset ? execute_block_addrmod_baserlist : n10167;
  assign n10284 = reset ? execute_block_reglist : n10168;
  assign n10285 = reset ? execute_block_emptylist : n10169;
  assign n10286 = reset ? execute_psr_with_spsr : n10170;
  assign n10287 = reset ? execute_leaveirp : n10171;
  assign n10288 = reset ? execute_leaveirp_user : n10172;
  assign n10289 = reset ? bus_fetch_adr : n10173;
  assign n10290 = reset ? bus_fetch_rnw : n10174;
  assign n10291 = reset ? bus_fetch_acc : n10175;
  assign n10397_decode_functions = n15398;
  assign n10418 = decode_data[27:0]; // extract
  assign n10419 = decode_data[0]; // extract
  assign n10422 = n10419 ? 4'b0001 : 4'b0000;
  assign n10424 = decode_data[8]; // extract
  assign n10427 = n10424 ? 4'b0001 : 4'b0000;
  assign n10429 = decode_data[1]; // extract
  assign n10430 = {28'b0, n10422};  // uext
  assign n10432 = n10430 + 32'b00000000000000000000000000000001;
  assign n10433 = n10432[3:0];  // trunc
  assign n10434 = n10429 ? n10433 : n10422;
  assign n10435 = decode_data[9]; // extract
  assign n10436 = {28'b0, n10427};  // uext
  assign n10438 = n10436 + 32'b00000000000000000000000000000001;
  assign n10439 = n10438[3:0];  // trunc
  assign n10440 = n10435 ? n10439 : n10427;
  assign n10441 = decode_data[2]; // extract
  assign n10442 = {28'b0, n10434};  // uext
  assign n10444 = n10442 + 32'b00000000000000000000000000000001;
  assign n10445 = n10444[3:0];  // trunc
  assign n10446 = n10441 ? n10445 : n10434;
  assign n10447 = decode_data[10]; // extract
  assign n10448 = {28'b0, n10440};  // uext
  assign n10450 = n10448 + 32'b00000000000000000000000000000001;
  assign n10451 = n10450[3:0];  // trunc
  assign n10452 = n10447 ? n10451 : n10440;
  assign n10453 = decode_data[3]; // extract
  assign n10454 = {28'b0, n10446};  // uext
  assign n10456 = n10454 + 32'b00000000000000000000000000000001;
  assign n10457 = n10456[3:0];  // trunc
  assign n10458 = n10453 ? n10457 : n10446;
  assign n10459 = decode_data[11]; // extract
  assign n10460 = {28'b0, n10452};  // uext
  assign n10462 = n10460 + 32'b00000000000000000000000000000001;
  assign n10463 = n10462[3:0];  // trunc
  assign n10464 = n10459 ? n10463 : n10452;
  assign n10465 = decode_data[4]; // extract
  assign n10466 = {28'b0, n10458};  // uext
  assign n10468 = n10466 + 32'b00000000000000000000000000000001;
  assign n10469 = n10468[3:0];  // trunc
  assign n10470 = n10465 ? n10469 : n10458;
  assign n10471 = decode_data[12]; // extract
  assign n10472 = {28'b0, n10464};  // uext
  assign n10474 = n10472 + 32'b00000000000000000000000000000001;
  assign n10475 = n10474[3:0];  // trunc
  assign n10476 = n10471 ? n10475 : n10464;
  assign n10477 = decode_data[5]; // extract
  assign n10478 = {28'b0, n10470};  // uext
  assign n10480 = n10478 + 32'b00000000000000000000000000000001;
  assign n10481 = n10480[3:0];  // trunc
  assign n10482 = n10477 ? n10481 : n10470;
  assign n10483 = decode_data[13]; // extract
  assign n10484 = {28'b0, n10476};  // uext
  assign n10486 = n10484 + 32'b00000000000000000000000000000001;
  assign n10487 = n10486[3:0];  // trunc
  assign n10488 = n10483 ? n10487 : n10476;
  assign n10489 = decode_data[6]; // extract
  assign n10490 = {28'b0, n10482};  // uext
  assign n10492 = n10490 + 32'b00000000000000000000000000000001;
  assign n10493 = n10492[3:0];  // trunc
  assign n10494 = n10489 ? n10493 : n10482;
  assign n10495 = decode_data[14]; // extract
  assign n10496 = {28'b0, n10488};  // uext
  assign n10498 = n10496 + 32'b00000000000000000000000000000001;
  assign n10499 = n10498[3:0];  // trunc
  assign n10500 = n10495 ? n10499 : n10488;
  assign n10501 = decode_data[7]; // extract
  assign n10502 = {28'b0, n10494};  // uext
  assign n10504 = n10502 + 32'b00000000000000000000000000000001;
  assign n10505 = n10504[3:0];  // trunc
  assign n10506 = n10501 ? n10505 : n10494;
  assign n10507 = decode_data[15]; // extract
  assign n10508 = {28'b0, n10500};  // uext
  assign n10510 = n10508 + 32'b00000000000000000000000000000001;
  assign n10511 = n10510[3:0];  // trunc
  assign n10512 = n10507 ? n10511 : n10500;
  assign n10513 = ~thumbmode;
  assign n10514 = decode_data[31:28]; // extract
  assign n10515 = decode_data[27:25]; // extract
  assign n10516 = decode_data[24:21]; // extract
  assign n10517 = decode_data[7:4]; // extract
  assign n10518 = {28'b0, n10515};  // uext
  assign n10519 = decode_data[24:8]; // extract
  assign n10521 = n10519 == 17'b10010111111111111;
  assign n10524 = n10521 ? 4'b0000 : 4'b0001;
  assign n10526 = n10517 == 4'b0001;
  assign n10528 = $unsigned(n10516) >= $unsigned(4'b1000);
  assign n10530 = $unsigned(n10516) >= $unsigned(4'b0100);
  assign n10533 = n10530 ? 4'b0011 : 4'b0100;
  assign n10535 = n10528 ? 4'b0010 : n10533;
  assign n10537 = n10517 == 4'b1001;
  assign n10538 = decode_data[22]; // extract
  assign n10541 = n10538 ? 4'b0110 : 4'b0101;
  assign n10543 = n10517 == 4'b1011;
  assign n10545 = n10517 == 4'b1101;
  assign n10546 = n10543 | n10545;
  assign n10548 = n10517 == 4'b1111;
  assign n10549 = n10546 | n10548;
  assign n10550 = {n10549, n10537, n10526};
  always @*
    case (n10550)
      3'b100: n10552 = n10541;
      3'b010: n10552 = n10535;
      3'b001: n10552 = n10524;
      default: n10552 = 4'b0001;
    endcase
  assign n10554 = n10518 == 31'b0000000000000000000000000000000;
  assign n10556 = n10518 == 31'b0000000000000000000000000000001;
  assign n10558 = n10518 == 31'b0000000000000000000000000000010;
  assign n10560 = n10518 == 31'b0000000000000000000000000000011;
  assign n10561 = n10558 | n10560;
  assign n10563 = n10518 == 31'b0000000000000000000000000000100;
  assign n10565 = n10518 == 31'b0000000000000000000000000000101;
  assign n10567 = n10518 == 31'b0000000000000000000000000000111;
  assign n10568 = {n10567, n10565, n10563, n10561, n10556, n10554};
  always @*
    case (n10568)
      6'b100000: n10574 = 4'b1010;
      6'b010000: n10574 = 4'b1001;
      6'b001000: n10574 = 4'b1000;
      6'b000100: n10574 = 4'b0111;
      6'b000010: n10574 = 4'b0001;
      6'b000001: n10574 = n10552;
      default: n10574 = n10397_decode_functions;
    endcase
  assign n10575 = decode_data[15:13]; // extract
  assign n10576 = {28'b0, n10575};  // uext
  assign n10577 = decode_data[12:11]; // extract
  assign n10579 = n10577 == 2'b11;
  assign n10581 = decode_data[10]; // extract
  assign n10582 = decode_data[9]; // extract
  assign n10585 = n10582 ? 4'b0010 : 4'b0100;
  assign n10587 = decode_data[5:3]; // extract
  assign n10589 = {1'b0, n10587};
  assign n10590 = decode_data[2:0]; // extract
  assign n10592 = {1'b0, n10590};
  assign n10593 = decode_data[10]; // extract
  assign n10594 = decode_data[8:6]; // extract
  assign n10596 = {9'b000000000, n10594};
  assign n10598 = decode_data[8:6]; // extract
  assign n10600 = {1'b0, n10598};
  assign n10601 = {8'b00000000, n10600};
  assign n10602 = n10593 ? n10596 : n10601;
  assign n10608 = decode_data[2:0]; // extract
  assign n10610 = {1'b0, n10608};
  assign n10611 = decode_data[10:6]; // extract
  assign n10612 = decode_data[12:11]; // extract
  assign n10614 = decode_data[5:3]; // extract
  assign n10616 = {1'b0, n10614};
  assign n10617 = {2'b00, 1'b0, 4'b1101, 1'b1, 4'b0000, n10610, n10611, n10612, 1'b0, n10616};
  assign n10618 = {2'b00, n10581, n10585, 1'b1, n10589, n10592, n10602};
  assign n10619 = n10579 ? n10618 : n10617;
  assign n10621 = n10576 == 31'b0000000000000000000000000000000;
  assign n10624 = decode_data[12:11]; // extract
  assign n10627 = n10624 == 2'b00;
  assign n10630 = n10624 == 2'b01;
  assign n10633 = n10624 == 2'b10;
  assign n10636 = n10624 == 2'b11;
  assign n10637 = {n10636, n10633, n10630, n10627};
  assign n10638 = decode_data[24:21]; // extract
  always @*
    case (n10637)
      4'b1000: n10639 = 4'b0010;
      4'b0100: n10639 = 4'b0100;
      4'b0010: n10639 = 4'b1010;
      4'b0001: n10639 = 4'b1101;
      default: n10639 = n10638;
    endcase
  assign n10641 = decode_data[10:8]; // extract
  assign n10643 = {1'b0, n10641};
  assign n10644 = decode_data[10:8]; // extract
  assign n10646 = {1'b0, n10644};
  assign n10647 = decode_data[7:0]; // extract
  assign n10649 = {4'b0000, n10647};
  assign n10651 = n10576 == 31'b0000000000000000000000000000001;
  assign n10652 = decode_data[12:10]; // extract
  assign n10653 = {28'b0, n10652};  // uext
  assign n10657 = decode_data[2:0]; // extract
  assign n10659 = {1'b0, n10657};
  assign n10660 = decode_data[2:0]; // extract
  assign n10662 = {1'b0, n10660};
  assign n10663 = decode_data[5:3]; // extract
  assign n10665 = {9'b000000000, n10663};
  assign n10666 = decode_data[9:6]; // extract
  assign n10669 = n10666 == 4'b0000;
  assign n10672 = n10666 == 4'b0001;
  assign n10674 = decode_data[5:3]; // extract
  assign n10676 = {1'b0, n10674};
  assign n10678 = {n10676, 4'b0001};
  assign n10680 = {n10678, 1'b0};
  assign n10681 = decode_data[2:0]; // extract
  assign n10682 = {n10680, n10681};
  assign n10684 = n10666 == 4'b0010;
  assign n10686 = decode_data[5:3]; // extract
  assign n10688 = {1'b0, n10686};
  assign n10690 = {n10688, 4'b0011};
  assign n10692 = {n10690, 1'b0};
  assign n10693 = decode_data[2:0]; // extract
  assign n10694 = {n10692, n10693};
  assign n10696 = n10666 == 4'b0011;
  assign n10698 = decode_data[5:3]; // extract
  assign n10700 = {1'b0, n10698};
  assign n10702 = {n10700, 4'b0101};
  assign n10704 = {n10702, 1'b0};
  assign n10705 = decode_data[2:0]; // extract
  assign n10706 = {n10704, n10705};
  assign n10708 = n10666 == 4'b0100;
  assign n10711 = n10666 == 4'b0101;
  assign n10714 = n10666 == 4'b0110;
  assign n10716 = decode_data[5:3]; // extract
  assign n10718 = {1'b0, n10716};
  assign n10720 = {n10718, 4'b0111};
  assign n10722 = {n10720, 1'b0};
  assign n10723 = decode_data[2:0]; // extract
  assign n10724 = {n10722, n10723};
  assign n10726 = n10666 == 4'b0111;
  assign n10729 = n10666 == 4'b1000;
  assign n10733 = decode_data[5:3]; // extract
  assign n10735 = {1'b0, n10733};
  assign n10737 = n10666 == 4'b1001;
  assign n10740 = n10666 == 4'b1010;
  assign n10743 = n10666 == 4'b1011;
  assign n10746 = n10666 == 4'b1100;
  assign n10749 = decode_data[2:0]; // extract
  assign n10751 = {1'b0, n10749};
  assign n10753 = n10666 == 4'b1101;
  assign n10756 = n10666 == 4'b1110;
  assign n10759 = n10666 == 4'b1111;
  assign n10760 = {n10759, n10756, n10753, n10746, n10743, n10740, n10737, n10729, n10726, n10714, n10711, n10708, n10696, n10684, n10672, n10669};
  always @*
    case (n10760)
      16'b1000000000000000: n10763 = 4'b0001;
      16'b0100000000000000: n10763 = 4'b0001;
      16'b0010000000000000: n10763 = 4'b0100;
      16'b0001000000000000: n10763 = 4'b0001;
      16'b0000100000000000: n10763 = 4'b0001;
      16'b0000010000000000: n10763 = 4'b0001;
      16'b0000001000000000: n10763 = 4'b0001;
      16'b0000000100000000: n10763 = 4'b0001;
      16'b0000000010000000: n10763 = 4'b0001;
      16'b0000000001000000: n10763 = 4'b0001;
      16'b0000000000100000: n10763 = 4'b0001;
      16'b0000000000010000: n10763 = 4'b0001;
      16'b0000000000001000: n10763 = 4'b0001;
      16'b0000000000000100: n10763 = 4'b0001;
      16'b0000000000000010: n10763 = 4'b0001;
      16'b0000000000000001: n10763 = 4'b0001;
      default: n10763 = 4'b0001;
    endcase
  assign n10765 = n10682[3:0]; // extract
  assign n10766 = n10694[3:0]; // extract
  assign n10767 = n10706[3:0]; // extract
  assign n10768 = n10724[3:0]; // extract
  assign n10769 = n10732[3:0]; // extract
  assign n10770 = n10665[3:0]; // extract
  always @*
    case (n10760)
      16'b1000000000000000: n10771 = n10770;
      16'b0100000000000000: n10771 = n10770;
      16'b0010000000000000: n10771 = n10770;
      16'b0001000000000000: n10771 = n10770;
      16'b0000100000000000: n10771 = n10770;
      16'b0000010000000000: n10771 = n10770;
      16'b0000001000000000: n10771 = n10769;
      16'b0000000100000000: n10771 = n10770;
      16'b0000000010000000: n10771 = n10768;
      16'b0000000001000000: n10771 = n10770;
      16'b0000000000100000: n10771 = n10770;
      16'b0000000000010000: n10771 = n10767;
      16'b0000000000001000: n10771 = n10766;
      16'b0000000000000100: n10771 = n10765;
      16'b0000000000000010: n10771 = n10770;
      16'b0000000000000001: n10771 = n10770;
      default: n10771 = n10770;
    endcase
  assign n10772 = n10682[7:4]; // extract
  assign n10773 = n10694[7:4]; // extract
  assign n10774 = n10706[7:4]; // extract
  assign n10775 = n10724[7:4]; // extract
  assign n10776 = n10732[7:4]; // extract
  assign n10777 = n10665[7:4]; // extract
  always @*
    case (n10760)
      16'b1000000000000000: n10778 = n10777;
      16'b0100000000000000: n10778 = n10777;
      16'b0010000000000000: n10778 = 4'b1001;
      16'b0001000000000000: n10778 = n10777;
      16'b0000100000000000: n10778 = n10777;
      16'b0000010000000000: n10778 = n10777;
      16'b0000001000000000: n10778 = n10776;
      16'b0000000100000000: n10778 = n10777;
      16'b0000000010000000: n10778 = n10775;
      16'b0000000001000000: n10778 = n10777;
      16'b0000000000100000: n10778 = n10777;
      16'b0000000000010000: n10778 = n10774;
      16'b0000000000001000: n10778 = n10773;
      16'b0000000000000100: n10778 = n10772;
      16'b0000000000000010: n10778 = n10777;
      16'b0000000000000001: n10778 = n10777;
      default: n10778 = n10777;
    endcase
  assign n10779 = n10682[11:8]; // extract
  assign n10780 = n10694[11:8]; // extract
  assign n10781 = n10706[11:8]; // extract
  assign n10782 = n10724[11:8]; // extract
  assign n10783 = n10732[11:8]; // extract
  assign n10784 = n10665[11:8]; // extract
  always @*
    case (n10760)
      16'b1000000000000000: n10785 = n10784;
      16'b0100000000000000: n10785 = n10784;
      16'b0010000000000000: n10785 = n10751;
      16'b0001000000000000: n10785 = n10784;
      16'b0000100000000000: n10785 = n10784;
      16'b0000010000000000: n10785 = n10784;
      16'b0000001000000000: n10785 = n10783;
      16'b0000000100000000: n10785 = n10784;
      16'b0000000010000000: n10785 = n10782;
      16'b0000000001000000: n10785 = n10784;
      16'b0000000000100000: n10785 = n10784;
      16'b0000000000010000: n10785 = n10781;
      16'b0000000000001000: n10785 = n10780;
      16'b0000000000000100: n10785 = n10779;
      16'b0000000000000010: n10785 = n10784;
      16'b0000000000000001: n10785 = n10784;
      default: n10785 = n10784;
    endcase
  always @*
    case (n10760)
      16'b1000000000000000: n10786 = n10659;
      16'b0100000000000000: n10786 = n10659;
      16'b0010000000000000: n10786 = n10659;
      16'b0001000000000000: n10786 = n10659;
      16'b0000100000000000: n10786 = n10659;
      16'b0000010000000000: n10786 = n10659;
      16'b0000001000000000: n10786 = n10735;
      16'b0000000100000000: n10786 = n10659;
      16'b0000000010000000: n10786 = n10659;
      16'b0000000001000000: n10786 = n10659;
      16'b0000000000100000: n10786 = n10659;
      16'b0000000000010000: n10786 = n10659;
      16'b0000000000001000: n10786 = n10659;
      16'b0000000000000100: n10786 = n10659;
      16'b0000000000000010: n10786 = n10659;
      16'b0000000000000001: n10786 = n10659;
      default: n10786 = n10659;
    endcase
  assign n10787 = n10747[0]; // extract
  always @*
    case (n10760)
      16'b1000000000000000: n10788 = 1'b1;
      16'b0100000000000000: n10788 = 1'b1;
      16'b0010000000000000: n10788 = n10787;
      16'b0001000000000000: n10788 = 1'b1;
      16'b0000100000000000: n10788 = 1'b1;
      16'b0000010000000000: n10788 = 1'b1;
      16'b0000001000000000: n10788 = 1'b1;
      16'b0000000100000000: n10788 = 1'b1;
      16'b0000000010000000: n10788 = 1'b1;
      16'b0000000001000000: n10788 = 1'b1;
      16'b0000000000100000: n10788 = 1'b1;
      16'b0000000000010000: n10788 = 1'b1;
      16'b0000000000001000: n10788 = 1'b1;
      16'b0000000000000100: n10788 = 1'b1;
      16'b0000000000000010: n10788 = 1'b1;
      16'b0000000000000001: n10788 = 1'b1;
      default: n10788 = 1'b1;
    endcase
  assign n10789 = n10747[4:1]; // extract
  assign n10790 = decode_data[24:21]; // extract
  always @*
    case (n10760)
      16'b1000000000000000: n10791 = 4'b1111;
      16'b0100000000000000: n10791 = 4'b1110;
      16'b0010000000000000: n10791 = n10789;
      16'b0001000000000000: n10791 = 4'b1100;
      16'b0000100000000000: n10791 = 4'b1011;
      16'b0000010000000000: n10791 = 4'b1010;
      16'b0000001000000000: n10791 = 4'b0011;
      16'b0000000100000000: n10791 = 4'b1000;
      16'b0000000010000000: n10791 = 4'b1101;
      16'b0000000001000000: n10791 = 4'b0110;
      16'b0000000000100000: n10791 = 4'b0101;
      16'b0000000000010000: n10791 = 4'b1101;
      16'b0000000000001000: n10791 = 4'b1101;
      16'b0000000000000100: n10791 = 4'b1101;
      16'b0000000000000010: n10791 = 4'b0001;
      16'b0000000000000001: n10791 = 4'b0000;
      default: n10791 = n10790;
    endcase
  assign n10792 = n10747[5]; // extract
  always @*
    case (n10760)
      16'b1000000000000000: n10793 = 1'b0;
      16'b0100000000000000: n10793 = 1'b0;
      16'b0010000000000000: n10793 = n10792;
      16'b0001000000000000: n10793 = 1'b0;
      16'b0000100000000000: n10793 = 1'b0;
      16'b0000010000000000: n10793 = 1'b0;
      16'b0000001000000000: n10793 = 1'b1;
      16'b0000000100000000: n10793 = 1'b0;
      16'b0000000010000000: n10793 = 1'b0;
      16'b0000000001000000: n10793 = 1'b0;
      16'b0000000000100000: n10793 = 1'b0;
      16'b0000000000010000: n10793 = 1'b0;
      16'b0000000000001000: n10793 = 1'b0;
      16'b0000000000000100: n10793 = 1'b0;
      16'b0000000000000010: n10793 = 1'b0;
      16'b0000000000000001: n10793 = 1'b0;
      default: n10793 = 1'b0;
    endcase
  assign n10794 = n10747[7:6]; // extract
  always @*
    case (n10760)
      16'b1000000000000000: n10795 = 2'b00;
      16'b0100000000000000: n10795 = 2'b00;
      16'b0010000000000000: n10795 = n10794;
      16'b0001000000000000: n10795 = 2'b00;
      16'b0000100000000000: n10795 = 2'b00;
      16'b0000010000000000: n10795 = 2'b00;
      16'b0000001000000000: n10795 = 2'b00;
      16'b0000000100000000: n10795 = 2'b00;
      16'b0000000010000000: n10795 = 2'b00;
      16'b0000000001000000: n10795 = 2'b00;
      16'b0000000000100000: n10795 = 2'b00;
      16'b0000000000010000: n10795 = 2'b00;
      16'b0000000000001000: n10795 = 2'b00;
      16'b0000000000000100: n10795 = 2'b00;
      16'b0000000000000010: n10795 = 2'b00;
      16'b0000000000000001: n10795 = 2'b00;
      default: n10795 = 2'b00;
    endcase
  assign n10799 = n10653 == 31'b0000000000000000000000000000000;
  assign n10803 = decode_data[2:0]; // extract
  assign n10805 = {1'b0, n10803};
  assign n10806 = decode_data[2:0]; // extract
  assign n10808 = {1'b0, n10806};
  assign n10809 = decode_data[5:3]; // extract
  assign n10811 = {9'b000000000, n10809};
  assign n10812 = decode_data[9:6]; // extract
  assign n10816 = n10812 == 4'b0001;
  assign n10821 = n10812 == 4'b0010;
  assign n10827 = n10812 == 4'b0011;
  assign n10832 = n10812 == 4'b0101;
  assign n10838 = n10812 == 4'b0110;
  assign n10845 = n10812 == 4'b0111;
  assign n10848 = n10812 == 4'b1000;
  assign n10852 = n10812 == 4'b1001;
  assign n10857 = n10812 == 4'b1010;
  assign n10863 = n10812 == 4'b1011;
  assign n10865 = n10812 == 4'b1100;
  assign n10868 = n10812 == 4'b1101;
  assign n10869 = {n10868, n10865, n10863, n10857, n10852, n10848, n10845, n10838, n10832, n10827, n10821, n10816};
  always @*
    case (n10869)
      12'b100000000000: n10873 = 4'b0000;
      12'b010000000000: n10873 = 4'b0000;
      12'b001000000000: n10873 = 4'b0001;
      12'b000100000000: n10873 = 4'b0001;
      12'b000010000000: n10873 = 4'b0001;
      12'b000001000000: n10873 = 4'b0001;
      12'b000000100000: n10873 = 4'b0001;
      12'b000000010000: n10873 = 4'b0001;
      12'b000000001000: n10873 = 4'b0001;
      12'b000000000100: n10873 = 4'b0001;
      12'b000000000010: n10873 = 4'b0001;
      12'b000000000001: n10873 = 4'b0001;
      default: n10873 = 4'b0001;
    endcase
  assign n10875 = n10811[3]; // extract
  always @*
    case (n10869)
      12'b100000000000: n10876 = 1'b1;
      12'b010000000000: n10876 = n10875;
      12'b001000000000: n10876 = 1'b1;
      12'b000100000000: n10876 = n10875;
      12'b000010000000: n10876 = 1'b1;
      12'b000001000000: n10876 = n10875;
      12'b000000100000: n10876 = 1'b1;
      12'b000000010000: n10876 = n10875;
      12'b000000001000: n10876 = 1'b1;
      12'b000000000100: n10876 = 1'b1;
      12'b000000000010: n10876 = n10875;
      12'b000000000001: n10876 = 1'b1;
      default: n10876 = n10875;
    endcase
  assign n10877 = n10808[3]; // extract
  always @*
    case (n10869)
      12'b100000000000: n10878 = n10877;
      12'b010000000000: n10878 = n10877;
      12'b001000000000: n10878 = 1'b1;
      12'b000100000000: n10878 = 1'b1;
      12'b000010000000: n10878 = n10877;
      12'b000001000000: n10878 = n10877;
      12'b000000100000: n10878 = 1'b1;
      12'b000000010000: n10878 = 1'b1;
      12'b000000001000: n10878 = n10877;
      12'b000000000100: n10878 = 1'b1;
      12'b000000000010: n10878 = 1'b1;
      12'b000000000001: n10878 = n10877;
      default: n10878 = n10877;
    endcase
  assign n10879 = n10805[3]; // extract
  always @*
    case (n10869)
      12'b100000000000: n10880 = n10879;
      12'b010000000000: n10880 = n10879;
      12'b001000000000: n10880 = 1'b1;
      12'b000100000000: n10880 = 1'b1;
      12'b000010000000: n10880 = n10879;
      12'b000001000000: n10880 = n10879;
      12'b000000100000: n10880 = 1'b1;
      12'b000000010000: n10880 = 1'b1;
      12'b000000001000: n10880 = n10879;
      12'b000000000100: n10880 = 1'b1;
      12'b000000000010: n10880 = 1'b1;
      12'b000000000001: n10880 = n10879;
      default: n10880 = n10879;
    endcase
  always @*
    case (n10869)
      12'b100000000000: n10881 = 1'b0;
      12'b010000000000: n10881 = 1'b0;
      12'b001000000000: n10881 = 1'b0;
      12'b000100000000: n10881 = 1'b0;
      12'b000010000000: n10881 = 1'b0;
      12'b000001000000: n10881 = 1'b0;
      12'b000000100000: n10881 = 1'b1;
      12'b000000010000: n10881 = 1'b1;
      12'b000000001000: n10881 = 1'b1;
      12'b000000000100: n10881 = 1'b0;
      12'b000000000010: n10881 = 1'b0;
      12'b000000000001: n10881 = 1'b0;
      default: n10881 = 1'b0;
    endcase
  assign n10882 = decode_data[24:21]; // extract
  always @*
    case (n10869)
      12'b100000000000: n10883 = n10882;
      12'b010000000000: n10883 = n10882;
      12'b001000000000: n10883 = 4'b1101;
      12'b000100000000: n10883 = 4'b1101;
      12'b000010000000: n10883 = 4'b1101;
      12'b000001000000: n10883 = 4'b1101;
      12'b000000100000: n10883 = 4'b1010;
      12'b000000010000: n10883 = 4'b1010;
      12'b000000001000: n10883 = 4'b1010;
      12'b000000000100: n10883 = 4'b0100;
      12'b000000000010: n10883 = 4'b0100;
      12'b000000000001: n10883 = 4'b0100;
      default: n10883 = n10882;
    endcase
  assign n10884 = n10811[11:4]; // extract
  assign n10885 = n10811[2:0]; // extract
  assign n10886 = n10808[2:0]; // extract
  assign n10887 = n10805[2:0]; // extract
  assign n10889 = n10653 == 31'b0000000000000000000000000000001;
  assign n10896 = decode_data[11]; // extract
  assign n10898 = decode_data[10:8]; // extract
  assign n10900 = {1'b0, n10898};
  assign n10901 = decode_data[7:0]; // extract
  assign n10903 = {2'b00, n10901};
  assign n10905 = {n10903, 2'b00};
  assign n10907 = n10653 == 31'b0000000000000000000000000000010;
  assign n10909 = n10653 == 31'b0000000000000000000000000000011;
  assign n10910 = n10907 | n10909;
  assign n10911 = decode_data[9]; // extract
  assign n10912 = ~n10911;
  assign n10917 = decode_data[10]; // extract
  assign n10919 = decode_data[11]; // extract
  assign n10920 = decode_data[5:3]; // extract
  assign n10922 = {1'b0, n10920};
  assign n10923 = decode_data[2:0]; // extract
  assign n10925 = {1'b0, n10923};
  assign n10927 = decode_data[8:6]; // extract
  assign n10929 = {1'b0, n10927};
  assign n10935 = decode_data[5:3]; // extract
  assign n10937 = {1'b0, n10935};
  assign n10938 = decode_data[2:0]; // extract
  assign n10940 = {1'b0, n10938};
  assign n10944 = decode_data[8:6]; // extract
  assign n10946 = {1'b0, n10944};
  assign n10947 = decode_data[11:10]; // extract
  assign n10952 = n10947 == 2'b00;
  assign n10957 = n10947 == 2'b01;
  assign n10962 = n10947 == 2'b10;
  assign n10967 = n10947 == 2'b11;
  assign n10968 = {n10967, n10962, n10957, n10952};
  assign n10969 = decode_data[5]; // extract
  always @*
    case (n10968)
      4'b1000: n10970 = 1'b1;
      4'b0100: n10970 = 1'b1;
      4'b0010: n10970 = 1'b0;
      4'b0001: n10970 = 1'b1;
      default: n10970 = n10969;
    endcase
  assign n10971 = decode_data[6]; // extract
  always @*
    case (n10968)
      4'b1000: n10972 = 1'b1;
      4'b0100: n10972 = 1'b0;
      4'b0010: n10972 = 1'b1;
      4'b0001: n10972 = 1'b0;
      default: n10972 = n10971;
    endcase
  assign n10973 = decode_data[20]; // extract
  always @*
    case (n10968)
      4'b1000: n10974 = 1'b1;
      4'b0100: n10974 = 1'b1;
      4'b0010: n10974 = 1'b1;
      4'b0001: n10974 = 1'b0;
      default: n10974 = n10973;
    endcase
  assign n10977 = n10912 ? 4'b0111 : 4'b0101;
  assign n10978 = {3'b000, 1'b1, 1'b1, 1'b1, 1'b0, n10974, n10937, n10940, 4'b0000, 1'b1, n10972, n10970, 1'b1, n10946};
  assign n10979 = {2'b01, 1'b1, 1'b1, 1'b1, n10917, 1'b0, n10919, n10922, n10925, 8'b00000000, n10929};
  assign n10980 = n10912 ? n10979 : n10978;
  assign n10982 = n10653 == 31'b0000000000000000000000000000100;
  assign n10984 = n10653 == 31'b0000000000000000000000000000101;
  assign n10985 = n10982 | n10984;
  assign n10987 = n10653 == 31'b0000000000000000000000000000110;
  assign n10988 = n10985 | n10987;
  assign n10990 = n10653 == 31'b0000000000000000000000000000111;
  assign n10991 = n10988 | n10990;
  assign n10992 = {n10991, n10910, n10889, n10799};
  always @*
    case (n10992)
      4'b1000: n10995 = 1'b0;
      4'b0100: n10995 = 1'b1;
      4'b0010: n10995 = 1'b0;
      4'b0001: n10995 = 1'b0;
      default: n10995 = 1'b0;
    endcase
  always @*
    case (n10992)
      4'b1000: n10997 = n10977;
      4'b0100: n10997 = 4'b0111;
      4'b0010: n10997 = n10873;
      4'b0001: n10997 = n10763;
      default: n10997 = n10397_decode_functions;
    endcase
  assign n10998 = n10771[2:0]; // extract
  assign n10999 = n10905[2:0]; // extract
  assign n11000 = n10980[2:0]; // extract
  assign n11001 = decode_data[2:0]; // extract
  always @*
    case (n10992)
      4'b1000: n11002 = n11000;
      4'b0100: n11002 = n10999;
      4'b0010: n11002 = n10885;
      4'b0001: n11002 = n10998;
      default: n11002 = n11001;
    endcase
  assign n11003 = n10771[3]; // extract
  assign n11004 = n10905[3]; // extract
  assign n11005 = n10980[3]; // extract
  assign n11006 = decode_data[3]; // extract
  always @*
    case (n10992)
      4'b1000: n11007 = n11005;
      4'b0100: n11007 = n11004;
      4'b0010: n11007 = n10876;
      4'b0001: n11007 = n11003;
      default: n11007 = n11006;
    endcase
  assign n11008 = n10884[3:0]; // extract
  assign n11009 = n10905[7:4]; // extract
  assign n11010 = n10980[7:4]; // extract
  assign n11011 = decode_data[7:4]; // extract
  always @*
    case (n10992)
      4'b1000: n11012 = n11010;
      4'b0100: n11012 = n11009;
      4'b0010: n11012 = n11008;
      4'b0001: n11012 = n10778;
      default: n11012 = n11011;
    endcase
  assign n11013 = n10884[7:4]; // extract
  assign n11014 = n10905[11:8]; // extract
  assign n11015 = n10980[11:8]; // extract
  assign n11016 = decode_data[11:8]; // extract
  always @*
    case (n10992)
      4'b1000: n11017 = n11015;
      4'b0100: n11017 = n11014;
      4'b0010: n11017 = n11013;
      4'b0001: n11017 = n10785;
      default: n11017 = n11016;
    endcase
  assign n11018 = n10662[2:0]; // extract
  assign n11019 = n10900[2:0]; // extract
  assign n11020 = n10980[14:12]; // extract
  assign n11021 = decode_data[14:12]; // extract
  always @*
    case (n10992)
      4'b1000: n11022 = n11020;
      4'b0100: n11022 = n11019;
      4'b0010: n11022 = n10886;
      4'b0001: n11022 = n11018;
      default: n11022 = n11021;
    endcase
  assign n11023 = n10662[3]; // extract
  assign n11024 = n10900[3]; // extract
  assign n11025 = n10980[15]; // extract
  assign n11026 = decode_data[15]; // extract
  always @*
    case (n10992)
      4'b1000: n11027 = n11025;
      4'b0100: n11027 = n11024;
      4'b0010: n11027 = n10878;
      4'b0001: n11027 = n11023;
      default: n11027 = n11026;
    endcase
  assign n11028 = n10786[2:0]; // extract
  assign n11029 = n10897[2:0]; // extract
  assign n11030 = n10980[18:16]; // extract
  assign n11031 = decode_data[18:16]; // extract
  always @*
    case (n10992)
      4'b1000: n11032 = n11030;
      4'b0100: n11032 = n11029;
      4'b0010: n11032 = n10887;
      4'b0001: n11032 = n11028;
      default: n11032 = n11031;
    endcase
  assign n11033 = n10786[3]; // extract
  assign n11034 = n10897[3]; // extract
  assign n11035 = n10980[19]; // extract
  assign n11036 = decode_data[19]; // extract
  always @*
    case (n10992)
      4'b1000: n11037 = n11035;
      4'b0100: n11037 = n11034;
      4'b0010: n11037 = n10880;
      4'b0001: n11037 = n11033;
      default: n11037 = n11036;
    endcase
  assign n11038 = n10980[20]; // extract
  assign n11039 = decode_data[20]; // extract
  always @*
    case (n10992)
      4'b1000: n11040 = n11038;
      4'b0100: n11040 = n10896;
      4'b0010: n11040 = n10881;
      4'b0001: n11040 = n10788;
      default: n11040 = n11039;
    endcase
  assign n11041 = n10791[0]; // extract
  assign n11042 = n10883[0]; // extract
  assign n11043 = n10980[21]; // extract
  assign n11044 = decode_data[21]; // extract
  always @*
    case (n10992)
      4'b1000: n11045 = n11043;
      4'b0100: n11045 = 1'b0;
      4'b0010: n11045 = n11042;
      4'b0001: n11045 = n11041;
      default: n11045 = n11044;
    endcase
  assign n11046 = n10791[1]; // extract
  assign n11047 = n10883[1]; // extract
  assign n11048 = n10980[22]; // extract
  assign n11049 = decode_data[22]; // extract
  always @*
    case (n10992)
      4'b1000: n11050 = n11048;
      4'b0100: n11050 = 1'b0;
      4'b0010: n11050 = n11047;
      4'b0001: n11050 = n11046;
      default: n11050 = n11049;
    endcase
  assign n11051 = n10791[2]; // extract
  assign n11052 = n10883[2]; // extract
  assign n11053 = n10980[23]; // extract
  assign n11054 = decode_data[23]; // extract
  always @*
    case (n10992)
      4'b1000: n11055 = n11053;
      4'b0100: n11055 = 1'b1;
      4'b0010: n11055 = n11052;
      4'b0001: n11055 = n11051;
      default: n11055 = n11054;
    endcase
  assign n11056 = n10791[3]; // extract
  assign n11057 = n10883[3]; // extract
  assign n11058 = n10980[24]; // extract
  assign n11059 = decode_data[24]; // extract
  always @*
    case (n10992)
      4'b1000: n11060 = n11058;
      4'b0100: n11060 = 1'b1;
      4'b0010: n11060 = n11057;
      4'b0001: n11060 = n11056;
      default: n11060 = n11059;
    endcase
  assign n11061 = n10980[25]; // extract
  assign n11062 = decode_data[25]; // extract
  always @*
    case (n10992)
      4'b1000: n11063 = n11061;
      4'b0100: n11063 = 1'b0;
      4'b0010: n11063 = 1'b0;
      4'b0001: n11063 = n10793;
      default: n11063 = n11062;
    endcase
  assign n11064 = n10980[27:26]; // extract
  assign n11065 = decode_data[27:26]; // extract
  always @*
    case (n10992)
      4'b1000: n11066 = n11064;
      4'b0100: n11066 = 2'b01;
      4'b0010: n11066 = 2'b00;
      4'b0001: n11066 = n10795;
      default: n11066 = n11065;
    endcase
  assign n11068 = n10576 == 31'b0000000000000000000000000000010;
  assign n11073 = decode_data[12]; // extract
  assign n11075 = decode_data[11]; // extract
  assign n11076 = decode_data[5:3]; // extract
  assign n11078 = {1'b0, n11076};
  assign n11079 = decode_data[2:0]; // extract
  assign n11081 = {1'b0, n11079};
  assign n11082 = decode_data[12]; // extract
  assign n11083 = decode_data[10:6]; // extract
  assign n11085 = {7'b0000000, n11083};
  assign n11086 = decode_data[10:6]; // extract
  assign n11088 = {5'b00000, n11086};
  assign n11090 = {n11088, 2'b00};
  assign n11091 = n11082 ? n11085 : n11090;
  assign n11093 = n10576 == 31'b0000000000000000000000000000011;
  assign n11094 = decode_data[12]; // extract
  assign n11095 = ~n11094;
  assign n11101 = decode_data[11]; // extract
  assign n11102 = decode_data[5:3]; // extract
  assign n11104 = {1'b0, n11102};
  assign n11105 = decode_data[2:0]; // extract
  assign n11107 = {1'b0, n11105};
  assign n11108 = decode_data[10:9]; // extract
  assign n11110 = {2'b00, n11108};
  assign n11115 = decode_data[8:6]; // extract
  assign n11117 = {n11115, 1'b0};
  assign n11124 = decode_data[11]; // extract
  assign n11126 = decode_data[10:8]; // extract
  assign n11128 = {1'b0, n11126};
  assign n11129 = decode_data[7:0]; // extract
  assign n11131 = {2'b00, n11129};
  assign n11133 = {n11131, 2'b00};
  assign n11136 = n11095 ? 4'b0110 : 4'b0111;
  assign n11137 = {2'b01, 1'b0, 1'b1, 1'b1, 1'b0, 1'b0, n11124, 4'b1101, n11128, n11133};
  assign n11138 = {3'b000, 1'b1, 1'b1, 1'b1, 1'b0, n11101, n11104, n11107, n11110, 1'b1, 1'b0, 1'b1, 1'b1, n11117};
  assign n11139 = n11095 ? n11138 : n11137;
  assign n11141 = n10576 == 31'b0000000000000000000000000000100;
  assign n11142 = decode_data[12]; // extract
  assign n11143 = ~n11142;
  assign n11148 = decode_data[11]; // extract
  assign n11153 = n11148 ? 1'b0 : 1'b1;
  assign n11154 = n11148 ? 4'b1101 : 4'b1111;
  assign n11155 = decode_data[10:8]; // extract
  assign n11157 = {1'b0, n11155};
  assign n11158 = decode_data[7:0]; // extract
  assign n11160 = {4'b1111, n11158};
  assign n11161 = decode_data[10]; // extract
  assign n11162 = ~n11161;
  assign n11165 = decode_data[7]; // extract
  assign n11168 = n11165 ? 4'b0010 : 4'b0100;
  assign n11172 = decode_data[6:0]; // extract
  assign n11174 = {5'b11110, n11172};
  assign n11178 = decode_data[11]; // extract
  assign n11179 = decode_data[7:0]; // extract
  assign n11181 = {8'b00000000, n11179};
  assign n11183 = decode_data[8]; // extract
  assign n11184 = decode_data[11]; // extract
  assign n11187 = n11181[14]; // extract
  assign n11188 = n11184 ? n11187 : 1'b1;
  assign n11189 = n11181[15]; // extract
  assign n11190 = n11184 ? 1'b1 : n11189;
  assign n11193 = n11183 ? 4'b0001 : 4'b0000;
  assign n11195 = {n11190, n11188};
  assign n11196 = n11181[15:14]; // extract
  assign n11197 = n11183 ? n11195 : n11196;
  assign n11198 = n11181[13:0]; // extract
  assign n11199 = decode_data[11]; // extract
  assign n11200 = ~n11199;
  assign n11201 = decode_data[11]; // extract
  assign n11202 = n11162 ? n10512 : n11193;
  assign n11205 = n11162 ? 4'b0001 : 4'b1000;
  assign n11206 = {3'b100, n11200, n11201, 1'b0, 1'b1, n11178, 4'b1101, n11197, n11198};
  assign n11207 = {2'b00, 1'b1, n11168, 1'b0, 4'b1101, 4'b1101, n11174};
  assign n11208 = n11162 ? n11207 : n11206;
  assign n11210 = n11143 ? n11153 : 1'b0;
  assign n11211 = n11143 ? n10512 : n11202;
  assign n11213 = n11143 ? 4'b0001 : n11205;
  assign n11214 = {2'b00, 1'b1, 4'b0100, 1'b0, n11154, n11157, n11160};
  assign n11215 = n11143 ? n11214 : n11208;
  assign n11217 = n10576 == 31'b0000000000000000000000000000101;
  assign n11218 = decode_data[12]; // extract
  assign n11219 = ~n11218;
  assign n11225 = decode_data[11]; // extract
  assign n11226 = decode_data[10:8]; // extract
  assign n11228 = {1'b0, n11226};
  assign n11229 = decode_data[7:0]; // extract
  assign n11231 = {8'b00000000, n11229};
  assign n11232 = decode_data[11:8]; // extract
  assign n11234 = n11232 == 4'b1111;
  assign n11237 = decode_data[7:0]; // extract
  assign n11238 = {{16{n11237[7]}}, n11237}; // sext
  assign n11239 = decode_data[11:8]; // extract
  assign n11241 = n11234 ? 4'b1110 : n11239;
  assign n11244 = n11234 ? 4'b1010 : 4'b1001;
  assign n11245 = {3'b101, 1'b0, n11238};
  assign n11246 = n11234 ? n10418 : n11245;
  assign n11248 = n11219 ? 4'b1110 : n11241;
  assign n11250 = n11219 ? 4'b0000 : n10512;
  assign n11252 = n11219 ? 4'b1000 : n11244;
  assign n11253 = {3'b100, 1'b0, 1'b1, 1'b0, 1'b1, n11225, n11228, n11231};
  assign n11254 = n11219 ? n11253 : n11246;
  assign n11256 = n10576 == 31'b0000000000000000000000000000110;
  assign n11257 = decode_data[12]; // extract
  assign n11258 = ~n11257;
  assign n11261 = decode_data[10:0]; // extract
  assign n11262 = {{13{n11261[10]}}, n11261}; // sext
  assign n11265 = n11258 ? 4'b1001 : 4'b1011;
  assign n11266 = {3'b101, 1'b0, n11262};
  assign n11267 = n11258 ? n11266 : n10418;
  assign n11269 = n10576 == 31'b0000000000000000000000000000111;
  assign n11270 = {n11269, n11256, n11217, n11141, n11093, n11068, n10651, n10621};
  always @*
    case (n11270)
      8'b10000000: n11272 = 4'b1110;
      8'b01000000: n11272 = n11248;
      8'b00100000: n11272 = 4'b1110;
      8'b00010000: n11272 = 4'b1110;
      8'b00001000: n11272 = 4'b1110;
      8'b00000100: n11272 = 4'b1110;
      8'b00000010: n11272 = 4'b1110;
      8'b00000001: n11272 = 4'b1110;
      default: n11272 = 4'b1110;
    endcase
  always @*
    case (n11270)
      8'b10000000: n11275 = 1'b0;
      8'b01000000: n11275 = 1'b0;
      8'b00100000: n11275 = n11210;
      8'b00010000: n11275 = 1'b0;
      8'b00001000: n11275 = 1'b0;
      8'b00000100: n11275 = n10995;
      8'b00000010: n11275 = 1'b0;
      8'b00000001: n11275 = 1'b0;
      default: n11275 = 1'b0;
    endcase
  always @*
    case (n11270)
      8'b10000000: n11276 = n10512;
      8'b01000000: n11276 = n11250;
      8'b00100000: n11276 = n11211;
      8'b00010000: n11276 = n10512;
      8'b00001000: n11276 = n10512;
      8'b00000100: n11276 = n10512;
      8'b00000010: n11276 = n10512;
      8'b00000001: n11276 = n10512;
      default: n11276 = n10512;
    endcase
  always @*
    case (n11270)
      8'b10000000: n11280 = n11265;
      8'b01000000: n11280 = n11252;
      8'b00100000: n11280 = n11213;
      8'b00010000: n11280 = n11136;
      8'b00001000: n11280 = 4'b0111;
      8'b00000100: n11280 = n10997;
      8'b00000010: n11280 = 4'b0001;
      8'b00000001: n11280 = 4'b0001;
      default: n11280 = n10397_decode_functions;
    endcase
  assign n11281 = n10619[2:0]; // extract
  assign n11282 = n10649[2:0]; // extract
  assign n11283 = n11091[2:0]; // extract
  assign n11284 = n11139[2:0]; // extract
  assign n11285 = n11215[2:0]; // extract
  assign n11286 = n11254[2:0]; // extract
  assign n11287 = n11267[2:0]; // extract
  assign n11288 = decode_data[2:0]; // extract
  always @*
    case (n11270)
      8'b10000000: n11289 = n11287;
      8'b01000000: n11289 = n11286;
      8'b00100000: n11289 = n11285;
      8'b00010000: n11289 = n11284;
      8'b00001000: n11289 = n11283;
      8'b00000100: n11289 = n11002;
      8'b00000010: n11289 = n11282;
      8'b00000001: n11289 = n11281;
      default: n11289 = n11288;
    endcase
  assign n11290 = n10619[3]; // extract
  assign n11291 = n10649[3]; // extract
  assign n11292 = n11091[3]; // extract
  assign n11293 = n11139[3]; // extract
  assign n11294 = n11215[3]; // extract
  assign n11295 = n11254[3]; // extract
  assign n11296 = n11267[3]; // extract
  assign n11297 = decode_data[3]; // extract
  always @*
    case (n11270)
      8'b10000000: n11298 = n11296;
      8'b01000000: n11298 = n11295;
      8'b00100000: n11298 = n11294;
      8'b00010000: n11298 = n11293;
      8'b00001000: n11298 = n11292;
      8'b00000100: n11298 = n11007;
      8'b00000010: n11298 = n11291;
      8'b00000001: n11298 = n11290;
      default: n11298 = n11297;
    endcase
  assign n11299 = n10619[7:4]; // extract
  assign n11300 = n10649[7:4]; // extract
  assign n11301 = n11091[7:4]; // extract
  assign n11302 = n11139[7:4]; // extract
  assign n11303 = n11215[7:4]; // extract
  assign n11304 = n11254[7:4]; // extract
  assign n11305 = n11267[7:4]; // extract
  assign n11306 = decode_data[7:4]; // extract
  always @*
    case (n11270)
      8'b10000000: n11307 = n11305;
      8'b01000000: n11307 = n11304;
      8'b00100000: n11307 = n11303;
      8'b00010000: n11307 = n11302;
      8'b00001000: n11307 = n11301;
      8'b00000100: n11307 = n11012;
      8'b00000010: n11307 = n11300;
      8'b00000001: n11307 = n11299;
      default: n11307 = n11306;
    endcase
  assign n11308 = n10619[11:8]; // extract
  assign n11309 = n10649[11:8]; // extract
  assign n11310 = n11091[11:8]; // extract
  assign n11311 = n11139[11:8]; // extract
  assign n11312 = n11215[11:8]; // extract
  assign n11313 = n11254[11:8]; // extract
  assign n11314 = n11267[11:8]; // extract
  assign n11315 = decode_data[11:8]; // extract
  always @*
    case (n11270)
      8'b10000000: n11316 = n11314;
      8'b01000000: n11316 = n11313;
      8'b00100000: n11316 = n11312;
      8'b00010000: n11316 = n11311;
      8'b00001000: n11316 = n11310;
      8'b00000100: n11316 = n11017;
      8'b00000010: n11316 = n11309;
      8'b00000001: n11316 = n11308;
      default: n11316 = n11315;
    endcase
  assign n11317 = n10619[14:12]; // extract
  assign n11318 = n10646[2:0]; // extract
  assign n11319 = n11081[2:0]; // extract
  assign n11320 = n11139[14:12]; // extract
  assign n11321 = n11215[14:12]; // extract
  assign n11322 = n11254[14:12]; // extract
  assign n11323 = n11267[14:12]; // extract
  assign n11324 = decode_data[14:12]; // extract
  always @*
    case (n11270)
      8'b10000000: n11325 = n11323;
      8'b01000000: n11325 = n11322;
      8'b00100000: n11325 = n11321;
      8'b00010000: n11325 = n11320;
      8'b00001000: n11325 = n11319;
      8'b00000100: n11325 = n11022;
      8'b00000010: n11325 = n11318;
      8'b00000001: n11325 = n11317;
      default: n11325 = n11324;
    endcase
  assign n11326 = n10619[15]; // extract
  assign n11327 = n10646[3]; // extract
  assign n11328 = n11081[3]; // extract
  assign n11329 = n11139[15]; // extract
  assign n11330 = n11215[15]; // extract
  assign n11331 = n11254[15]; // extract
  assign n11332 = n11267[15]; // extract
  assign n11333 = decode_data[15]; // extract
  always @*
    case (n11270)
      8'b10000000: n11334 = n11332;
      8'b01000000: n11334 = n11331;
      8'b00100000: n11334 = n11330;
      8'b00010000: n11334 = n11329;
      8'b00001000: n11334 = n11328;
      8'b00000100: n11334 = n11027;
      8'b00000010: n11334 = n11327;
      8'b00000001: n11334 = n11326;
      default: n11334 = n11333;
    endcase
  assign n11335 = n10619[18:16]; // extract
  assign n11336 = n10643[2:0]; // extract
  assign n11337 = n11078[2:0]; // extract
  assign n11338 = n11139[18:16]; // extract
  assign n11339 = n11215[18:16]; // extract
  assign n11340 = n11254[18:16]; // extract
  assign n11341 = n11267[18:16]; // extract
  assign n11342 = decode_data[18:16]; // extract
  always @*
    case (n11270)
      8'b10000000: n11343 = n11341;
      8'b01000000: n11343 = n11340;
      8'b00100000: n11343 = n11339;
      8'b00010000: n11343 = n11338;
      8'b00001000: n11343 = n11337;
      8'b00000100: n11343 = n11032;
      8'b00000010: n11343 = n11336;
      8'b00000001: n11343 = n11335;
      default: n11343 = n11342;
    endcase
  assign n11344 = n10619[19]; // extract
  assign n11345 = n10643[3]; // extract
  assign n11346 = n11078[3]; // extract
  assign n11347 = n11139[19]; // extract
  assign n11348 = n11215[19]; // extract
  assign n11349 = n11254[19]; // extract
  assign n11350 = n11267[19]; // extract
  assign n11351 = decode_data[19]; // extract
  always @*
    case (n11270)
      8'b10000000: n11352 = n11350;
      8'b01000000: n11352 = n11349;
      8'b00100000: n11352 = n11348;
      8'b00010000: n11352 = n11347;
      8'b00001000: n11352 = n11346;
      8'b00000100: n11352 = n11037;
      8'b00000010: n11352 = n11345;
      8'b00000001: n11352 = n11344;
      default: n11352 = n11351;
    endcase
  assign n11353 = n10619[20]; // extract
  assign n11354 = n11139[20]; // extract
  assign n11355 = n11215[20]; // extract
  assign n11356 = n11254[20]; // extract
  assign n11357 = n11267[20]; // extract
  assign n11358 = decode_data[20]; // extract
  always @*
    case (n11270)
      8'b10000000: n11359 = n11357;
      8'b01000000: n11359 = n11356;
      8'b00100000: n11359 = n11355;
      8'b00010000: n11359 = n11354;
      8'b00001000: n11359 = n11075;
      8'b00000100: n11359 = n11040;
      8'b00000010: n11359 = 1'b1;
      8'b00000001: n11359 = n11353;
      default: n11359 = n11358;
    endcase
  assign n11360 = n10619[21]; // extract
  assign n11361 = n10639[0]; // extract
  assign n11362 = n11139[21]; // extract
  assign n11363 = n11215[21]; // extract
  assign n11364 = n11254[21]; // extract
  assign n11365 = n11267[21]; // extract
  assign n11366 = decode_data[21]; // extract
  always @*
    case (n11270)
      8'b10000000: n11367 = n11365;
      8'b01000000: n11367 = n11364;
      8'b00100000: n11367 = n11363;
      8'b00010000: n11367 = n11362;
      8'b00001000: n11367 = 1'b0;
      8'b00000100: n11367 = n11045;
      8'b00000010: n11367 = n11361;
      8'b00000001: n11367 = n11360;
      default: n11367 = n11366;
    endcase
  assign n11368 = n10619[22]; // extract
  assign n11369 = n10639[1]; // extract
  assign n11370 = n11139[22]; // extract
  assign n11371 = n11215[22]; // extract
  assign n11372 = n11254[22]; // extract
  assign n11373 = n11267[22]; // extract
  assign n11374 = decode_data[22]; // extract
  always @*
    case (n11270)
      8'b10000000: n11375 = n11373;
      8'b01000000: n11375 = n11372;
      8'b00100000: n11375 = n11371;
      8'b00010000: n11375 = n11370;
      8'b00001000: n11375 = n11073;
      8'b00000100: n11375 = n11050;
      8'b00000010: n11375 = n11369;
      8'b00000001: n11375 = n11368;
      default: n11375 = n11374;
    endcase
  assign n11376 = n10619[23]; // extract
  assign n11377 = n10639[2]; // extract
  assign n11378 = n11139[23]; // extract
  assign n11379 = n11215[23]; // extract
  assign n11380 = n11254[23]; // extract
  assign n11381 = n11267[23]; // extract
  assign n11382 = decode_data[23]; // extract
  always @*
    case (n11270)
      8'b10000000: n11383 = n11381;
      8'b01000000: n11383 = n11380;
      8'b00100000: n11383 = n11379;
      8'b00010000: n11383 = n11378;
      8'b00001000: n11383 = 1'b1;
      8'b00000100: n11383 = n11055;
      8'b00000010: n11383 = n11377;
      8'b00000001: n11383 = n11376;
      default: n11383 = n11382;
    endcase
  assign n11384 = n10619[24]; // extract
  assign n11385 = n10639[3]; // extract
  assign n11386 = n11139[24]; // extract
  assign n11387 = n11215[24]; // extract
  assign n11388 = n11254[24]; // extract
  assign n11389 = n11267[24]; // extract
  assign n11390 = decode_data[24]; // extract
  always @*
    case (n11270)
      8'b10000000: n11391 = n11389;
      8'b01000000: n11391 = n11388;
      8'b00100000: n11391 = n11387;
      8'b00010000: n11391 = n11386;
      8'b00001000: n11391 = 1'b1;
      8'b00000100: n11391 = n11060;
      8'b00000010: n11391 = n11385;
      8'b00000001: n11391 = n11384;
      default: n11391 = n11390;
    endcase
  assign n11392 = n10619[25]; // extract
  assign n11393 = n11139[25]; // extract
  assign n11394 = n11215[25]; // extract
  assign n11395 = n11254[25]; // extract
  assign n11396 = n11267[25]; // extract
  assign n11397 = decode_data[25]; // extract
  always @*
    case (n11270)
      8'b10000000: n11398 = n11396;
      8'b01000000: n11398 = n11395;
      8'b00100000: n11398 = n11394;
      8'b00010000: n11398 = n11393;
      8'b00001000: n11398 = 1'b0;
      8'b00000100: n11398 = n11063;
      8'b00000010: n11398 = 1'b1;
      8'b00000001: n11398 = n11392;
      default: n11398 = n11397;
    endcase
  assign n11399 = n10619[27:26]; // extract
  assign n11400 = n11139[27:26]; // extract
  assign n11401 = n11215[27:26]; // extract
  assign n11402 = n11254[27:26]; // extract
  assign n11403 = n11267[27:26]; // extract
  assign n11404 = decode_data[27:26]; // extract
  always @*
    case (n11270)
      8'b10000000: n11405 = n11403;
      8'b01000000: n11405 = n11402;
      8'b00100000: n11405 = n11401;
      8'b00010000: n11405 = n11400;
      8'b00001000: n11405 = 2'b01;
      8'b00000100: n11405 = n11066;
      8'b00000010: n11405 = 2'b00;
      8'b00000001: n11405 = n11399;
      default: n11405 = n11404;
    endcase
  assign n11406 = n10513 ? n10514 : n11272;
  assign n11408 = n10513 ? 1'b0 : n11275;
  assign n11413 = n10513 ? n10512 : n11276;
  assign n11414 = n10513 ? n10574 : n11280;
  assign n11415 = {n11405, n11398, n11391, n11383, n11375, n11367, n11359, n11352, n11343, n11334, n11325, n11316, n11307, n11298, n11289};
  assign n11416 = n10513 ? n10418 : n11415;
  assign n11417 = n11416[25]; // extract
  assign n11418 = n11416[20]; // extract
  assign n11419 = n11416[19:16]; // extract
  assign n11420 = n11416[15:12]; // extract
  assign n11421 = n11416[3:0]; // extract
  assign n11422 = n11416[11:0]; // extract
  assign n11423 = n11416[24:21]; // extract
  assign n11424 = n11416[11:4]; // extract
  assign n11425 = n11416[11:8]; // extract
  assign n11427 = {n11425, 1'b0};
  assign n11428 = n11416[7:0]; // extract
  assign n11430 = {24'b000000000000000000000000, n11428};
  assign n11432 = n11427 == 5'b00000;
  assign n11433 = {26'b0, n11427};  // uext
  assign n11434 = {1'b0, n11433};  // uext
  assign n11436 = n11434 - 32'b00000000000000000000000000000001;
  assign n11437 = n11436[4:0];  // trunc
  assign n11441 = n11432 ? 1'b0 : n15513;
  assign n11445 = n11432 ? 1'b1 : 1'b0;
  assign n11447 = {26'b0, n11427};  // uext
  assign n11449 = n11447[4:0];  // trunc
  assign n11451 = ~n11417;
  assign n11452 = ~n11418;
  assign n11454 = $unsigned(n11423) >= $unsigned(4'b1000);
  assign n11455 = n11454 & n11452;
  assign n11457 = $unsigned(n11423) <= $unsigned(4'b1011);
  assign n11458 = n11457 & n11455;
  assign n11459 = n11416[22]; // extract
  assign n11460 = n11416[21:16]; // extract
  assign n11462 = n11460 == 6'b001111;
  assign n11465 = n11462 ? 5'b01011 : 5'b01100;
  assign n11467 = n11423 == 4'b0000;
  assign n11469 = n11423 == 4'b0001;
  assign n11471 = n11423 == 4'b0010;
  assign n11473 = n11423 == 4'b0011;
  assign n11475 = n11423 == 4'b0100;
  assign n11477 = n11423 == 4'b0101;
  assign n11479 = n11423 == 4'b0110;
  assign n11481 = n11423 == 4'b0111;
  assign n11483 = n11423 == 4'b1000;
  assign n11485 = n11423 == 4'b1001;
  assign n11487 = n11423 == 4'b1010;
  assign n11489 = n11423 == 4'b1011;
  assign n11491 = n11423 == 4'b1100;
  assign n11493 = n11423 == 4'b1101;
  assign n11495 = n11423 == 4'b1110;
  assign n11497 = n11423 == 4'b1111;
  assign n11498 = {n11497, n11495, n11493, n11491, n11489, n11487, n11485, n11483, n11481, n11479, n11477, n11475, n11473, n11471, n11469, n11467};
  always @*
    case (n11498)
      16'b1000000000000000: n11515 = 5'b01001;
      16'b0100000000000000: n11515 = 5'b01000;
      16'b0010000000000000: n11515 = 5'b00111;
      16'b0001000000000000: n11515 = 5'b00110;
      16'b0000100000000000: n11515 = 5'b00011;
      16'b0000010000000000: n11515 = 5'b00010;
      16'b0000001000000000: n11515 = 5'b00001;
      16'b0000000100000000: n11515 = 5'b00000;
      16'b0000000010000000: n11515 = 5'b00101;
      16'b0000000001000000: n11515 = 5'b00101;
      16'b0000000000100000: n11515 = 5'b00100;
      16'b0000000000010000: n11515 = 5'b00011;
      16'b0000000000001000: n11515 = 5'b00010;
      16'b0000000000000100: n11515 = 5'b00010;
      16'b0000000000000010: n11515 = 5'b00001;
      16'b0000000000000001: n11515 = 5'b00000;
      default: n11515 = decode_functions_detail;
    endcase
  always @*
    case (n11498)
      16'b1000000000000000: n11532 = 1'b1;
      16'b0100000000000000: n11532 = 1'b1;
      16'b0010000000000000: n11532 = 1'b1;
      16'b0001000000000000: n11532 = 1'b1;
      16'b0000100000000000: n11532 = 1'b0;
      16'b0000010000000000: n11532 = 1'b0;
      16'b0000001000000000: n11532 = 1'b0;
      16'b0000000100000000: n11532 = 1'b0;
      16'b0000000010000000: n11532 = 1'b1;
      16'b0000000001000000: n11532 = 1'b1;
      16'b0000000000100000: n11532 = 1'b1;
      16'b0000000000010000: n11532 = 1'b1;
      16'b0000000000001000: n11532 = 1'b1;
      16'b0000000000000100: n11532 = 1'b1;
      16'b0000000000000010: n11532 = 1'b1;
      16'b0000000000000001: n11532 = 1'b1;
      default: n11532 = decode_writeback;
    endcase
  always @*
    case (n11498)
      16'b1000000000000000: n11550 = 1'b0;
      16'b0100000000000000: n11550 = 1'b0;
      16'b0010000000000000: n11550 = 1'b0;
      16'b0001000000000000: n11550 = 1'b0;
      16'b0000100000000000: n11550 = 1'b0;
      16'b0000010000000000: n11550 = 1'b0;
      16'b0000001000000000: n11550 = 1'b0;
      16'b0000000100000000: n11550 = 1'b0;
      16'b0000000010000000: n11550 = 1'b1;
      16'b0000000001000000: n11550 = 1'b0;
      16'b0000000000100000: n11550 = 1'b0;
      16'b0000000000010000: n11550 = 1'b0;
      16'b0000000000001000: n11550 = 1'b1;
      16'b0000000000000100: n11550 = 1'b0;
      16'b0000000000000010: n11550 = 1'b0;
      16'b0000000000000001: n11550 = 1'b0;
      default: n11550 = 1'b0;
    endcase
  assign n11552 = n11420 == 4'b1111;
  assign n11553 = n11418 & n11552;
  assign n11555 = cpu_mode == 4'b1111;
  assign n11557 = cpu_mode == 4'b0000;
  assign n11558 = n11555 | n11557;
  assign n11560 = n11564 ? 1'b0 : n11418;
  assign n11563 = n11558 ? 1'b1 : 1'b0;
  assign n11564 = n11558 & n11553;
  assign n11567 = n11553 ? 1'b1 : 1'b0;
  assign n11569 = n11553 ? n11563 : 1'b0;
  assign n11570 = n11458 ? n11465 : n11515;
  assign n11571 = n11458 ? n11418 : n11560;
  assign n11572 = n11458 ? decode_writeback : n11532;
  assign n11574 = n11458 ? 1'b0 : n11550;
  assign n11575 = n11458 ? n11459 : decode_psr_with_spsr;
  assign n11577 = n11458 ? 1'b0 : n11567;
  assign n11579 = n11458 ? 1'b0 : n11569;
  assign n11581 = n11414 == 4'b0001;
  assign n11582 = n11416[19:16]; // extract
  assign n11583 = n11416[3:0]; // extract
  assign n11584 = n11416[11:8]; // extract
  assign n11585 = n11416[20]; // extract
  assign n11586 = n11416[15:12]; // extract
  assign n11587 = n11416[22]; // extract
  assign n11588 = n11416[21]; // extract
  assign n11590 = n11414 == 4'b0011;
  assign n11593 = n11590 ? 1'b1 : 1'b0;
  assign n11596 = n11414 == 4'b0100;
  assign n11598 = n11414 == 4'b0011;
  assign n11599 = n11596 | n11598;
  assign n11600 = n11416[24]; // extract
  assign n11601 = n11416[23:0]; // extract
  assign n11602 = {{1{n11601[23]}}, n11601}; // sext
  assign n11604 = {n11602, 1'b0};
  assign n11605 = n11416[23:0]; // extract
  assign n11607 = {n11605, 2'b00};
  assign n11608 = thumbmode ? n11604 : n11607;
  assign n11610 = n11414 == 4'b1001;
  assign n11612 = n11414 == 4'b0000;
  assign n11613 = n11416[20]; // extract
  assign n11616 = n11613 ? 5'b01110 : 5'b01111;
  assign n11617 = n11416[24]; // extract
  assign n11618 = n11416[23]; // extract
  assign n11619 = n11416[24]; // extract
  assign n11620 = ~n11619;
  assign n11621 = n11416[21]; // extract
  assign n11622 = n11620 | n11621;
  assign n11623 = n11419 == n11420;
  assign n11624 = n11416[20]; // extract
  assign n11625 = n11624 & n11623;
  assign n11627 = n11625 ? 1'b0 : n11622;
  assign n11629 = n11414 == 4'b0111;
  assign n11630 = n11416[22]; // extract
  assign n11633 = n11630 ? 3'b000 : 3'b001;
  assign n11636 = n11630 ? 2'b00 : 2'b10;
  assign n11638 = n11414 == 4'b0101;
  assign n11640 = n11414 == 4'b0110;
  assign n11641 = n11638 | n11640;
  assign n11642 = n11416[6:5]; // extract
  assign n11644 = n11642 == 2'b01;
  assign n11646 = n11642 == 2'b10;
  assign n11648 = n11642 == 2'b11;
  assign n11649 = {n11648, n11646, n11644};
  always @*
    case (n11649)
      3'b100: n11653 = 3'b100;
      3'b010: n11653 = 3'b011;
      3'b001: n11653 = 3'b010;
      default: n11653 = decode_datareceivetype;
    endcase
  always @*
    case (n11649)
      3'b100: n11657 = 2'b01;
      3'b010: n11657 = 2'b00;
      3'b001: n11657 = 2'b01;
      default: n11657 = decode_datatransfer_type;
    endcase
  assign n11658 = n11416[11:8]; // extract
  assign n11660 = {4'b0000, n11658};
  assign n11661 = n11416[3:0]; // extract
  assign n11662 = {n11660, n11661};
  assign n11664 = n11414 == 4'b0101;
  assign n11667 = n11664 ? 1'b1 : 1'b0;
  assign n11669 = n11414 == 4'b0010;
  assign n11670 = n11416[22]; // extract
  assign n11673 = n11670 ? 3'b000 : 3'b001;
  assign n11676 = n11670 ? 2'b00 : 2'b10;
  assign n11678 = n11669 ? 5'b01110 : n11616;
  assign n11679 = n11669 ? n11673 : decode_datareceivetype;
  assign n11680 = n11669 ? n11676 : decode_datatransfer_type;
  assign n11682 = n11669 ? 1'b0 : n11627;
  assign n11685 = n11669 ? 1'b1 : 1'b0;
  assign n11686 = n11641 ? n11616 : n11678;
  assign n11687 = n11641 ? n11653 : n11679;
  assign n11688 = n11641 ? n11657 : n11680;
  assign n11689 = n11641 ? n11627 : n11682;
  assign n11691 = n11641 ? n11662 : 12'b000000000000;
  assign n11693 = n11641 ? n11667 : 1'b0;
  assign n11695 = n11641 ? 1'b0 : n11685;
  assign n11696 = n11629 ? n11616 : n11686;
  assign n11697 = n11629 ? n11633 : n11687;
  assign n11698 = n11629 ? n11636 : n11688;
  assign n11699 = n11629 ? n11627 : n11689;
  assign n11700 = n11629 ? n11422 : n11691;
  assign n11703 = n11629 ? n11417 : 1'b0;
  assign n11705 = n11629 ? n11417 : n11693;
  assign n11708 = n11629 ? 1'b0 : n11695;
  assign n11711 = n11414 == 4'b0111;
  assign n11713 = n11414 == 4'b0101;
  assign n11714 = n11711 | n11713;
  assign n11716 = n11414 == 4'b0110;
  assign n11717 = n11714 | n11716;
  assign n11719 = n11414 == 4'b0010;
  assign n11720 = n11717 | n11719;
  assign n11721 = n11416[20]; // extract
  assign n11724 = n11721 ? 5'b10000 : 5'b10001;
  assign n11726 = n11416[24]; // extract
  assign n11727 = n11416[23]; // extract
  assign n11728 = n11416[21]; // extract
  assign n11730 = {1'b0, n11419};  // uext
  assign n11733 = n11416[20]; // extract
  assign n11734 = n11733 & n15521;
  assign n11736 = n11734 ? 1'b0 : n11728;
  assign n11737 = n11416[15:0]; // extract
  assign n11739 = n11737 == 16'b0000000000000000;
  assign n11741 = n11416[15]; // extract
  assign n11742 = n11739 ? 1'b1 : n11741;
  assign n11743 = n11416[14:0]; // extract
  assign n11746 = n11739 ? 1'b1 : 1'b0;
  assign n11747 = n11416[22]; // extract
  assign n11748 = n11416[15]; // extract
  assign n11749 = n11416[20]; // extract
  assign n11750 = ~n11749;
  assign n11751 = n11750 & n11748;
  assign n11752 = n11416[15]; // extract
  assign n11753 = ~n11752;
  assign n11754 = n11751 | n11753;
  assign n11757 = n11754 ? 1'b1 : 1'b0;
  assign n11758 = n11416[15]; // extract
  assign n11759 = n11416[20]; // extract
  assign n11760 = n11759 & n11758;
  assign n11763 = n11760 ? 1'b1 : 1'b0;
  assign n11765 = n11747 ? n11757 : 1'b0;
  assign n11768 = n11747 ? n11763 : 1'b0;
  assign n11770 = n11416[23]; // extract
  assign n11771 = ~n11770;
  assign n11772 = n11416[15:0]; // extract
  assign n11774 = n11772 == 16'b0000000000000000;
  assign n11775 = n11416[24]; // extract
  assign n11776 = ~n11775;
  assign n11779 = n11776 ? 8'b11000100 : 8'b11000000;
  assign n11781 = {28'b0, n10506};  // uext
  assign n11782 = {28'b0, n11413};  // uext
  assign n11783 = n11781 + n11782;
  assign n11785 = $signed(32'b11111111111111111111111111111100) * $signed(n11783); // smul
  assign n11786 = n11785[7:0];  // trunc
  assign n11787 = n11416[24]; // extract
  assign n11788 = ~n11787;
  assign n11789 = {28'b0, n10506};  // uext
  assign n11790 = {28'b0, n11413};  // uext
  assign n11791 = n11789 + n11790;
  assign n11793 = $signed(32'b11111111111111111111111111111100) * $signed(n11791); // smul
  assign n11795 = n11793 + 32'b00000000000000000000000000000100;
  assign n11796 = n11795[7:0];  // trunc
  assign n11797 = {28'b0, n10506};  // uext
  assign n11798 = {28'b0, n11413};  // uext
  assign n11799 = n11797 + n11798;
  assign n11801 = $signed(32'b11111111111111111111111111111100) * $signed(n11799); // smul
  assign n11802 = n11801[7:0];  // trunc
  assign n11803 = n11788 ? n11796 : n11802;
  assign n11804 = {28'b0, n10506};  // uext
  assign n11805 = {28'b0, n11413};  // uext
  assign n11806 = n11804 + n11805;
  assign n11808 = $signed(32'b11111111111111111111111111111100) * $signed(n11806); // smul
  assign n11809 = n11808[7:0];  // trunc
  assign n11810 = n11774 ? n11779 : n11803;
  assign n11812 = n11774 ? 8'b11000000 : n11786;
  assign n11813 = n11774 ? decode_block_addrmod_baserlist : n11809;
  assign n11814 = n11416[24]; // extract
  assign n11817 = n11814 ? 8'b00000100 : 8'b00000000;
  assign n11818 = n11771 ? n11810 : n11817;
  assign n11821 = n11771 ? n11812 : 8'b00000000;
  assign n11823 = n11771 ? n11813 : decode_block_addrmod_baserlist;
  assign n11824 = n11416[23]; // extract
  assign n11825 = {28'b0, n10506};  // uext
  assign n11826 = {28'b0, n11413};  // uext
  assign n11827 = n11825 + n11826;
  assign n11829 = $signed(32'b00000000000000000000000000000100) * $signed(n11827); // smul
  assign n11830 = n11829[7:0];  // trunc
  assign n11831 = n11416[15:0]; // extract
  assign n11833 = n11831 == 16'b0000000000000000;
  assign n11835 = n11836 ? 8'b01000000 : n11821;
  assign n11836 = n11833 & n11824;
  assign n11837 = n11824 ? n11830 : n11823;
  assign n11839 = n11414 == 4'b1000;
  assign n11841 = n11414 == 4'b1010;
  assign n11842 = n11416[11]; // extract
  assign n11843 = ~n11842;
  assign n11844 = n11416[10:0]; // extract
  assign n11845 = {{9{n11844[10]}}, n11844}; // sext
  assign n11847 = {n11845, 12'b000000000000};
  assign n11848 = n11416[10:0]; // extract
  assign n11850 = {21'b000000000000000000000, n11848};
  assign n11853 = n11843 ? 5'b00011 : 5'b10011;
  assign n11855 = n11843 ? 4'b1110 : decode_rdest;
  assign n11857 = n11843 ? 4'b1111 : decode_rn_op1;
  assign n11860 = n11843 ? 1'b1 : 1'b0;
  assign n11861 = n11843 ? n11847 : n11850;
  assign n11864 = n11843 ? 1'b0 : 1'b1;
  assign n11866 = n11843 ? 1'b1 : decode_writeback;
  assign n11868 = n11414 == 4'b1011;
  assign n11869 = {n11868, n11841, n11839, n11720, n11612, n11610, n11599, n11581};
  always @*
    case (n11869)
      8'b10000000: n11875 = n11853;
      8'b01000000: n11875 = 5'b10010;
      8'b00100000: n11875 = n11724;
      8'b00010000: n11875 = n11696;
      8'b00001000: n11875 = 5'b01101;
      8'b00000100: n11875 = 5'b01101;
      8'b00000010: n11875 = 5'b01010;
      8'b00000001: n11875 = n11570;
      default: n11875 = 5'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11877 = decode_datareceivetype;
      8'b01000000: n11877 = decode_datareceivetype;
      8'b00100000: n11877 = decode_datareceivetype;
      8'b00010000: n11877 = n11697;
      8'b00001000: n11877 = decode_datareceivetype;
      8'b00000100: n11877 = decode_datareceivetype;
      8'b00000010: n11877 = decode_datareceivetype;
      8'b00000001: n11877 = decode_datareceivetype;
      default: n11877 = 3'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11881 = n11855;
      8'b01000000: n11881 = 4'b1110;
      8'b00100000: n11881 = decode_rdest;
      8'b00010000: n11881 = n11420;
      8'b00001000: n11881 = decode_rdest;
      8'b00000100: n11881 = 4'b1110;
      8'b00000010: n11881 = n11582;
      8'b00000001: n11881 = n11420;
      default: n11881 = 4'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11883 = n11857;
      8'b01000000: n11883 = decode_rn_op1;
      8'b00100000: n11883 = n11419;
      8'b00010000: n11883 = n11419;
      8'b00001000: n11883 = decode_rn_op1;
      8'b00000100: n11883 = decode_rn_op1;
      8'b00000010: n11883 = n11583;
      8'b00000001: n11883 = n11419;
      default: n11883 = 4'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11885 = decode_rm_op2;
      8'b01000000: n11885 = decode_rm_op2;
      8'b00100000: n11885 = decode_rm_op2;
      8'b00010000: n11885 = n11421;
      8'b00001000: n11885 = n11421;
      8'b00000100: n11885 = decode_rm_op2;
      8'b00000010: n11885 = n11584;
      8'b00000001: n11885 = n11421;
      default: n11885 = 4'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11888 = n11860;
      8'b01000000: n11888 = 1'b0;
      8'b00100000: n11888 = 1'b0;
      8'b00010000: n11888 = 1'b0;
      8'b00001000: n11888 = 1'b0;
      8'b00000100: n11888 = 1'b0;
      8'b00000010: n11888 = 1'b0;
      8'b00000001: n11888 = n11417;
      default: n11888 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11892 = 1'b0;
      8'b01000000: n11892 = 1'b0;
      8'b00100000: n11892 = 1'b0;
      8'b00010000: n11892 = 1'b0;
      8'b00001000: n11892 = 1'b0;
      8'b00000100: n11892 = 1'b0;
      8'b00000010: n11892 = 1'b0;
      8'b00000001: n11892 = n11451;
      default: n11892 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11895 = n11861;
      8'b01000000: n11895 = decode_immidiate;
      8'b00100000: n11895 = decode_immidiate;
      8'b00010000: n11895 = decode_immidiate;
      8'b00001000: n11895 = decode_immidiate;
      8'b00000100: n11895 = decode_immidiate;
      8'b00000010: n11895 = decode_immidiate;
      8'b00000001: n11895 = n15518;
      default: n11895 = 32'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11897 = decode_shiftcarry;
      8'b01000000: n11897 = decode_shiftcarry;
      8'b00100000: n11897 = decode_shiftcarry;
      8'b00010000: n11897 = decode_shiftcarry;
      8'b00001000: n11897 = decode_shiftcarry;
      8'b00000100: n11897 = decode_shiftcarry;
      8'b00000010: n11897 = decode_shiftcarry;
      8'b00000001: n11897 = n11441;
      default: n11897 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11899 = decode_useoldcarry;
      8'b01000000: n11899 = decode_useoldcarry;
      8'b00100000: n11899 = decode_useoldcarry;
      8'b00010000: n11899 = decode_useoldcarry;
      8'b00001000: n11899 = decode_useoldcarry;
      8'b00000100: n11899 = decode_useoldcarry;
      8'b00000010: n11899 = decode_useoldcarry;
      8'b00000001: n11899 = n11445;
      default: n11899 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11902 = n11864;
      8'b01000000: n11902 = 1'b1;
      8'b00100000: n11902 = 1'b1;
      8'b00010000: n11902 = 1'b1;
      8'b00001000: n11902 = 1'b1;
      8'b00000100: n11902 = 1'b1;
      8'b00000010: n11902 = n11585;
      8'b00000001: n11902 = n11571;
      default: n11902 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11905 = decode_muladd;
      8'b01000000: n11905 = decode_muladd;
      8'b00100000: n11905 = decode_muladd;
      8'b00010000: n11905 = decode_muladd;
      8'b00001000: n11905 = decode_muladd;
      8'b00000100: n11905 = decode_muladd;
      8'b00000010: n11905 = n11586;
      8'b00000001: n11905 = decode_muladd;
      default: n11905 = 4'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11907 = decode_mul_signed;
      8'b01000000: n11907 = decode_mul_signed;
      8'b00100000: n11907 = decode_mul_signed;
      8'b00010000: n11907 = decode_mul_signed;
      8'b00001000: n11907 = decode_mul_signed;
      8'b00000100: n11907 = decode_mul_signed;
      8'b00000010: n11907 = n11587;
      8'b00000001: n11907 = decode_mul_signed;
      default: n11907 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11909 = decode_mul_useadd;
      8'b01000000: n11909 = decode_mul_useadd;
      8'b00100000: n11909 = decode_mul_useadd;
      8'b00010000: n11909 = decode_mul_useadd;
      8'b00001000: n11909 = decode_mul_useadd;
      8'b00000100: n11909 = decode_mul_useadd;
      8'b00000010: n11909 = n11588;
      8'b00000001: n11909 = decode_mul_useadd;
      default: n11909 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11911 = decode_mul_long;
      8'b01000000: n11911 = decode_mul_long;
      8'b00100000: n11911 = decode_mul_long;
      8'b00010000: n11911 = decode_mul_long;
      8'b00001000: n11911 = decode_mul_long;
      8'b00000100: n11911 = decode_mul_long;
      8'b00000010: n11911 = n11593;
      8'b00000001: n11911 = decode_mul_long;
      default: n11911 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11913 = n11866;
      8'b01000000: n11913 = decode_writeback;
      8'b00100000: n11913 = decode_writeback;
      8'b00010000: n11913 = decode_writeback;
      8'b00001000: n11913 = decode_writeback;
      8'b00000100: n11913 = decode_writeback;
      8'b00000010: n11913 = decode_writeback;
      8'b00000001: n11913 = n11572;
      default: n11913 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11916 = 1'b0;
      8'b01000000: n11916 = 1'b0;
      8'b00100000: n11916 = 1'b0;
      8'b00010000: n11916 = 1'b0;
      8'b00001000: n11916 = 1'b0;
      8'b00000100: n11916 = 1'b0;
      8'b00000010: n11916 = 1'b0;
      8'b00000001: n11916 = n11574;
      default: n11916 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11921 = decode_set_thumbmode;
      8'b01000000: n11921 = decode_set_thumbmode;
      8'b00100000: n11921 = decode_set_thumbmode;
      8'b00010000: n11921 = decode_set_thumbmode;
      8'b00001000: n11921 = 1'b1;
      8'b00000100: n11921 = 1'b0;
      8'b00000010: n11921 = decode_set_thumbmode;
      8'b00000001: n11921 = decode_set_thumbmode;
      default: n11921 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11925 = decode_branch_usereg;
      8'b01000000: n11925 = decode_branch_usereg;
      8'b00100000: n11925 = decode_branch_usereg;
      8'b00010000: n11925 = decode_branch_usereg;
      8'b00001000: n11925 = 1'b1;
      8'b00000100: n11925 = 1'b0;
      8'b00000010: n11925 = decode_branch_usereg;
      8'b00000001: n11925 = decode_branch_usereg;
      default: n11925 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11928 = decode_branch_link;
      8'b01000000: n11928 = decode_branch_link;
      8'b00100000: n11928 = decode_branch_link;
      8'b00010000: n11928 = decode_branch_link;
      8'b00001000: n11928 = 1'b0;
      8'b00000100: n11928 = n11600;
      8'b00000010: n11928 = decode_branch_link;
      8'b00000001: n11928 = decode_branch_link;
      default: n11928 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11930 = decode_branch_immi;
      8'b01000000: n11930 = decode_branch_immi;
      8'b00100000: n11930 = decode_branch_immi;
      8'b00010000: n11930 = decode_branch_immi;
      8'b00001000: n11930 = decode_branch_immi;
      8'b00000100: n11930 = n11608;
      8'b00000010: n11930 = decode_branch_immi;
      8'b00000001: n11930 = decode_branch_immi;
      default: n11930 = 26'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11932 = decode_datatransfer_type;
      8'b01000000: n11932 = decode_datatransfer_type;
      8'b00100000: n11932 = decode_datatransfer_type;
      8'b00010000: n11932 = n11698;
      8'b00001000: n11932 = decode_datatransfer_type;
      8'b00000100: n11932 = decode_datatransfer_type;
      8'b00000010: n11932 = decode_datatransfer_type;
      8'b00000001: n11932 = decode_datatransfer_type;
      default: n11932 = 2'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11934 = decode_datatransfer_preadd;
      8'b01000000: n11934 = decode_datatransfer_preadd;
      8'b00100000: n11934 = n11726;
      8'b00010000: n11934 = n11617;
      8'b00001000: n11934 = decode_datatransfer_preadd;
      8'b00000100: n11934 = decode_datatransfer_preadd;
      8'b00000010: n11934 = decode_datatransfer_preadd;
      8'b00000001: n11934 = decode_datatransfer_preadd;
      default: n11934 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11936 = decode_datatransfer_addup;
      8'b01000000: n11936 = decode_datatransfer_addup;
      8'b00100000: n11936 = n11727;
      8'b00010000: n11936 = n11618;
      8'b00001000: n11936 = decode_datatransfer_addup;
      8'b00000100: n11936 = decode_datatransfer_addup;
      8'b00000010: n11936 = decode_datatransfer_addup;
      8'b00000001: n11936 = decode_datatransfer_addup;
      default: n11936 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11939 = 1'b0;
      8'b01000000: n11939 = 1'b0;
      8'b00100000: n11939 = n11736;
      8'b00010000: n11939 = n11699;
      8'b00001000: n11939 = 1'b0;
      8'b00000100: n11939 = 1'b0;
      8'b00000010: n11939 = 1'b0;
      8'b00000001: n11939 = 1'b0;
      default: n11939 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11942 = decode_datatransfer_addvalue;
      8'b01000000: n11942 = decode_datatransfer_addvalue;
      8'b00100000: n11942 = decode_datatransfer_addvalue;
      8'b00010000: n11942 = n11700;
      8'b00001000: n11942 = decode_datatransfer_addvalue;
      8'b00000100: n11942 = decode_datatransfer_addvalue;
      8'b00000010: n11942 = decode_datatransfer_addvalue;
      8'b00000001: n11942 = decode_datatransfer_addvalue;
      default: n11942 = 12'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11945 = 1'b0;
      8'b01000000: n11945 = 1'b0;
      8'b00100000: n11945 = 1'b0;
      8'b00010000: n11945 = n11703;
      8'b00001000: n11945 = 1'b0;
      8'b00000100: n11945 = 1'b0;
      8'b00000010: n11945 = 1'b0;
      8'b00000001: n11945 = 1'b0;
      default: n11945 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11949 = 1'b0;
      8'b01000000: n11949 = 1'b0;
      8'b00100000: n11949 = 1'b0;
      8'b00010000: n11949 = n11705;
      8'b00001000: n11949 = 1'b0;
      8'b00000100: n11949 = 1'b0;
      8'b00000010: n11949 = 1'b0;
      8'b00000001: n11949 = 1'b0;
      default: n11949 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11953 = 1'b0;
      8'b01000000: n11953 = 1'b0;
      8'b00100000: n11953 = 1'b0;
      8'b00010000: n11953 = n11708;
      8'b00001000: n11953 = 1'b0;
      8'b00000100: n11953 = 1'b0;
      8'b00000010: n11953 = 1'b0;
      8'b00000001: n11953 = 1'b0;
      default: n11953 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11956 = decode_block_usermoderegs;
      8'b01000000: n11956 = decode_block_usermoderegs;
      8'b00100000: n11956 = n11765;
      8'b00010000: n11956 = decode_block_usermoderegs;
      8'b00001000: n11956 = decode_block_usermoderegs;
      8'b00000100: n11956 = decode_block_usermoderegs;
      8'b00000010: n11956 = decode_block_usermoderegs;
      8'b00000001: n11956 = decode_block_usermoderegs;
      default: n11956 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11958 = decode_block_switchmode;
      8'b01000000: n11958 = decode_block_switchmode;
      8'b00100000: n11958 = n11768;
      8'b00010000: n11958 = decode_block_switchmode;
      8'b00001000: n11958 = decode_block_switchmode;
      8'b00000100: n11958 = decode_block_switchmode;
      8'b00000010: n11958 = decode_block_switchmode;
      8'b00000001: n11958 = decode_block_switchmode;
      default: n11958 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11960 = decode_block_addrmod;
      8'b01000000: n11960 = decode_block_addrmod;
      8'b00100000: n11960 = n11818;
      8'b00010000: n11960 = decode_block_addrmod;
      8'b00001000: n11960 = decode_block_addrmod;
      8'b00000100: n11960 = decode_block_addrmod;
      8'b00000010: n11960 = decode_block_addrmod;
      8'b00000001: n11960 = decode_block_addrmod;
      default: n11960 = 8'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11962 = decode_block_endmod;
      8'b01000000: n11962 = decode_block_endmod;
      8'b00100000: n11962 = n11835;
      8'b00010000: n11962 = decode_block_endmod;
      8'b00001000: n11962 = decode_block_endmod;
      8'b00000100: n11962 = decode_block_endmod;
      8'b00000010: n11962 = decode_block_endmod;
      8'b00000001: n11962 = decode_block_endmod;
      default: n11962 = 8'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11964 = decode_block_addrmod_baserlist;
      8'b01000000: n11964 = decode_block_addrmod_baserlist;
      8'b00100000: n11964 = n11837;
      8'b00010000: n11964 = decode_block_addrmod_baserlist;
      8'b00001000: n11964 = decode_block_addrmod_baserlist;
      8'b00000100: n11964 = decode_block_addrmod_baserlist;
      8'b00000010: n11964 = decode_block_addrmod_baserlist;
      8'b00000001: n11964 = decode_block_addrmod_baserlist;
      default: n11964 = 8'bX;
    endcase
  assign n11965 = decode_block_reglist[14:0]; // extract
  always @*
    case (n11869)
      8'b10000000: n11967 = n11965;
      8'b01000000: n11967 = n11965;
      8'b00100000: n11967 = n11743;
      8'b00010000: n11967 = n11965;
      8'b00001000: n11967 = n11965;
      8'b00000100: n11967 = n11965;
      8'b00000010: n11967 = n11965;
      8'b00000001: n11967 = n11965;
      default: n11967 = 15'bX;
    endcase
  assign n11968 = decode_block_reglist[15]; // extract
  always @*
    case (n11869)
      8'b10000000: n11970 = n11968;
      8'b01000000: n11970 = n11968;
      8'b00100000: n11970 = n11742;
      8'b00010000: n11970 = n11968;
      8'b00001000: n11970 = n11968;
      8'b00000100: n11970 = n11968;
      8'b00000010: n11970 = n11968;
      8'b00000001: n11970 = n11968;
      default: n11970 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11972 = decode_block_emptylist;
      8'b01000000: n11972 = decode_block_emptylist;
      8'b00100000: n11972 = n11746;
      8'b00010000: n11972 = decode_block_emptylist;
      8'b00001000: n11972 = decode_block_emptylist;
      8'b00000100: n11972 = decode_block_emptylist;
      8'b00000010: n11972 = decode_block_emptylist;
      8'b00000001: n11972 = decode_block_emptylist;
      default: n11972 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11974 = decode_psr_with_spsr;
      8'b01000000: n11974 = decode_psr_with_spsr;
      8'b00100000: n11974 = decode_psr_with_spsr;
      8'b00010000: n11974 = decode_psr_with_spsr;
      8'b00001000: n11974 = decode_psr_with_spsr;
      8'b00000100: n11974 = decode_psr_with_spsr;
      8'b00000010: n11974 = decode_psr_with_spsr;
      8'b00000001: n11974 = n11575;
      default: n11974 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11977 = 1'b0;
      8'b01000000: n11977 = 1'b0;
      8'b00100000: n11977 = 1'b0;
      8'b00010000: n11977 = 1'b0;
      8'b00001000: n11977 = 1'b0;
      8'b00000100: n11977 = 1'b0;
      8'b00000010: n11977 = 1'b0;
      8'b00000001: n11977 = n11577;
      default: n11977 = 1'bX;
    endcase
  always @*
    case (n11869)
      8'b10000000: n11981 = 1'b0;
      8'b01000000: n11981 = 1'b0;
      8'b00100000: n11981 = 1'b0;
      8'b00010000: n11981 = 1'b0;
      8'b00001000: n11981 = 1'b0;
      8'b00000100: n11981 = 1'b0;
      8'b00000010: n11981 = 1'b0;
      8'b00000001: n11981 = n11579;
      default: n11981 = 1'bX;
    endcase
  assign n12028 = {n11970, n11967};
  assign n12056 = ~gb_on;
  assign n12057 = wait_cnt_value[1:0]; // extract
  assign n12064 = {1'b0, n15402};  // uext
  assign n12065 = wait_cnt_value[1:0]; // extract
  assign n12071 = {1'b0, n15401};  // uext
  assign n12072 = wait_cnt_value[3:2]; // extract
  assign n12079 = {1'b0, n15410};  // uext
  assign n12080 = wait_cnt_value[4]; // extract
  assign n12087 = {1'b0, n15414};  // uext
  assign n12088 = wait_cnt_value[3:2]; // extract
  assign n12094 = {1'b0, n15409};  // uext
  assign n12095 = wait_cnt_value[4]; // extract
  assign n12101 = {1'b0, n15413};  // uext
  assign n12102 = wait_cnt_value[6:5]; // extract
  assign n12108 = {1'b0, n15408};  // uext
  assign n12109 = wait_cnt_value[7]; // extract
  assign n12116 = {1'b0, n15418};  // uext
  assign n12117 = wait_cnt_value[6:5]; // extract
  assign n12123 = {1'b0, n15407};  // uext
  assign n12124 = wait_cnt_value[7]; // extract
  assign n12130 = {1'b0, n15417};  // uext
  assign n12131 = wait_cnt_value[9:8]; // extract
  assign n12137 = {1'b0, n15406};  // uext
  assign n12138 = wait_cnt_value[10]; // extract
  assign n12145 = {1'b0, n15422};  // uext
  assign n12146 = wait_cnt_value[9:8]; // extract
  assign n12152 = {1'b0, n15405};  // uext
  assign n12153 = wait_cnt_value[10]; // extract
  assign n12159 = {1'b0, n15421};  // uext
  assign n12160 = wait_cnt_value[14]; // extract
  assign n12161 = {n12079, n12094, n12108, n12123, n12137, n12152, n12064};
  assign n12162 = memorywait16[39:5]; // extract
  assign n12163 = wait_cnt_update ? n12161 : n12162;
  assign n12164 = {n12087, n12101, n12116, n12130, n12145, n12159, n12071};
  assign n12165 = memorywaitseq16[39:5]; // extract
  assign n12166 = wait_cnt_update ? n12164 : n12165;
  assign n12167 = wait_cnt_update ? n12160 : busprefetchenable;
  assign n12168 = memorywait16[39:35]; // extract
  assign n12169 = {27'b0, n12168};  // uext
  assign n12170 = memorywaitseq16[39:35]; // extract
  assign n12171 = {27'b0, n12170};  // uext
  assign n12172 = n12169 + n12171;
  assign n12174 = n12172 + 32'b00000000000000000000000000000001;
  assign n12175 = n12174[4:0];  // trunc
  assign n12176 = memorywaitseq16[39:35]; // extract
  assign n12177 = {27'b0, n12176};  // uext
  assign n12178 = memorywaitseq16[39:35]; // extract
  assign n12179 = {27'b0, n12178};  // uext
  assign n12180 = n12177 + n12179;
  assign n12182 = n12180 + 32'b00000000000000000000000000000001;
  assign n12183 = n12182[4:0];  // trunc
  assign n12184 = memorywait16[34:30]; // extract
  assign n12185 = {27'b0, n12184};  // uext
  assign n12186 = memorywaitseq16[34:30]; // extract
  assign n12187 = {27'b0, n12186};  // uext
  assign n12188 = n12185 + n12187;
  assign n12190 = n12188 + 32'b00000000000000000000000000000001;
  assign n12191 = n12190[4:0];  // trunc
  assign n12192 = memorywaitseq16[34:30]; // extract
  assign n12193 = {27'b0, n12192};  // uext
  assign n12194 = memorywaitseq16[34:30]; // extract
  assign n12195 = {27'b0, n12194};  // uext
  assign n12196 = n12193 + n12195;
  assign n12198 = n12196 + 32'b00000000000000000000000000000001;
  assign n12199 = n12198[4:0];  // trunc
  assign n12200 = memorywait16[29:25]; // extract
  assign n12201 = {27'b0, n12200};  // uext
  assign n12202 = memorywaitseq16[29:25]; // extract
  assign n12203 = {27'b0, n12202};  // uext
  assign n12204 = n12201 + n12203;
  assign n12206 = n12204 + 32'b00000000000000000000000000000001;
  assign n12207 = n12206[4:0];  // trunc
  assign n12208 = memorywaitseq16[29:25]; // extract
  assign n12209 = {27'b0, n12208};  // uext
  assign n12210 = memorywaitseq16[29:25]; // extract
  assign n12211 = {27'b0, n12210};  // uext
  assign n12212 = n12209 + n12211;
  assign n12214 = n12212 + 32'b00000000000000000000000000000001;
  assign n12215 = n12214[4:0];  // trunc
  assign n12216 = memorywait16[24:20]; // extract
  assign n12217 = {27'b0, n12216};  // uext
  assign n12218 = memorywaitseq16[24:20]; // extract
  assign n12219 = {27'b0, n12218};  // uext
  assign n12220 = n12217 + n12219;
  assign n12222 = n12220 + 32'b00000000000000000000000000000001;
  assign n12223 = n12222[4:0];  // trunc
  assign n12224 = memorywaitseq16[24:20]; // extract
  assign n12225 = {27'b0, n12224};  // uext
  assign n12226 = memorywaitseq16[24:20]; // extract
  assign n12227 = {27'b0, n12226};  // uext
  assign n12228 = n12225 + n12227;
  assign n12230 = n12228 + 32'b00000000000000000000000000000001;
  assign n12231 = n12230[4:0];  // trunc
  assign n12232 = memorywait16[19:15]; // extract
  assign n12233 = {27'b0, n12232};  // uext
  assign n12234 = memorywaitseq16[19:15]; // extract
  assign n12235 = {27'b0, n12234};  // uext
  assign n12236 = n12233 + n12235;
  assign n12238 = n12236 + 32'b00000000000000000000000000000001;
  assign n12239 = n12238[4:0];  // trunc
  assign n12240 = memorywaitseq16[19:15]; // extract
  assign n12241 = {27'b0, n12240};  // uext
  assign n12242 = memorywaitseq16[19:15]; // extract
  assign n12243 = {27'b0, n12242};  // uext
  assign n12244 = n12241 + n12243;
  assign n12246 = n12244 + 32'b00000000000000000000000000000001;
  assign n12247 = n12246[4:0];  // trunc
  assign n12248 = memorywait16[14:10]; // extract
  assign n12249 = {27'b0, n12248};  // uext
  assign n12250 = memorywaitseq16[14:10]; // extract
  assign n12251 = {27'b0, n12250};  // uext
  assign n12252 = n12249 + n12251;
  assign n12254 = n12252 + 32'b00000000000000000000000000000001;
  assign n12255 = n12254[4:0];  // trunc
  assign n12256 = memorywaitseq16[14:10]; // extract
  assign n12257 = {27'b0, n12256};  // uext
  assign n12258 = memorywaitseq16[14:10]; // extract
  assign n12259 = {27'b0, n12258};  // uext
  assign n12260 = n12257 + n12259;
  assign n12262 = n12260 + 32'b00000000000000000000000000000001;
  assign n12263 = n12262[4:0];  // trunc
  assign n12264 = memorywait16[9:5]; // extract
  assign n12265 = {27'b0, n12264};  // uext
  assign n12266 = memorywaitseq16[9:5]; // extract
  assign n12267 = {27'b0, n12266};  // uext
  assign n12268 = n12265 + n12267;
  assign n12270 = n12268 + 32'b00000000000000000000000000000001;
  assign n12271 = n12270[4:0];  // trunc
  assign n12272 = memorywaitseq16[9:5]; // extract
  assign n12273 = {27'b0, n12272};  // uext
  assign n12274 = memorywaitseq16[9:5]; // extract
  assign n12275 = {27'b0, n12274};  // uext
  assign n12276 = n12273 + n12275;
  assign n12278 = n12276 + 32'b00000000000000000000000000000001;
  assign n12279 = n12278[4:0];  // trunc
  assign n12280 = {n12175, n12191, n12207, n12223, n12239, n12255, n12271};
  assign n12281 = memorywait32[39:5]; // extract
  assign n12282 = wait_cnt_update_1 ? n12280 : n12281;
  assign n12283 = {n12183, n12199, n12215, n12231, n12247, n12263, n12279};
  assign n12284 = memorywaitseq32[39:5]; // extract
  assign n12285 = wait_cnt_update_1 ? n12283 : n12284;
  assign n12287 = memorywait16[4:0]; // extract
  assign n12288 = n12056 ? 5'b00000 : n12287;
  assign n12290 = n12056 ? 35'b00100001000010000100001000010000100 : n12163;
  assign n12292 = memorywait16[79:40]; // extract
  assign n12293 = n12056 ? 40'b0000000000000100000000000000000000000000 : n12292;
  assign n12295 = memorywait32[4:0]; // extract
  assign n12296 = n12056 ? 5'b00000 : n12295;
  assign n12298 = n12056 ? 35'b00111001110100101001011010110100100 : n12282;
  assign n12300 = memorywait32[79:40]; // extract
  assign n12301 = n12056 ? 40'b0000000000001010000000000000010000100000 : n12300;
  assign n12303 = memorywaitseq16[4:0]; // extract
  assign n12304 = n12056 ? 5'b00000 : n12303;
  assign n12306 = n12056 ? 35'b00010000100010000100010000100000100 : n12166;
  assign n12308 = memorywaitseq16[79:40]; // extract
  assign n12309 = n12056 ? 40'b0000000000000100000000000000000000000000 : n12308;
  assign n12311 = memorywaitseq32[4:0]; // extract
  assign n12312 = n12056 ? 5'b00000 : n12311;
  assign n12314 = n12056 ? 35'b00101001010100101001100011000100100 : n12285;
  assign n12316 = memorywaitseq32[79:40]; // extract
  assign n12317 = n12056 ? 40'b0000000000001010000000000000010000100000 : n12316;
  assign n12319 = n12056 ? 1'b0 : n12167;
  assign n12320 = pc[27:24]; // extract
  assign n12323 = 4'b1111 - n12320;
  assign n12326 = {27'b0, n15522};  // uext
  assign n12328 = $signed(32'b00000000000000000000000000001000) * $signed(n12326); // smul
  assign n12329 = n12328[6:0];  // trunc
  assign n12330 = busprefetchenable & busprefetchadd;
  assign n12331 = {25'b0, busprefetchcnt};  // uext
  assign n12332 = {27'b0, prefetch_addcycles};  // uext
  assign n12333 = n12331 + n12332;
  assign n12334 = {25'b0, busprefetchmax};  // uext
  assign n12335 = $signed(n12333) >= $signed(n12334);
  assign n12336 = {25'b0, busprefetchcnt};  // uext
  assign n12337 = {27'b0, prefetch_addcycles};  // uext
  assign n12338 = n12336 + n12337;
  assign n12339 = n12338[6:0];  // trunc
  assign n12340 = n12335 ? busprefetchmax : n12339;
  assign n12341 = n12330 ? n12340 : busprefetchcnt;
  assign n12342 = {25'b0, busprefetchcnt};  // uext
  assign n12343 = {27'b0, prefetch_subcycles};  // uext
  assign n12344 = n12342 - n12343;
  assign n12346 = $signed(n12344) < $signed(32'b00000000000000000000000000000000);
  assign n12347 = {25'b0, busprefetchcnt};  // uext
  assign n12348 = {27'b0, prefetch_subcycles};  // uext
  assign n12349 = n12347 - n12348;
  assign n12350 = n12349[6:0];  // trunc
  assign n12352 = n12346 ? 7'b0000000 : n12350;
  assign n12353 = busprefetchsub ? n12352 : n12341;
  assign n12354 = pc[27:24]; // extract
  assign n12356 = $unsigned(n12354) < $unsigned(4'b1000);
  assign n12357 = busprefetchclear | n12356;
  assign n12359 = n12357 ? 7'b0000000 : n12353;
  assign n12360 = {n12293, n12290, n12288};
  assign n12362 = {n12301, n12298, n12296};
  assign n12364 = {n12309, n12306, n12304};
  assign n12366 = {n12317, n12314, n12312};
  assign n12373 = busaddress[27:24]; // extract
  assign n12376 = 4'b1111 - n12373;
  assign n12379 = busaddress[27:24]; // extract
  assign n12382 = 4'b1111 - n12379;
  assign n12385 = busaddress[27:24]; // extract
  assign n12388 = 4'b1111 - n12385;
  assign n12391 = pc[27:24]; // extract
  assign n12394 = 4'b1111 - n12391;
  assign n12397 = pc[27:24]; // extract
  assign n12400 = 4'b1111 - n12397;
  assign n12403 = pc[27:24]; // extract
  assign n12406 = 4'b1111 - n12403;
  assign n12409 = pc[27:24]; // extract
  assign n12412 = 4'b1111 - n12409;
  assign n12415 = new_pc[27:24]; // extract
  assign n12418 = 4'b1111 - n12415;
  assign n12421 = new_pc[27:24]; // extract
  assign n12424 = 4'b1111 - n12421;
  assign n12427 = new_pc[27:24]; // extract
  assign n12430 = 4'b1111 - n12427;
  assign n12433 = new_pc[27:24]; // extract
  assign n12436 = 4'b1111 - n12433;
  assign n12441 = {25'b0, busprefetchcnt};  // uext
  assign n12442 = {27'b0, codeticksaccess16};  // uext
  assign n12443 = $signed(n12441) > $signed(n12442);
  assign n12444 = {27'b0, codeticksaccess16};  // uext
  assign n12445 = {25'b0, busprefetchcnt};  // uext
  assign n12446 = n12444 - n12445;
  assign n12447 = n12446[4:0];  // trunc
  assign n12449 = n12443 ? 5'b00000 : n12447;
  assign n12450 = {25'b0, busprefetchcnt};  // uext
  assign n12451 = {27'b0, codeticksaccessseq16};  // uext
  assign n12452 = $signed(n12450) > $signed(n12451);
  assign n12453 = {27'b0, codeticksaccessseq16};  // uext
  assign n12454 = {25'b0, busprefetchcnt};  // uext
  assign n12455 = n12453 - n12454;
  assign n12456 = n12455[4:0];  // trunc
  assign n12458 = n12452 ? 5'b00000 : n12456;
  assign n12459 = {25'b0, busprefetchcnt};  // uext
  assign n12460 = {27'b0, codeticksaccess32};  // uext
  assign n12461 = $signed(n12459) > $signed(n12460);
  assign n12462 = {27'b0, codeticksaccess32};  // uext
  assign n12463 = {25'b0, busprefetchcnt};  // uext
  assign n12464 = n12462 - n12463;
  assign n12465 = n12464[4:0];  // trunc
  assign n12467 = n12461 ? 5'b00000 : n12465;
  assign n12468 = {25'b0, busprefetchcnt};  // uext
  assign n12469 = {27'b0, codeticksaccessseq32};  // uext
  assign n12470 = $signed(n12468) > $signed(n12469);
  assign n12471 = {27'b0, codeticksaccessseq32};  // uext
  assign n12472 = {25'b0, busprefetchcnt};  // uext
  assign n12473 = n12471 - n12472;
  assign n12474 = n12473[4:0];  // trunc
  assign n12476 = n12470 ? 5'b00000 : n12474;
  assign n12477 = thumbmode ? n12449 : n12467;
  assign n12478 = thumbmode ? n12458 : n12476;
  assign n12479 = thumbmode ? codeticksaccess16 : codeticksaccess32;
  assign n12480 = thumbmode ? codeticksaccessseq16 : codeticksaccessseq32;
  assign n12489 = writeback_reg == 4'b1111;
  assign n12490 = n12489 & execute_writeback_calc;
  assign n12491 = ~blockr15jump;
  assign n12492 = n12491 & n12490;
  assign n12493 = calc_result[31:1]; // extract
  assign n12495 = {n12493, 1'b0};
  assign n12496 = calc_result[31:2]; // extract
  assign n12498 = {n12496, 2'b00};
  assign n12499 = thumbmode ? n12495 : n12498;
  assign n12500 = n12492 ? n12499 : new_pc;
  assign n12503 = n12492 ? 1'b1 : 1'b0;
  assign n12505 = {27'b0, codeticksaccessseqjump16};  // uext
  assign n12507 = $signed(n12505) * $signed(32'b00000000000000000000000000000010); // smul
  assign n12509 = 32'b00000000000000000000000000000011 + n12507;
  assign n12510 = {27'b0, codeticksaccessjump16};  // uext
  assign n12511 = n12509 + n12510;
  assign n12512 = n12511[4:0];  // trunc
  assign n12513 = {27'b0, codeticksaccessseqjump32};  // uext
  assign n12515 = $signed(n12513) * $signed(32'b00000000000000000000000000000010); // smul
  assign n12517 = 32'b00000000000000000000000000000011 + n12515;
  assign n12518 = {27'b0, codeticksaccessjump32};  // uext
  assign n12519 = n12517 + n12518;
  assign n12520 = n12519[4:0];  // trunc
  assign n12521 = thumbmode ? n12512 : n12520;
  assign n12524 = branchnext ? 1'b1 : 1'b0;
  assign n12527 = branchnext ? n12521 : 5'b00000;
  assign n12530 = branchnext ? 1'b1 : 1'b0;
  assign n12533 = branchnext ? 1'b1 : 1'b0;
  assign n12536 = execute_pcprev + 32'b00000000000000000000000000000100;
  assign n12538 = cpu_mode != 4'b0010;
  assign n12541 = n12538 ? 1'b1 : 1'b0;
  assign n12543 = irq_calc ? 1'b0 : thumbmode;
  assign n12545 = irq_calc ? 1'b1 : irq_disable;
  assign n12547 = irq_calc ? 4'b0010 : cpu_mode;
  assign n12548 = irq_calc ? cpu_mode : cpu_mode_old;
  assign n12550 = irq_calc ? 1'b1 : n12524;
  assign n12552 = irq_calc ? 32'b00000000000000000000000000011000 : n12500;
  assign n12554 = irq_calc ? 1'b1 : n12533;
  assign n12555 = irq_calc ? n12536 : calc_result;
  assign n12557 = irq_calc ? 4'b1110 : writeback_reg;
  assign n12560 = irq_calc ? 1'b1 : 1'b0;
  assign n12563 = irq_calc ? n12541 : 1'b0;
  assign n12567 = irq_calc ? 1'b1 : 1'b0;
  assign n12571 = irq_calc ? 1'b1 : 1'b0;
  assign n12575 = execute_switch_op ? 3'b011 : 3'b100;
  assign n12577 = execute_alu_use_shift ? 3'b001 : n12575;
  assign n12580 = execute_alu_use_shift ? 1'b1 : 1'b0;
  assign n12581 = execute_start ? n12577 : alu_stage;
  assign n12583 = execute_start ? n12580 : 1'b0;
  assign n12585 = {1'b0, execute_rn_op1};  // uext
  assign n12587 = 5'b10001 - n12585;
  assign n12591 = n15536[1]; // extract
  assign n12592 = execute_clearbit1 ? 1'b0 : n12591;
  assign n12593 = n15536[31:2]; // extract
  assign n12594 = n15536[0]; // extract
  assign n12596 = {1'b0, execute_rm_op2};  // uext
  assign n12598 = 5'b10001 - n12596;
  assign n12602 = {1'b0, execute_rm_op2};  // uext
  assign n12604 = 5'b10001 - n12602;
  assign n12607 = execute_alu_use_immi ? execute_immidiate : n15539;
  assign n12608 = execute_alu_use_immi ? shiftreg : n15542;
  assign n12609 = execute_shiftsettings[7:4]; // extract
  assign n12611 = {1'b0, n12609};  // uext
  assign n12613 = 5'b10001 - n12611;
  assign n12616 = execute_useoldcarry ? flag_carry : execute_shiftcarry;
  assign n12618 = alu_stage == 3'b000;
  assign n12620 = execute_shiftsettings == 8'b00000000;
  assign n12623 = execute_switch_op ? 3'b011 : 3'b100;
  assign n12625 = n12620 ? n12623 : 3'b010;
  assign n12627 = n12620 ? shiftwait : 2'b10;
  assign n12628 = execute_shiftsettings[0]; // extract
  assign n12630 = execute_rn_op1 == 4'b1111;
  assign n12631 = n12640 ? regs_plus_12 : alu_op1;
  assign n12633 = n12628 ? 5'b00001 : n12527;
  assign n12636 = n12628 ? 1'b1 : 1'b0;
  assign n12639 = n12628 ? 5'b00001 : 5'b00000;
  assign n12640 = n12630 & n12628;
  assign n12642 = alu_stage == 3'b001;
  assign n12643 = {30'b0, shiftwait};  // uext
  assign n12645 = $signed(n12643) > $signed(32'b00000000000000000000000000000000);
  assign n12646 = {30'b0, shiftwait};  // uext
  assign n12648 = n12646 - 32'b00000000000000000000000000000001;
  assign n12649 = n12648[1:0];  // trunc
  assign n12652 = execute_switch_op ? 3'b011 : 3'b100;
  assign n12653 = n12645 ? alu_stage : n12652;
  assign n12654 = n12645 ? alu_op2 : shiftresult;
  assign n12655 = n12645 ? alu_shiftercarry : shiftercarry;
  assign n12656 = n12645 ? n12649 : shiftwait;
  assign n12658 = alu_stage == 3'b010;
  assign n12660 = alu_stage == 3'b011;
  assign n12661 = alu_op1 & alu_op2;
  assign n12663 = execute_functions_detail == 5'b00000;
  assign n12664 = alu_op1 ^ alu_op2;
  assign n12666 = execute_functions_detail == 5'b00001;
  assign n12667 = alu_op1 | alu_op2;
  assign n12669 = execute_functions_detail == 5'b00110;
  assign n12670 = ~alu_op2;
  assign n12671 = alu_op1 & n12670;
  assign n12673 = execute_functions_detail == 5'b01000;
  assign n12675 = execute_functions_detail == 5'b00111;
  assign n12676 = ~alu_op2;
  assign n12678 = execute_functions_detail == 5'b01001;
  assign n12680 = {1'b0, alu_op1};
  assign n12682 = {1'b0, alu_op2};
  assign n12683 = n12680 + n12682;
  assign n12685 = execute_functions_detail == 5'b00011;
  assign n12686 = alu_op1 - alu_op2;
  assign n12688 = execute_functions_detail == 5'b00010;
  assign n12690 = {1'b0, alu_op1};
  assign n12692 = {1'b0, alu_op2};
  assign n12693 = n12690 + n12692;
  assign n12695 = n12693 + 33'b000000000000000000000000000000001;
  assign n12697 = {1'b0, alu_op1};
  assign n12699 = {1'b0, alu_op2};
  assign n12700 = n12697 + n12699;
  assign n12701 = flag_carry ? n12695 : n12700;
  assign n12703 = execute_functions_detail == 5'b00100;
  assign n12704 = alu_op1 - alu_op2;
  assign n12705 = alu_op1 - alu_op2;
  assign n12707 = n12705 - 32'b00000000000000000000000000000001;
  assign n12708 = flag_carry ? n12704 : n12707;
  assign n12710 = execute_functions_detail == 5'b00101;
  assign n12711 = {n12710, n12703, n12688, n12685, n12678, n12675, n12673, n12669, n12666, n12663};
  always @*
    case (n12711)
      10'b1000000000: n12712 = n12708;
      10'b0100000000: n12712 = alu_result;
      10'b0010000000: n12712 = n12686;
      10'b0001000000: n12712 = alu_result;
      10'b0000100000: n12712 = n12676;
      10'b0000010000: n12712 = alu_op2;
      10'b0000001000: n12712 = n12671;
      10'b0000000100: n12712 = n12667;
      10'b0000000010: n12712 = n12664;
      10'b0000000001: n12712 = n12661;
      default: n12712 = alu_result;
    endcase
  always @*
    case (n12711)
      10'b1000000000: n12713 = alu_result_add;
      10'b0100000000: n12713 = n12701;
      10'b0010000000: n12713 = alu_result_add;
      10'b0001000000: n12713 = n12683;
      10'b0000100000: n12713 = alu_result_add;
      10'b0000010000: n12713 = alu_result_add;
      10'b0000001000: n12713 = alu_result_add;
      10'b0000000100: n12713 = alu_result_add;
      10'b0000000010: n12713 = alu_result_add;
      10'b0000000001: n12713 = alu_result_add;
      default: n12713 = alu_result_add;
    endcase
  assign n12715 = alu_stage == 3'b100;
  assign n12717 = execute_rdest != 4'b1111;
  assign n12718 = {27'b0, codeticksaccessseq1632};  // uext
  assign n12720 = 32'b00000000000000000000000000000001 + n12718;
  assign n12721 = n12720[4:0];  // trunc
  assign n12722 = n12717 ? n12721 : n12527;
  assign n12725 = n12717 ? 1'b1 : 1'b0;
  assign n12727 = n12717 ? codebaseaccessseq1632 : 5'b00000;
  assign n12728 = execute_leaveirp ? n12527 : n12722;
  assign n12730 = execute_leaveirp ? 1'b0 : n12725;
  assign n12732 = execute_leaveirp ? 5'b00000 : n12727;
  assign n12734 = execute_leaveirp ? n12554 : 1'b1;
  assign n12735 = execute_leaveirp ? n12557 : execute_rdest;
  assign n12736 = execute_leaveirp ? n12560 : execute_writeback;
  assign n12739 = execute_leaveirp ? 3'b110 : 3'b000;
  assign n12741 = alu_result == 32'b00000000000000000000000000000000;
  assign n12744 = n12741 ? 1'b1 : 1'b0;
  assign n12745 = alu_result[31]; // extract
  assign n12747 = execute_functions_detail == 5'b00000;
  assign n12749 = execute_functions_detail == 5'b00001;
  assign n12751 = execute_functions_detail == 5'b00110;
  assign n12753 = execute_functions_detail == 5'b01000;
  assign n12755 = execute_functions_detail == 5'b00111;
  assign n12757 = execute_functions_detail == 5'b01001;
  assign n12758 = alu_result_add[31:0]; // extract
  assign n12760 = n12758 == 32'b00000000000000000000000000000000;
  assign n12763 = n12760 ? 1'b1 : 1'b0;
  assign n12764 = alu_result_add[31]; // extract
  assign n12765 = alu_result_add[32]; // extract
  assign n12766 = alu_op1[31]; // extract
  assign n12767 = alu_result_add[31]; // extract
  assign n12768 = n12766 ^ n12767;
  assign n12769 = alu_op2[31]; // extract
  assign n12770 = alu_result_add[31]; // extract
  assign n12771 = n12769 ^ n12770;
  assign n12772 = n12771 & n12768;
  assign n12775 = n12772 ? 1'b1 : 1'b0;
  assign n12777 = execute_functions_detail == 5'b00011;
  assign n12779 = execute_functions_detail == 5'b00100;
  assign n12780 = n12777 | n12779;
  assign n12781 = alu_op1[31]; // extract
  assign n12782 = alu_op2[31]; // extract
  assign n12783 = n12781 != n12782;
  assign n12784 = alu_op1[31]; // extract
  assign n12785 = alu_result[31]; // extract
  assign n12786 = n12784 != n12785;
  assign n12787 = n12786 & n12783;
  assign n12790 = n12787 ? 1'b1 : 1'b0;
  assign n12791 = $unsigned(alu_op1) >= $unsigned(alu_op2);
  assign n12794 = n12791 ? 1'b1 : 1'b0;
  assign n12796 = execute_functions_detail == 5'b00010;
  assign n12797 = alu_op1[31]; // extract
  assign n12798 = alu_op2[31]; // extract
  assign n12799 = n12797 != n12798;
  assign n12800 = alu_op1[31]; // extract
  assign n12801 = alu_result[31]; // extract
  assign n12802 = n12800 != n12801;
  assign n12803 = n12802 & n12799;
  assign n12806 = n12803 ? 1'b1 : 1'b0;
  assign n12807 = $unsigned(alu_op1) >= $unsigned(alu_op2);
  assign n12810 = n12807 ? 1'b1 : 1'b0;
  assign n12812 = alu_op1 == 32'b00000000000000000000000000000000;
  assign n12814 = alu_op1 - 32'b00000000000000000000000000000001;
  assign n12815 = $unsigned(n12814) >= $unsigned(alu_op2);
  assign n12818 = n12815 ? 1'b1 : 1'b0;
  assign n12820 = n12812 ? 1'b0 : n12818;
  assign n12821 = flag_carry ? n12810 : n12820;
  assign n12823 = execute_functions_detail == 5'b00101;
  assign n12824 = {n12823, n12796, n12780, n12757, n12755, n12753, n12751, n12749, n12747};
  always @*
    case (n12824)
      9'b100000000: n12825 = n12744;
      9'b010000000: n12825 = n12744;
      9'b001000000: n12825 = n12763;
      9'b000100000: n12825 = n12744;
      9'b000010000: n12825 = n12744;
      9'b000001000: n12825 = n12744;
      9'b000000100: n12825 = n12744;
      9'b000000010: n12825 = n12744;
      9'b000000001: n12825 = n12744;
      default: n12825 = n12744;
    endcase
  always @*
    case (n12824)
      9'b100000000: n12826 = n12821;
      9'b010000000: n12826 = n12794;
      9'b001000000: n12826 = n12765;
      9'b000100000: n12826 = alu_shiftercarry;
      9'b000010000: n12826 = alu_shiftercarry;
      9'b000001000: n12826 = alu_shiftercarry;
      9'b000000100: n12826 = alu_shiftercarry;
      9'b000000010: n12826 = alu_shiftercarry;
      9'b000000001: n12826 = alu_shiftercarry;
      default: n12826 = flag_carry;
    endcase
  always @*
    case (n12824)
      9'b100000000: n12827 = n12745;
      9'b010000000: n12827 = n12745;
      9'b001000000: n12827 = n12764;
      9'b000100000: n12827 = n12745;
      9'b000010000: n12827 = n12745;
      9'b000001000: n12827 = n12745;
      9'b000000100: n12827 = n12745;
      9'b000000010: n12827 = n12745;
      9'b000000001: n12827 = n12745;
      default: n12827 = n12745;
    endcase
  always @*
    case (n12824)
      9'b100000000: n12828 = n12806;
      9'b010000000: n12828 = n12790;
      9'b001000000: n12828 = n12775;
      9'b000100000: n12828 = flag_v_overflow;
      9'b000010000: n12828 = flag_v_overflow;
      9'b000001000: n12828 = flag_v_overflow;
      9'b000000100: n12828 = flag_v_overflow;
      9'b000000010: n12828 = flag_v_overflow;
      9'b000000001: n12828 = flag_v_overflow;
      default: n12828 = flag_v_overflow;
    endcase
  assign n12829 = execute_updateflags ? n12825 : flag_zero;
  assign n12830 = execute_updateflags ? n12826 : flag_carry;
  assign n12831 = execute_updateflags ? n12827 : flag_negative;
  assign n12832 = execute_updateflags ? n12828 : flag_v_overflow;
  assign n12834 = execute_functions_detail == 5'b00011;
  assign n12836 = execute_functions_detail == 5'b00100;
  assign n12837 = n12834 | n12836;
  assign n12838 = alu_result_add[31:0]; // extract
  assign n12839 = n12837 ? n12838 : alu_result;
  assign n12841 = alu_stage == 3'b101;
  assign n12842 = regs[3:0]; // extract
  assign n12843 = cpu_mode != n12842;
  assign n12845 = n12843 ? 1'b1 : n12563;
  assign n12847 = cpu_mode == 4'b0000;
  assign n12848 = regs[3:0]; // extract
  assign n12850 = n12848 == 4'b1111;
  assign n12851 = n12850 & n12847;
  assign n12853 = cpu_mode == 4'b1111;
  assign n12854 = regs[3:0]; // extract
  assign n12856 = n12854 == 4'b0000;
  assign n12857 = n12856 & n12853;
  assign n12858 = n12851 | n12857;
  assign n12860 = n12858 ? 1'b0 : n12845;
  assign n12861 = ~execute_leaveirp_user;
  assign n12862 = regs[3:0]; // extract
  assign n12863 = regs[5]; // extract
  assign n12864 = regs[6]; // extract
  assign n12865 = regs[7]; // extract
  assign n12866 = regs[31]; // extract
  assign n12867 = regs[30]; // extract
  assign n12868 = regs[29]; // extract
  assign n12869 = regs[28]; // extract
  assign n12870 = n12861 ? n12863 : n12543;
  assign n12871 = n12861 ? n12865 : n12545;
  assign n12872 = n12861 ? n12864 : fiq_disable;
  assign n12873 = n12861 ? n12867 : flag_zero;
  assign n12874 = n12861 ? n12868 : flag_carry;
  assign n12875 = n12861 ? n12866 : flag_negative;
  assign n12876 = n12861 ? n12869 : flag_v_overflow;
  assign n12877 = n12861 ? n12862 : n12547;
  assign n12879 = alu_stage == 3'b110;
  assign n12880 = {n12879, n12841, n12715, n12660, n12658, n12642, n12618};
  always @*
    case (n12880)
      7'b1000000: n12882 = n12870;
      7'b0100000: n12882 = n12543;
      7'b0010000: n12882 = n12543;
      7'b0001000: n12882 = n12543;
      7'b0000100: n12882 = n12543;
      7'b0000010: n12882 = n12543;
      7'b0000001: n12882 = n12543;
      default: n12882 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12884 = n12871;
      7'b0100000: n12884 = n12545;
      7'b0010000: n12884 = n12545;
      7'b0001000: n12884 = n12545;
      7'b0000100: n12884 = n12545;
      7'b0000010: n12884 = n12545;
      7'b0000001: n12884 = n12545;
      default: n12884 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12886 = n12872;
      7'b0100000: n12886 = fiq_disable;
      7'b0010000: n12886 = fiq_disable;
      7'b0001000: n12886 = fiq_disable;
      7'b0000100: n12886 = fiq_disable;
      7'b0000010: n12886 = fiq_disable;
      7'b0000001: n12886 = fiq_disable;
      default: n12886 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12888 = n12873;
      7'b0100000: n12888 = n12829;
      7'b0010000: n12888 = flag_zero;
      7'b0001000: n12888 = flag_zero;
      7'b0000100: n12888 = flag_zero;
      7'b0000010: n12888 = flag_zero;
      7'b0000001: n12888 = flag_zero;
      default: n12888 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12890 = n12874;
      7'b0100000: n12890 = n12830;
      7'b0010000: n12890 = flag_carry;
      7'b0001000: n12890 = flag_carry;
      7'b0000100: n12890 = flag_carry;
      7'b0000010: n12890 = flag_carry;
      7'b0000001: n12890 = flag_carry;
      default: n12890 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12892 = n12875;
      7'b0100000: n12892 = n12831;
      7'b0010000: n12892 = flag_negative;
      7'b0001000: n12892 = flag_negative;
      7'b0000100: n12892 = flag_negative;
      7'b0000010: n12892 = flag_negative;
      7'b0000001: n12892 = flag_negative;
      default: n12892 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12894 = n12876;
      7'b0100000: n12894 = n12832;
      7'b0010000: n12894 = flag_v_overflow;
      7'b0001000: n12894 = flag_v_overflow;
      7'b0000100: n12894 = flag_v_overflow;
      7'b0000010: n12894 = flag_v_overflow;
      7'b0000001: n12894 = flag_v_overflow;
      default: n12894 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12896 = n12877;
      7'b0100000: n12896 = n12547;
      7'b0010000: n12896 = n12547;
      7'b0001000: n12896 = n12547;
      7'b0000100: n12896 = n12547;
      7'b0000010: n12896 = n12547;
      7'b0000001: n12896 = n12547;
      default: n12896 = 4'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12898 = cpu_mode;
      7'b0100000: n12898 = n12548;
      7'b0010000: n12898 = n12548;
      7'b0001000: n12898 = n12548;
      7'b0000100: n12898 = n12548;
      7'b0000010: n12898 = n12548;
      7'b0000001: n12898 = n12548;
      default: n12898 = 4'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12900 = n12527;
      7'b0100000: n12900 = n12728;
      7'b0010000: n12900 = n12527;
      7'b0001000: n12900 = n12527;
      7'b0000100: n12900 = n12527;
      7'b0000010: n12900 = n12633;
      7'b0000001: n12900 = n12527;
      default: n12900 = 5'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12903 = 1'b0;
      7'b0100000: n12903 = 1'b0;
      7'b0010000: n12903 = 1'b0;
      7'b0001000: n12903 = 1'b0;
      7'b0000100: n12903 = 1'b0;
      7'b0000010: n12903 = n12636;
      7'b0000001: n12903 = 1'b0;
      default: n12903 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12906 = 1'b0;
      7'b0100000: n12906 = n12730;
      7'b0010000: n12906 = 1'b0;
      7'b0001000: n12906 = 1'b0;
      7'b0000100: n12906 = 1'b0;
      7'b0000010: n12906 = 1'b0;
      7'b0000001: n12906 = 1'b0;
      default: n12906 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12909 = 5'b00000;
      7'b0100000: n12909 = 5'b00000;
      7'b0010000: n12909 = 5'b00000;
      7'b0001000: n12909 = 5'b00000;
      7'b0000100: n12909 = 5'b00000;
      7'b0000010: n12909 = n12639;
      7'b0000001: n12909 = 5'b00000;
      default: n12909 = 5'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12912 = 5'b00000;
      7'b0100000: n12912 = n12732;
      7'b0010000: n12912 = 5'b00000;
      7'b0001000: n12912 = 5'b00000;
      7'b0000100: n12912 = 5'b00000;
      7'b0000010: n12912 = 5'b00000;
      7'b0000001: n12912 = 5'b00000;
      default: n12912 = 5'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12915 = 1'b1;
      7'b0100000: n12915 = n12734;
      7'b0010000: n12915 = n12554;
      7'b0001000: n12915 = n12554;
      7'b0000100: n12915 = n12554;
      7'b0000010: n12915 = n12554;
      7'b0000001: n12915 = n12554;
      default: n12915 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12917 = n12555;
      7'b0100000: n12917 = n12839;
      7'b0010000: n12917 = n12555;
      7'b0001000: n12917 = n12555;
      7'b0000100: n12917 = n12555;
      7'b0000010: n12917 = n12555;
      7'b0000001: n12917 = n12555;
      default: n12917 = 32'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12919 = execute_rdest;
      7'b0100000: n12919 = n12735;
      7'b0010000: n12919 = n12557;
      7'b0001000: n12919 = n12557;
      7'b0000100: n12919 = n12557;
      7'b0000010: n12919 = n12557;
      7'b0000001: n12919 = n12557;
      default: n12919 = 4'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12921 = execute_writeback;
      7'b0100000: n12921 = n12736;
      7'b0010000: n12921 = n12560;
      7'b0001000: n12921 = n12560;
      7'b0000100: n12921 = n12560;
      7'b0000010: n12921 = n12560;
      7'b0000001: n12921 = n12560;
      default: n12921 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12923 = n12860;
      7'b0100000: n12923 = n12563;
      7'b0010000: n12923 = n12563;
      7'b0001000: n12923 = n12563;
      7'b0000100: n12923 = n12563;
      7'b0000010: n12923 = n12563;
      7'b0000001: n12923 = n12563;
      default: n12923 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12926 = 1'b0;
      7'b0100000: n12926 = n12567;
      7'b0010000: n12926 = n12567;
      7'b0001000: n12926 = n12567;
      7'b0000100: n12926 = n12567;
      7'b0000010: n12926 = n12567;
      7'b0000001: n12926 = n12567;
      default: n12926 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12931 = 3'b000;
      7'b0100000: n12931 = n12739;
      7'b0010000: n12931 = 3'b101;
      7'b0001000: n12931 = 3'b100;
      7'b0000100: n12931 = n12653;
      7'b0000010: n12931 = n12625;
      7'b0000001: n12931 = n12581;
      default: n12931 = 3'bX;
    endcase
  assign n12932 = n12631[0]; // extract
  assign n12933 = alu_op2[0]; // extract
  assign n12934 = alu_op1[0]; // extract
  always @*
    case (n12880)
      7'b1000000: n12936 = n12934;
      7'b0100000: n12936 = n12934;
      7'b0010000: n12936 = n12934;
      7'b0001000: n12936 = n12933;
      7'b0000100: n12936 = n12934;
      7'b0000010: n12936 = n12932;
      7'b0000001: n12936 = n12594;
      default: n12936 = 1'bX;
    endcase
  assign n12937 = n12631[1]; // extract
  assign n12938 = alu_op2[1]; // extract
  assign n12939 = alu_op1[1]; // extract
  always @*
    case (n12880)
      7'b1000000: n12941 = n12939;
      7'b0100000: n12941 = n12939;
      7'b0010000: n12941 = n12939;
      7'b0001000: n12941 = n12938;
      7'b0000100: n12941 = n12939;
      7'b0000010: n12941 = n12937;
      7'b0000001: n12941 = n12592;
      default: n12941 = 1'bX;
    endcase
  assign n12942 = n12631[31:2]; // extract
  assign n12943 = alu_op2[31:2]; // extract
  assign n12944 = alu_op1[31:2]; // extract
  always @*
    case (n12880)
      7'b1000000: n12946 = n12944;
      7'b0100000: n12946 = n12944;
      7'b0010000: n12946 = n12944;
      7'b0001000: n12946 = n12943;
      7'b0000100: n12946 = n12944;
      7'b0000010: n12946 = n12942;
      7'b0000001: n12946 = n12593;
      default: n12946 = 30'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12948 = alu_op2;
      7'b0100000: n12948 = alu_op2;
      7'b0010000: n12948 = alu_op2;
      7'b0001000: n12948 = alu_op1;
      7'b0000100: n12948 = n12654;
      7'b0000010: n12948 = alu_op2;
      7'b0000001: n12948 = n12607;
      default: n12948 = 32'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12950 = alu_result;
      7'b0100000: n12950 = alu_result;
      7'b0010000: n12950 = n12712;
      7'b0001000: n12950 = alu_result;
      7'b0000100: n12950 = alu_result;
      7'b0000010: n12950 = alu_result;
      7'b0000001: n12950 = alu_result;
      default: n12950 = 32'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12952 = alu_result_add;
      7'b0100000: n12952 = alu_result_add;
      7'b0010000: n12952 = n12713;
      7'b0001000: n12952 = alu_result_add;
      7'b0000100: n12952 = alu_result_add;
      7'b0000010: n12952 = alu_result_add;
      7'b0000001: n12952 = alu_result_add;
      default: n12952 = 33'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12954 = alu_shiftercarry;
      7'b0100000: n12954 = alu_shiftercarry;
      7'b0010000: n12954 = alu_shiftercarry;
      7'b0001000: n12954 = alu_shiftercarry;
      7'b0000100: n12954 = n12655;
      7'b0000010: n12954 = alu_shiftercarry;
      7'b0000001: n12954 = n12616;
      default: n12954 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12957 = 1'b0;
      7'b0100000: n12957 = 1'b0;
      7'b0010000: n12957 = 1'b0;
      7'b0001000: n12957 = 1'b0;
      7'b0000100: n12957 = 1'b0;
      7'b0000010: n12957 = 1'b0;
      7'b0000001: n12957 = n12583;
      default: n12957 = 1'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12959 = shiftreg;
      7'b0100000: n12959 = shiftreg;
      7'b0010000: n12959 = shiftreg;
      7'b0001000: n12959 = shiftreg;
      7'b0000100: n12959 = shiftreg;
      7'b0000010: n12959 = shiftreg;
      7'b0000001: n12959 = n12608;
      default: n12959 = 32'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12961 = shiftbyreg;
      7'b0100000: n12961 = shiftbyreg;
      7'b0010000: n12961 = shiftbyreg;
      7'b0001000: n12961 = shiftbyreg;
      7'b0000100: n12961 = shiftbyreg;
      7'b0000010: n12961 = shiftbyreg;
      7'b0000001: n12961 = n15546;
      default: n12961 = 8'bX;
    endcase
  always @*
    case (n12880)
      7'b1000000: n12963 = shiftwait;
      7'b0100000: n12963 = shiftwait;
      7'b0010000: n12963 = shiftwait;
      7'b0001000: n12963 = shiftwait;
      7'b0000100: n12963 = n12656;
      7'b0000010: n12963 = n12627;
      7'b0000001: n12963 = shiftwait;
      default: n12963 = 2'bX;
    endcase
  assign n12965 = execute_functions_detail == 5'b00000;
  assign n12967 = execute_functions_detail == 5'b00001;
  assign n12968 = n12965 | n12967;
  assign n12970 = execute_functions_detail == 5'b00011;
  assign n12971 = n12968 | n12970;
  assign n12973 = execute_functions_detail == 5'b00010;
  assign n12974 = n12971 | n12973;
  assign n12976 = execute_functions_detail == 5'b00100;
  assign n12977 = n12974 | n12976;
  assign n12979 = execute_functions_detail == 5'b00101;
  assign n12980 = n12977 | n12979;
  assign n12982 = execute_functions_detail == 5'b00110;
  assign n12983 = n12980 | n12982;
  assign n12985 = execute_functions_detail == 5'b00111;
  assign n12986 = n12983 | n12985;
  assign n12988 = execute_functions_detail == 5'b01000;
  assign n12989 = n12986 | n12988;
  assign n12991 = execute_functions_detail == 5'b01001;
  assign n12992 = n12989 | n12991;
  assign n12994 = {1'b0, execute_rn_op1};  // uext
  assign n12996 = 5'b10001 - n12994;
  assign n13000 = {1'b0, execute_rm_op2};  // uext
  assign n13002 = 5'b10001 - n13000;
  assign n13006 = {1'b0, execute_muladd};  // uext
  assign n13008 = 5'b10001 - n13006;
  assign n13012 = {1'b0, execute_rdest};  // uext
  assign n13014 = 5'b10001 - n13012;
  assign n13018 = n13025 ? 5'b00001 : n12527;
  assign n13021 = execute_mul_long ? 1'b1 : 1'b0;
  assign n13024 = execute_mul_long ? 5'b00001 : 5'b00000;
  assign n13025 = execute_mul_long & execute_start;
  assign n13027 = execute_start ? n13021 : 1'b0;
  assign n13029 = execute_start ? n13024 : 5'b00000;
  assign n13031 = execute_start ? 3'b001 : mul_stage;
  assign n13032 = execute_start ? n15549 : mul_op1;
  assign n13033 = execute_start ? n15552 : mul_op2;
  assign n13034 = execute_start ? n15555 : mul_opaddlow;
  assign n13035 = execute_start ? n15558 : mul_opaddhigh;
  assign n13037 = execute_start ? 2'b11 : mul_wait;
  assign n13039 = mul_stage == 3'b000;
  assign n13040 = ~execute_mul_long;
  assign n13041 = ~execute_mul_signed;
  assign n13042 = n13040 | n13041;
  assign n13043 = {32'b0, mul_op1};  // uext
  assign n13044 = {32'b0, mul_op2};  // uext
  assign n13045 = n13043 * n13044; // umul
  assign n13046 = {{32{mul_op1[31]}}, mul_op1}; // sext
  assign n13047 = {{32{mul_op2[31]}}, mul_op2}; // sext
  assign n13048 = $signed(n13046) * $signed(n13047); // smul
  assign n13049 = n13042 ? n13045 : n13048;
  assign n13050 = {30'b0, mul_wait};  // uext
  assign n13052 = $signed(n13050) > $signed(32'b00000000000000000000000000000000);
  assign n13053 = {30'b0, mul_wait};  // uext
  assign n13055 = n13053 - 32'b00000000000000000000000000000001;
  assign n13056 = n13055[1:0];  // trunc
  assign n13059 = execute_updateflags ? 3'b100 : 3'b101;
  assign n13061 = execute_mul_useadd ? 3'b010 : n13059;
  assign n13062 = n13052 ? mul_stage : n13061;
  assign n13063 = n13052 ? n13056 : mul_wait;
  assign n13064 = {30'b0, mul_wait};  // uext
  assign n13066 = n13064 == 32'b00000000000000000000000000000011;
  assign n13067 = mul_op2[31:8]; // extract
  assign n13069 = n13067 == 24'b000000000000000000000000;
  assign n13070 = mul_op2[31:8]; // extract
  assign n13072 = n13070 == 24'b111111111111111111111111;
  assign n13073 = n13069 | n13072;
  assign n13074 = mul_op2[31:16]; // extract
  assign n13076 = n13074 == 16'b0000000000000000;
  assign n13077 = mul_op2[31:16]; // extract
  assign n13079 = n13077 == 16'b1111111111111111;
  assign n13080 = n13076 | n13079;
  assign n13081 = mul_op2[31:24]; // extract
  assign n13083 = n13081 == 8'b00000000;
  assign n13084 = mul_op2[31:24]; // extract
  assign n13086 = n13084 == 8'b11111111;
  assign n13087 = n13083 | n13086;
  assign n13090 = n13087 ? 5'b00011 : 5'b00100;
  assign n13093 = n13087 ? 5'b00011 : 5'b00100;
  assign n13095 = n13080 ? 5'b00010 : n13090;
  assign n13097 = n13080 ? 5'b00010 : n13093;
  assign n13099 = n13073 ? 5'b00001 : n13095;
  assign n13102 = n13073 ? 5'b00001 : n13097;
  assign n13104 = n13066 ? n13099 : n12527;
  assign n13107 = n13066 ? 1'b1 : 1'b0;
  assign n13109 = n13066 ? n13102 : 5'b00000;
  assign n13110 = {30'b0, mul_wait};  // uext
  assign n13112 = n13110 == 32'b00000000000000000000000000000010;
  assign n13113 = execute_mul_useadd & n13112;
  assign n13115 = n13113 ? 5'b00001 : n13104;
  assign n13117 = n13113 ? 1'b1 : n13107;
  assign n13119 = n13113 ? 5'b00001 : n13109;
  assign n13121 = mul_stage == 3'b001;
  assign n13122 = {32'b0, mul_opaddlow};  // uext
  assign n13123 = mul_result + n13122;
  assign n13124 = execute_mul_useadd ? n13123 : mul_result;
  assign n13127 = execute_updateflags ? 3'b100 : 3'b101;
  assign n13129 = execute_mul_long ? 3'b011 : n13127;
  assign n13131 = mul_stage == 3'b010;
  assign n13133 = {mul_opaddhigh, 32'b00000000000000000000000000000000};
  assign n13134 = mul_result + n13133;
  assign n13137 = execute_updateflags ? 3'b100 : 3'b101;
  assign n13139 = mul_stage == 3'b011;
  assign n13141 = mul_result == 64'b0000000000000000000000000000000000000000000000000000000000000000;
  assign n13144 = n13141 ? 1'b1 : 1'b0;
  assign n13145 = mul_result[63]; // extract
  assign n13146 = mul_result[31:0]; // extract
  assign n13148 = n13146 == 32'b00000000000000000000000000000000;
  assign n13151 = n13148 ? 1'b1 : 1'b0;
  assign n13152 = mul_result[31]; // extract
  assign n13153 = execute_mul_long ? n13144 : n13151;
  assign n13154 = execute_mul_long ? n13145 : n13152;
  assign n13156 = mul_stage == 3'b100;
  assign n13157 = mul_result[31:0]; // extract
  assign n13158 = {27'b0, codeticksaccessseq1632};  // uext
  assign n13160 = 32'b00000000000000000000000000000001 + n13158;
  assign n13161 = n13160[4:0];  // trunc
  assign n13162 = {27'b0, codeticksaccess1632};  // uext
  assign n13164 = 32'b00000000000000000000000000000001 + n13162;
  assign n13165 = n13164[4:0];  // trunc
  assign n13166 = busprefetchenable ? n13161 : n13165;
  assign n13167 = busprefetchenable ? codebaseaccessseq1632 : codebaseaccess1632;
  assign n13168 = execute_mul_long ? n12527 : n13166;
  assign n13171 = execute_mul_long ? 1'b0 : 1'b1;
  assign n13173 = execute_mul_long ? 5'b00000 : n13167;
  assign n13175 = execute_mul_long ? n12554 : 1'b1;
  assign n13176 = execute_mul_long ? execute_muladd : execute_rdest;
  assign n13179 = execute_mul_long ? 3'b110 : 3'b000;
  assign n13181 = mul_stage == 3'b101;
  assign n13182 = mul_result[63:32]; // extract
  assign n13183 = {27'b0, codeticksaccessseq1632};  // uext
  assign n13185 = 32'b00000000000000000000000000000001 + n13183;
  assign n13186 = n13185[4:0];  // trunc
  assign n13187 = {27'b0, codeticksaccess1632};  // uext
  assign n13189 = 32'b00000000000000000000000000000001 + n13187;
  assign n13190 = n13189[4:0];  // trunc
  assign n13191 = busprefetchenable ? n13186 : n13190;
  assign n13192 = busprefetchenable ? codebaseaccessseq1632 : codebaseaccess1632;
  assign n13194 = mul_stage == 3'b110;
  assign n13195 = {n13194, n13181, n13156, n13139, n13131, n13121, n13039};
  always @*
    case (n13195)
      7'b1000000: n13197 = flag_zero;
      7'b0100000: n13197 = flag_zero;
      7'b0010000: n13197 = n13153;
      7'b0001000: n13197 = flag_zero;
      7'b0000100: n13197 = flag_zero;
      7'b0000010: n13197 = flag_zero;
      7'b0000001: n13197 = flag_zero;
      default: n13197 = 1'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13199 = flag_negative;
      7'b0100000: n13199 = flag_negative;
      7'b0010000: n13199 = n13154;
      7'b0001000: n13199 = flag_negative;
      7'b0000100: n13199 = flag_negative;
      7'b0000010: n13199 = flag_negative;
      7'b0000001: n13199 = flag_negative;
      default: n13199 = 1'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13201 = n13191;
      7'b0100000: n13201 = n13168;
      7'b0010000: n13201 = n12527;
      7'b0001000: n13201 = n12527;
      7'b0000100: n13201 = n12527;
      7'b0000010: n13201 = n13115;
      7'b0000001: n13201 = n13018;
      default: n13201 = 5'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13204 = 1'b0;
      7'b0100000: n13204 = 1'b0;
      7'b0010000: n13204 = 1'b0;
      7'b0001000: n13204 = 1'b0;
      7'b0000100: n13204 = 1'b0;
      7'b0000010: n13204 = n13117;
      7'b0000001: n13204 = n13027;
      default: n13204 = 1'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13208 = 1'b1;
      7'b0100000: n13208 = n13171;
      7'b0010000: n13208 = 1'b0;
      7'b0001000: n13208 = 1'b0;
      7'b0000100: n13208 = 1'b0;
      7'b0000010: n13208 = 1'b0;
      7'b0000001: n13208 = 1'b0;
      default: n13208 = 1'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13211 = 5'b00000;
      7'b0100000: n13211 = 5'b00000;
      7'b0010000: n13211 = 5'b00000;
      7'b0001000: n13211 = 5'b00000;
      7'b0000100: n13211 = 5'b00000;
      7'b0000010: n13211 = n13119;
      7'b0000001: n13211 = n13029;
      default: n13211 = 5'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13214 = n13192;
      7'b0100000: n13214 = n13173;
      7'b0010000: n13214 = 5'b00000;
      7'b0001000: n13214 = 5'b00000;
      7'b0000100: n13214 = 5'b00000;
      7'b0000010: n13214 = 5'b00000;
      7'b0000001: n13214 = 5'b00000;
      default: n13214 = 5'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13217 = 1'b1;
      7'b0100000: n13217 = n13175;
      7'b0010000: n13217 = n12554;
      7'b0001000: n13217 = n12554;
      7'b0000100: n13217 = n12554;
      7'b0000010: n13217 = n12554;
      7'b0000001: n13217 = n12554;
      default: n13217 = 1'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13219 = n13182;
      7'b0100000: n13219 = n13157;
      7'b0010000: n13219 = n12555;
      7'b0001000: n13219 = n12555;
      7'b0000100: n13219 = n12555;
      7'b0000010: n13219 = n12555;
      7'b0000001: n13219 = n12555;
      default: n13219 = 32'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13221 = execute_rdest;
      7'b0100000: n13221 = n13176;
      7'b0010000: n13221 = n12557;
      7'b0001000: n13221 = n12557;
      7'b0000100: n13221 = n12557;
      7'b0000010: n13221 = n12557;
      7'b0000001: n13221 = n12557;
      default: n13221 = 4'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13225 = 1'b1;
      7'b0100000: n13225 = 1'b1;
      7'b0010000: n13225 = n12560;
      7'b0001000: n13225 = n12560;
      7'b0000100: n13225 = n12560;
      7'b0000010: n13225 = n12560;
      7'b0000001: n13225 = n12560;
      default: n13225 = 1'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13229 = 3'b000;
      7'b0100000: n13229 = n13179;
      7'b0010000: n13229 = 3'b101;
      7'b0001000: n13229 = n13137;
      7'b0000100: n13229 = n13129;
      7'b0000010: n13229 = n13062;
      7'b0000001: n13229 = n13031;
      default: n13229 = 3'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13231 = mul_op1;
      7'b0100000: n13231 = mul_op1;
      7'b0010000: n13231 = mul_op1;
      7'b0001000: n13231 = mul_op1;
      7'b0000100: n13231 = mul_op1;
      7'b0000010: n13231 = mul_op1;
      7'b0000001: n13231 = n13032;
      default: n13231 = 32'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13233 = mul_op2;
      7'b0100000: n13233 = mul_op2;
      7'b0010000: n13233 = mul_op2;
      7'b0001000: n13233 = mul_op2;
      7'b0000100: n13233 = mul_op2;
      7'b0000010: n13233 = mul_op2;
      7'b0000001: n13233 = n13033;
      default: n13233 = 32'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13235 = mul_opaddlow;
      7'b0100000: n13235 = mul_opaddlow;
      7'b0010000: n13235 = mul_opaddlow;
      7'b0001000: n13235 = mul_opaddlow;
      7'b0000100: n13235 = mul_opaddlow;
      7'b0000010: n13235 = mul_opaddlow;
      7'b0000001: n13235 = n13034;
      default: n13235 = 32'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13237 = mul_opaddhigh;
      7'b0100000: n13237 = mul_opaddhigh;
      7'b0010000: n13237 = mul_opaddhigh;
      7'b0001000: n13237 = mul_opaddhigh;
      7'b0000100: n13237 = mul_opaddhigh;
      7'b0000010: n13237 = mul_opaddhigh;
      7'b0000001: n13237 = n13035;
      default: n13237 = 32'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13239 = mul_result;
      7'b0100000: n13239 = mul_result;
      7'b0010000: n13239 = mul_result;
      7'b0001000: n13239 = n13134;
      7'b0000100: n13239 = n13124;
      7'b0000010: n13239 = n13049;
      7'b0000001: n13239 = mul_result;
      default: n13239 = 64'bX;
    endcase
  always @*
    case (n13195)
      7'b1000000: n13241 = mul_wait;
      7'b0100000: n13241 = mul_wait;
      7'b0010000: n13241 = mul_wait;
      7'b0001000: n13241 = mul_wait;
      7'b0000100: n13241 = mul_wait;
      7'b0000010: n13241 = n13063;
      7'b0000001: n13241 = n13037;
      default: n13241 = 2'bX;
    endcase
  assign n13243 = execute_functions_detail == 5'b01010;
  assign n13244 = regs[31:0]; // extract
  assign n13245 = regs[63:32]; // extract
  assign n13246 = execute_psr_with_spsr ? n13244 : n13245;
  assign n13247 = {27'b0, codeticksaccessseq1632};  // uext
  assign n13249 = 32'b00000000000000000000000000000001 + n13247;
  assign n13250 = n13249[4:0];  // trunc
  assign n13251 = execute_start ? n13250 : n12527;
  assign n13254 = execute_start ? 1'b1 : 1'b0;
  assign n13256 = execute_start ? codebaseaccessseq1632 : 5'b00000;
  assign n13258 = execute_start ? 1'b1 : n12554;
  assign n13259 = execute_start ? n13246 : n12555;
  assign n13260 = execute_start ? execute_rdest : n12557;
  assign n13262 = execute_start ? 1'b1 : n12560;
  assign n13264 = execute_functions_detail == 5'b01011;
  assign n13266 = {1'b0, execute_rm_op2};  // uext
  assign n13268 = 5'b10001 - n13266;
  assign n13271 = execute_alu_use_immi ? execute_immidiate : n15561;
  assign n13272 = regs[31:0]; // extract
  assign n13275 = execute_psr_with_spsr ? 2'b01 : 2'b10;
  assign n13276 = execute_start ? n13275 : msr_stage;
  assign n13277 = execute_start ? n13271 : msr_value;
  assign n13278 = execute_start ? n13272 : msr_writebackvalue;
  assign n13280 = msr_stage == 2'b00;
  assign n13282 = cpu_mode != 4'b0000;
  assign n13283 = execute_rn_op1[0]; // extract
  assign n13284 = msr_value[7:0]; // extract
  assign n13285 = msr_writebackvalue[7:0]; // extract
  assign n13286 = n13283 ? n13284 : n13285;
  assign n13287 = execute_rn_op1[1]; // extract
  assign n13288 = msr_value[15:8]; // extract
  assign n13289 = msr_writebackvalue[15:8]; // extract
  assign n13290 = n13287 ? n13288 : n13289;
  assign n13291 = execute_rn_op1[2]; // extract
  assign n13292 = msr_value[23:16]; // extract
  assign n13293 = msr_writebackvalue[23:16]; // extract
  assign n13294 = n13291 ? n13292 : n13293;
  assign n13295 = execute_rn_op1[3]; // extract
  assign n13296 = msr_value[31:24]; // extract
  assign n13297 = msr_writebackvalue[31:24]; // extract
  assign n13298 = n13295 ? n13296 : n13297;
  assign n13299 = {n13298, n13294, n13290, n13286};
  assign n13300 = n13282 ? n13299 : msr_writebackvalue;
  assign n13301 = {27'b0, codeticksaccessseq1632};  // uext
  assign n13303 = 32'b00000000000000000000000000000001 + n13301;
  assign n13304 = n13303[4:0];  // trunc
  assign n13306 = msr_stage == 2'b01;
  assign n13309 = cpu_mode != 4'b0000;
  assign n13310 = execute_rn_op1[0]; // extract
  assign n13311 = msr_value[7:0]; // extract
  assign n13312 = regs[39:32]; // extract
  assign n13313 = n13310 ? n13311 : n13312;
  assign n13314 = execute_rn_op1[1]; // extract
  assign n13315 = msr_value[15:8]; // extract
  assign n13316 = regs[47:40]; // extract
  assign n13317 = n13314 ? n13315 : n13316;
  assign n13318 = execute_rn_op1[2]; // extract
  assign n13319 = msr_value[23:16]; // extract
  assign n13320 = regs[55:48]; // extract
  assign n13321 = n13318 ? n13319 : n13320;
  assign n13322 = {n13321, n13317, n13313};
  assign n13323 = regs[55:32]; // extract
  assign n13324 = n13309 ? n13322 : n13323;
  assign n13325 = regs[63:56]; // extract
  assign n13326 = execute_rn_op1[3]; // extract
  assign n13327 = msr_value[31:24]; // extract
  assign n13328 = n13326 ? n13327 : n13325;
  assign n13329 = {n13328, n13324};
  assign n13330 = n13329[3:0]; // extract
  assign n13331 = cpu_mode != n13330;
  assign n13333 = n13331 ? 1'b1 : n12563;
  assign n13335 = cpu_mode == 4'b0000;
  assign n13336 = {n13328, n13324};
  assign n13337 = n13336[3:0]; // extract
  assign n13339 = n13337 == 4'b1111;
  assign n13340 = n13339 & n13335;
  assign n13342 = cpu_mode == 4'b1111;
  assign n13343 = {n13328, n13324};
  assign n13344 = n13343[3:0]; // extract
  assign n13346 = n13344 == 4'b0000;
  assign n13347 = n13346 & n13342;
  assign n13348 = n13340 | n13347;
  assign n13350 = n13348 ? 1'b0 : n13333;
  assign n13351 = {n13328, n13324};
  assign n13352 = n13351[3:0]; // extract
  assign n13353 = {n13328, n13324};
  assign n13354 = n13353[5]; // extract
  assign n13355 = {n13328, n13324};
  assign n13356 = n13355[6]; // extract
  assign n13357 = {n13328, n13324};
  assign n13358 = n13357[7]; // extract
  assign n13359 = {n13328, n13324};
  assign n13360 = n13359[31]; // extract
  assign n13361 = {n13328, n13324};
  assign n13362 = n13361[30]; // extract
  assign n13363 = {n13328, n13324};
  assign n13364 = n13363[29]; // extract
  assign n13365 = {n13328, n13324};
  assign n13366 = n13365[28]; // extract
  assign n13367 = {n13328, n13324};
  assign n13368 = n13367[5]; // extract
  assign n13369 = thumbmode != n13368;
  assign n13370 = {27'b0, codeticksaccessseq1632};  // uext
  assign n13372 = 32'b00000000000000000000000000000001 + n13370;
  assign n13373 = n13372[4:0];  // trunc
  assign n13375 = n13369 ? 1'b1 : n12550;
  assign n13376 = n13369 ? execute_pc : n12552;
  assign n13377 = n13369 ? n12527 : n13373;
  assign n13380 = n13369 ? 1'b0 : 1'b1;
  assign n13382 = n13369 ? 5'b00000 : codebaseaccessseq1632;
  assign n13384 = msr_stage == 2'b10;
  assign n13385 = {n13384, n13306, n13280};
  always @*
    case (n13385)
      3'b100: n13387 = n13354;
      3'b010: n13387 = n12543;
      3'b001: n13387 = n12543;
      default: n13387 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13389 = n13358;
      3'b010: n13389 = n12545;
      3'b001: n13389 = n12545;
      default: n13389 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13391 = n13356;
      3'b010: n13391 = fiq_disable;
      3'b001: n13391 = fiq_disable;
      default: n13391 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13393 = n13362;
      3'b010: n13393 = flag_zero;
      3'b001: n13393 = flag_zero;
      default: n13393 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13395 = n13364;
      3'b010: n13395 = flag_carry;
      3'b001: n13395 = flag_carry;
      default: n13395 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13397 = n13360;
      3'b010: n13397 = flag_negative;
      3'b001: n13397 = flag_negative;
      default: n13397 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13399 = n13366;
      3'b010: n13399 = flag_v_overflow;
      3'b001: n13399 = flag_v_overflow;
      default: n13399 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13401 = n13352;
      3'b010: n13401 = n12547;
      3'b001: n13401 = n12547;
      default: n13401 = 4'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13403 = cpu_mode;
      3'b010: n13403 = n12548;
      3'b001: n13403 = n12548;
      default: n13403 = 4'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13405 = n13375;
      3'b010: n13405 = n12550;
      3'b001: n13405 = n12550;
      default: n13405 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13407 = n13376;
      3'b010: n13407 = n12552;
      3'b001: n13407 = n12552;
      default: n13407 = 32'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13409 = n13377;
      3'b010: n13409 = n13304;
      3'b001: n13409 = n12527;
      default: n13409 = 5'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13413 = n13380;
      3'b010: n13413 = 1'b1;
      3'b001: n13413 = 1'b0;
      default: n13413 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13416 = n13382;
      3'b010: n13416 = codebaseaccessseq1632;
      3'b001: n13416 = 5'b00000;
      default: n13416 = 5'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13420 = 1'b1;
      3'b010: n13420 = 1'b1;
      3'b001: n13420 = n12554;
      default: n13420 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13424 = 1'b0;
      3'b010: n13424 = 1'b1;
      3'b001: n13424 = 1'b0;
      default: n13424 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13426 = n13350;
      3'b010: n13426 = n12563;
      3'b001: n13426 = n12563;
      default: n13426 = 1'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13430 = 2'b00;
      3'b010: n13430 = 2'b00;
      3'b001: n13430 = n13276;
      default: n13430 = 2'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13432 = msr_value;
      3'b010: n13432 = msr_value;
      3'b001: n13432 = n13277;
      default: n13432 = 32'bX;
    endcase
  always @*
    case (n13385)
      3'b100: n13434 = msr_writebackvalue;
      3'b010: n13434 = n13300;
      3'b001: n13434 = n13278;
      default: n13434 = 32'bX;
    endcase
  assign n13442 = execute_functions_detail == 5'b01100;
  assign n13443 = n13483 ? execute_pc : n12555;
  assign n13444 = n13484 ? execute_rdest : n12557;
  assign n13446 = n13485 ? 1'b1 : n12560;
  assign n13448 = {1'b0, execute_rm_op2};  // uext
  assign n13450 = 5'b10001 - n13448;
  assign n13453 = regs[95:64]; // extract
  assign n13454 = n13453[30:0];  // trunc
  assign n13455 = {1'b0, n13454};  // uext
  assign n13456 = {{6{execute_branch_immi[25]}}, execute_branch_immi}; // sext
  assign n13457 = n13455 + n13456;
  assign n13458 = n13457[30:0];  // trunc
  assign n13459 = {1'b0, n13458};  // uext
  assign n13460 = execute_branch_usereg ? n15564 : n13459;
  assign n13461 = n13460[0]; // extract
  assign n13462 = n13460[0]; // extract
  assign n13463 = n13460[31:1]; // extract
  assign n13465 = {n13463, 1'b0};
  assign n13466 = n13460[31:2]; // extract
  assign n13468 = {n13466, 2'b00};
  assign n13469 = n13462 ? n13465 : n13468;
  assign n13470 = n13460[31:1]; // extract
  assign n13472 = {n13470, 1'b0};
  assign n13473 = n13460[31:2]; // extract
  assign n13475 = {n13473, 2'b00};
  assign n13476 = thumbmode ? n13472 : n13475;
  assign n13477 = n13479 ? n13461 : n12543;
  assign n13478 = execute_set_thumbmode ? n13469 : n13476;
  assign n13479 = execute_set_thumbmode & execute_start;
  assign n13480 = execute_start ? n13478 : n12552;
  assign n13482 = execute_start ? 1'b1 : n12503;
  assign n13483 = execute_branch_link & execute_start;
  assign n13484 = execute_branch_link & execute_start;
  assign n13485 = execute_branch_link & execute_start;
  assign n13488 = execute_functions_detail == 5'b01101;
  assign n13490 = {1'b0, execute_rm_op2};  // uext
  assign n13492 = 5'b10001 - n13490;
  assign n13496 = execute_rdest == 4'b1111;
  assign n13498 = {1'b0, execute_rdest};  // uext
  assign n13500 = 5'b10001 - n13498;
  assign n13503 = n13496 ? regs_plus_12 : n15570;
  assign n13504 = execute_datatransfer_swap ? n15567 : n13503;
  assign n13506 = {1'b0, execute_rn_op1};  // uext
  assign n13508 = 5'b10001 - n13506;
  assign n13512 = execute_rn_op1 == 4'b1111;
  assign n13514 = n15573[1]; // extract
  assign n13515 = n13512 ? 1'b0 : n13514;
  assign n13516 = n15573[31:2]; // extract
  assign n13517 = n15573[0]; // extract
  assign n13519 = {1'b0, execute_rm_op2};  // uext
  assign n13521 = 5'b10001 - n13519;
  assign n13525 = {1'b0, execute_rm_op2};  // uext
  assign n13527 = 5'b10001 - n13525;
  assign n13531 = {20'b00000000000000000000, execute_datatransfer_addvalue};
  assign n13532 = n13550 ? n15579 : shiftreg;
  assign n13533 = execute_datatransfer_regoffset ? n15576 : n13531;
  assign n13534 = execute_shiftsettings[7:4]; // extract
  assign n13536 = {1'b0, n13534};  // uext
  assign n13538 = 5'b10001 - n13536;
  assign n13543 = execute_datatransfer_shiftval ? 1'b1 : 1'b0;
  assign n13546 = execute_datatransfer_shiftval ? 3'b001 : 3'b011;
  assign n13547 = execute_start ? n13504 : n15160;
  assign n13549 = execute_start ? n13543 : 1'b0;
  assign n13550 = execute_datatransfer_regoffset & execute_start;
  assign n13551 = execute_start ? n15583 : shiftbyreg;
  assign n13552 = execute_start ? n13546 : data_rw_stage;
  assign n13553 = {n13516, n13515, n13517};
  assign n13554 = execute_start ? n13553 : busaddress;
  assign n13555 = execute_start ? n13533 : busaddmod;
  assign n13557 = execute_start ? 1'b0 : swap_write;
  assign n13559 = data_rw_stage == 3'b000;
  assign n13561 = execute_shiftsettings == 8'b00000000;
  assign n13563 = n13561 ? shiftwait : 2'b10;
  assign n13566 = n13561 ? 3'b011 : 3'b010;
  assign n13567 = execute_shiftsettings[0]; // extract
  assign n13569 = n13567 ? 5'b00001 : n12527;
  assign n13572 = n13567 ? 1'b1 : 1'b0;
  assign n13575 = n13567 ? 5'b00001 : 5'b00000;
  assign n13577 = data_rw_stage == 3'b001;
  assign n13578 = {30'b0, shiftwait};  // uext
  assign n13580 = $signed(n13578) > $signed(32'b00000000000000000000000000000000);
  assign n13581 = {30'b0, shiftwait};  // uext
  assign n13583 = n13581 - 32'b00000000000000000000000000000001;
  assign n13584 = n13583[1:0];  // trunc
  assign n13585 = n13580 ? n13584 : shiftwait;
  assign n13587 = n13580 ? data_rw_stage : 3'b011;
  assign n13588 = n13580 ? busaddmod : shiftresult;
  assign n13590 = data_rw_stage == 3'b010;
  assign n13591 = busaddress + busaddmod;
  assign n13592 = busaddress - busaddmod;
  assign n13593 = execute_datatransfer_addup ? n13591 : n13592;
  assign n13594 = execute_datatransfer_preadd ? n13593 : busaddress;
  assign n13596 = data_rw_stage == 3'b011;
  assign n13597 = ~decode_request;
  assign n13598 = n13597 & fetch_available;
  assign n13600 = busaddress[1]; // extract
  assign n13601 = execute_clearbit1 ? 1'b0 : n13600;
  assign n13602 = busaddress[31:2]; // extract
  assign n13603 = busaddress[0]; // extract
  assign n13605 = execute_functions_detail == 5'b01110;
  assign n13606 = ~swap_write;
  assign n13607 = n13606 & n13605;
  assign n13610 = n13607 ? 1'b1 : 1'b0;
  assign n13611 = ~swap_write;
  assign n13612 = n13611 & execute_datatransfer_swap;
  assign n13613 = busaddress[27]; // extract
  assign n13614 = {27'b0, dataticksaccess32};  // uext
  assign n13616 = 32'b00000000000000000000000000000011 + n13614;
  assign n13617 = {27'b0, dataticksaccess32};  // uext
  assign n13618 = n13616 + n13617;
  assign n13619 = n13618[4:0];  // trunc
  assign n13620 = {27'b0, dataticksaccess32};  // uext
  assign n13622 = 32'b00000000000000000000000000000011 + n13620;
  assign n13623 = {27'b0, dataticksaccess32};  // uext
  assign n13624 = n13622 + n13623;
  assign n13625 = {27'b0, codeticksaccess16};  // uext
  assign n13626 = {27'b0, codeticksaccessseq16};  // uext
  assign n13627 = n13625 - n13626;
  assign n13629 = n13627 - 32'b00000000000000000000000000000001;
  assign n13630 = n13624 + n13629;
  assign n13631 = n13630[4:0];  // trunc
  assign n13632 = ~execute_datatransfer_swap;
  assign n13633 = busaddress[27]; // extract
  assign n13635 = execute_functions_detail == 5'b01110;
  assign n13636 = {27'b0, dataticksaccess16};  // uext
  assign n13638 = 32'b00000000000000000000000000000011 + n13636;
  assign n13639 = n13638[4:0];  // trunc
  assign n13640 = {27'b0, dataticksaccess16};  // uext
  assign n13642 = 32'b00000000000000000000000000000011 + n13640;
  assign n13643 = {27'b0, codeticksaccess16};  // uext
  assign n13644 = {27'b0, codeticksaccessseq16};  // uext
  assign n13645 = n13643 - n13644;
  assign n13647 = n13645 - 32'b00000000000000000000000000000001;
  assign n13648 = n13642 + n13647;
  assign n13649 = n13648[4:0];  // trunc
  assign n13651 = execute_datatransfer_type == 2'b00;
  assign n13653 = execute_datatransfer_type == 2'b01;
  assign n13654 = n13651 | n13653;
  assign n13655 = {27'b0, dataticksaccess32};  // uext
  assign n13657 = 32'b00000000000000000000000000000011 + n13655;
  assign n13658 = n13657[4:0];  // trunc
  assign n13659 = {27'b0, dataticksaccess32};  // uext
  assign n13661 = 32'b00000000000000000000000000000011 + n13659;
  assign n13662 = {27'b0, codeticksaccess16};  // uext
  assign n13663 = {27'b0, codeticksaccessseq16};  // uext
  assign n13664 = n13662 - n13663;
  assign n13666 = n13664 - 32'b00000000000000000000000000000001;
  assign n13667 = n13661 + n13666;
  assign n13668 = n13667[4:0];  // trunc
  assign n13670 = execute_datatransfer_type == 2'b10;
  assign n13671 = {n13670, n13654};
  always @*
    case (n13671)
      2'b10: n13672 = n13658;
      2'b01: n13672 = n13639;
      default: n13672 = n12527;
    endcase
  always @*
    case (n13671)
      2'b10: n13674 = n13668;
      2'b01: n13674 = n13649;
      default: n13674 = 5'b00000;
    endcase
  assign n13675 = {27'b0, dataticksaccess16};  // uext
  assign n13677 = 32'b00000000000000000000000000000010 + n13675;
  assign n13678 = n13677[4:0];  // trunc
  assign n13679 = {27'b0, dataticksaccess16};  // uext
  assign n13681 = 32'b00000000000000000000000000000010 + n13679;
  assign n13682 = {27'b0, codeticksaccess16};  // uext
  assign n13683 = {27'b0, codeticksaccessseq16};  // uext
  assign n13684 = n13682 - n13683;
  assign n13686 = n13684 - 32'b00000000000000000000000000000001;
  assign n13687 = n13681 + n13686;
  assign n13688 = n13687[4:0];  // trunc
  assign n13690 = execute_datatransfer_type == 2'b00;
  assign n13692 = execute_datatransfer_type == 2'b01;
  assign n13693 = n13690 | n13692;
  assign n13694 = {27'b0, dataticksaccess32};  // uext
  assign n13696 = 32'b00000000000000000000000000000010 + n13694;
  assign n13697 = n13696[4:0];  // trunc
  assign n13698 = {27'b0, dataticksaccess32};  // uext
  assign n13700 = 32'b00000000000000000000000000000010 + n13698;
  assign n13701 = {27'b0, codeticksaccess16};  // uext
  assign n13702 = {27'b0, codeticksaccessseq16};  // uext
  assign n13703 = n13701 - n13702;
  assign n13705 = n13703 - 32'b00000000000000000000000000000001;
  assign n13706 = n13700 + n13705;
  assign n13707 = n13706[4:0];  // trunc
  assign n13709 = execute_datatransfer_type == 2'b10;
  assign n13710 = {n13709, n13693};
  always @*
    case (n13710)
      2'b10: n13711 = n13697;
      2'b01: n13711 = n13678;
      default: n13711 = n12527;
    endcase
  always @*
    case (n13710)
      2'b10: n13713 = n13707;
      2'b01: n13713 = n13688;
      default: n13713 = 5'b00000;
    endcase
  assign n13714 = n13635 ? n13672 : n13711;
  assign n13715 = n13635 ? n13674 : n13713;
  assign n13716 = n13632 ? n13714 : n12527;
  assign n13719 = n13632 ? 1'b1 : 1'b0;
  assign n13720 = n13632 ? n13633 : n12530;
  assign n13722 = n13632 ? n13715 : 5'b00000;
  assign n13723 = n13612 ? n13619 : n13716;
  assign n13725 = n13612 ? 1'b1 : n13719;
  assign n13726 = n13612 ? n13613 : n13720;
  assign n13727 = n13612 ? n13631 : n13722;
  assign n13728 = n13598 ? n13723 : n12527;
  assign n13730 = n13598 ? n13725 : 1'b0;
  assign n13731 = n13598 ? n13726 : n12530;
  assign n13733 = n13598 ? n13727 : 5'b00000;
  assign n13735 = n13598 ? 1'b1 : executebus;
  assign n13736 = {n13602, n13601, n13603};
  assign n13737 = n13598 ? n13736 : bus_execute_adr;
  assign n13738 = n13598 ? n13610 : bus_execute_rnw;
  assign n13741 = n13598 ? 1'b1 : 1'b0;
  assign n13742 = n13598 ? execute_datatransfer_type : bus_execute_acc;
  assign n13744 = n13598 ? 3'b101 : data_rw_stage;
  assign n13746 = data_rw_stage == 3'b100;
  assign n13748 = execute_functions_detail == 5'b01110;
  assign n13749 = gb_bus_din[7:0]; // extract
  assign n13751 = {24'b000000000000000000000000, n13749};
  assign n13753 = execute_datareceivetype == 3'b000;
  assign n13755 = execute_datareceivetype == 3'b010;
  assign n13757 = execute_datareceivetype == 3'b001;
  assign n13758 = gb_bus_din[7:0]; // extract
  assign n13759 = {{24{n13758[7]}}, n13758}; // sext
  assign n13761 = execute_datareceivetype == 3'b011;
  assign n13762 = busaddress[0]; // extract
  assign n13763 = ~n13762;
  assign n13764 = gb_bus_din[15:0]; // extract
  assign n13765 = {{16{n13764[15]}}, n13764}; // sext
  assign n13766 = gb_bus_din[7:0]; // extract
  assign n13767 = {{24{n13766[7]}}, n13766}; // sext
  assign n13768 = n13763 ? n13765 : n13767;
  assign n13770 = execute_datareceivetype == 3'b100;
  assign n13771 = {n13770, n13761, n13757, n13755, n13753};
  always @*
    case (n13771)
      5'b10000: n13773 = n13768;
      5'b01000: n13773 = n13759;
      5'b00100: n13773 = gb_bus_din;
      5'b00010: n13773 = gb_bus_din;
      5'b00001: n13773 = n13751;
      default: n13773 = 32'bX;
    endcase
  assign n13774 = n13822 ? n13773 : n12555;
  assign n13775 = n13823 ? execute_rdest : n12557;
  assign n13777 = n13824 ? 1'b1 : n12560;
  assign n13778 = ~execute_datatransfer_preadd;
  assign n13779 = busaddress + busaddmod;
  assign n13780 = busaddress - busaddmod;
  assign n13781 = execute_datatransfer_addup ? n13779 : n13780;
  assign n13782 = n13826 ? n13781 : busaddress;
  assign n13783 = ~swap_write;
  assign n13784 = n13783 & execute_datatransfer_swap;
  assign n13786 = execute_datatransfer_writeback ? n12554 : 1'b1;
  assign n13789 = execute_datatransfer_writeback ? 3'b110 : 3'b000;
  assign n13790 = n13784 ? codeticksaccess1632 : n12527;
  assign n13793 = n13784 ? 1'b1 : 1'b0;
  assign n13795 = n13784 ? codebaseaccess1632 : 5'b00000;
  assign n13796 = n13784 ? n12554 : n13786;
  assign n13798 = n13784 ? 3'b100 : n13789;
  assign n13800 = n13827 ? 1'b1 : swap_write;
  assign n13801 = ~execute_datatransfer_swap;
  assign n13803 = execute_rdest != 4'b1111;
  assign n13805 = execute_functions_detail == 5'b01111;
  assign n13806 = n13803 | n13805;
  assign n13807 = n13811 ? codeticksaccess1632 : n13790;
  assign n13809 = n13812 ? 1'b1 : n13793;
  assign n13810 = n13813 ? codebaseaccess1632 : n13795;
  assign n13811 = n13806 & n13801;
  assign n13812 = n13806 & n13801;
  assign n13813 = n13806 & n13801;
  assign n13814 = gb_bus_done ? n13807 : n12527;
  assign n13816 = gb_bus_done ? n13809 : 1'b0;
  assign n13818 = gb_bus_done ? n13810 : 5'b00000;
  assign n13819 = gb_bus_done ? n13796 : n12554;
  assign n13821 = gb_bus_done ? 1'b0 : executebus;
  assign n13822 = n13748 & gb_bus_done;
  assign n13823 = n13748 & gb_bus_done;
  assign n13824 = n13748 & gb_bus_done;
  assign n13825 = gb_bus_done ? n13798 : data_rw_stage;
  assign n13826 = n13778 & gb_bus_done;
  assign n13827 = n13784 & gb_bus_done;
  assign n13829 = data_rw_stage == 3'b101;
  assign n13831 = data_rw_stage == 3'b110;
  assign n13832 = {n13831, n13829, n13746, n13596, n13590, n13577, n13559};
  always @*
    case (n13832)
      7'b1000000: n13834 = n15160;
      7'b0100000: n13834 = n15160;
      7'b0010000: n13834 = n15160;
      7'b0001000: n13834 = n15160;
      7'b0000100: n13834 = n15160;
      7'b0000010: n13834 = n15160;
      7'b0000001: n13834 = n13547;
      default: n13834 = 32'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13836 = n12527;
      7'b0100000: n13836 = n13814;
      7'b0010000: n13836 = n13728;
      7'b0001000: n13836 = n12527;
      7'b0000100: n13836 = n12527;
      7'b0000010: n13836 = n13569;
      7'b0000001: n13836 = n12527;
      default: n13836 = 5'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13839 = 1'b0;
      7'b0100000: n13839 = 1'b0;
      7'b0010000: n13839 = n13730;
      7'b0001000: n13839 = 1'b0;
      7'b0000100: n13839 = 1'b0;
      7'b0000010: n13839 = n13572;
      7'b0000001: n13839 = 1'b0;
      default: n13839 = 1'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13842 = 1'b0;
      7'b0100000: n13842 = n13816;
      7'b0010000: n13842 = 1'b0;
      7'b0001000: n13842 = 1'b0;
      7'b0000100: n13842 = 1'b0;
      7'b0000010: n13842 = 1'b0;
      7'b0000001: n13842 = 1'b0;
      default: n13842 = 1'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13844 = n12530;
      7'b0100000: n13844 = n12530;
      7'b0010000: n13844 = n13731;
      7'b0001000: n13844 = n12530;
      7'b0000100: n13844 = n12530;
      7'b0000010: n13844 = n12530;
      7'b0000001: n13844 = n12530;
      default: n13844 = 1'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13847 = 5'b00000;
      7'b0100000: n13847 = 5'b00000;
      7'b0010000: n13847 = n13733;
      7'b0001000: n13847 = 5'b00000;
      7'b0000100: n13847 = 5'b00000;
      7'b0000010: n13847 = n13575;
      7'b0000001: n13847 = 5'b00000;
      default: n13847 = 5'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13850 = 5'b00000;
      7'b0100000: n13850 = n13818;
      7'b0010000: n13850 = 5'b00000;
      7'b0001000: n13850 = 5'b00000;
      7'b0000100: n13850 = 5'b00000;
      7'b0000010: n13850 = 5'b00000;
      7'b0000001: n13850 = 5'b00000;
      default: n13850 = 5'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13853 = 1'b1;
      7'b0100000: n13853 = n13819;
      7'b0010000: n13853 = n12554;
      7'b0001000: n13853 = n12554;
      7'b0000100: n13853 = n12554;
      7'b0000010: n13853 = n12554;
      7'b0000001: n13853 = n12554;
      default: n13853 = 1'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13855 = executebus;
      7'b0100000: n13855 = n13821;
      7'b0010000: n13855 = n13735;
      7'b0001000: n13855 = executebus;
      7'b0000100: n13855 = executebus;
      7'b0000010: n13855 = executebus;
      7'b0000001: n13855 = executebus;
      default: n13855 = 1'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13857 = busaddress;
      7'b0100000: n13857 = n13774;
      7'b0010000: n13857 = n12555;
      7'b0001000: n13857 = n12555;
      7'b0000100: n13857 = n12555;
      7'b0000010: n13857 = n12555;
      7'b0000001: n13857 = n12555;
      default: n13857 = 32'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13859 = execute_rn_op1;
      7'b0100000: n13859 = n13775;
      7'b0010000: n13859 = n12557;
      7'b0001000: n13859 = n12557;
      7'b0000100: n13859 = n12557;
      7'b0000010: n13859 = n12557;
      7'b0000001: n13859 = n12557;
      default: n13859 = 4'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13862 = 1'b1;
      7'b0100000: n13862 = n13777;
      7'b0010000: n13862 = n12560;
      7'b0001000: n13862 = n12560;
      7'b0000100: n13862 = n12560;
      7'b0000010: n13862 = n12560;
      7'b0000001: n13862 = n12560;
      default: n13862 = 1'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13865 = 1'b0;
      7'b0100000: n13865 = 1'b0;
      7'b0010000: n13865 = 1'b0;
      7'b0001000: n13865 = 1'b0;
      7'b0000100: n13865 = 1'b0;
      7'b0000010: n13865 = 1'b0;
      7'b0000001: n13865 = n13549;
      default: n13865 = 1'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13867 = shiftreg;
      7'b0100000: n13867 = shiftreg;
      7'b0010000: n13867 = shiftreg;
      7'b0001000: n13867 = shiftreg;
      7'b0000100: n13867 = shiftreg;
      7'b0000010: n13867 = shiftreg;
      7'b0000001: n13867 = n13532;
      default: n13867 = 32'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13869 = shiftbyreg;
      7'b0100000: n13869 = shiftbyreg;
      7'b0010000: n13869 = shiftbyreg;
      7'b0001000: n13869 = shiftbyreg;
      7'b0000100: n13869 = shiftbyreg;
      7'b0000010: n13869 = shiftbyreg;
      7'b0000001: n13869 = n13551;
      default: n13869 = 8'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13871 = shiftwait;
      7'b0100000: n13871 = shiftwait;
      7'b0010000: n13871 = shiftwait;
      7'b0001000: n13871 = shiftwait;
      7'b0000100: n13871 = n13585;
      7'b0000010: n13871 = n13563;
      7'b0000001: n13871 = shiftwait;
      default: n13871 = 2'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13873 = bus_execute_adr;
      7'b0100000: n13873 = bus_execute_adr;
      7'b0010000: n13873 = n13737;
      7'b0001000: n13873 = bus_execute_adr;
      7'b0000100: n13873 = bus_execute_adr;
      7'b0000010: n13873 = bus_execute_adr;
      7'b0000001: n13873 = bus_execute_adr;
      default: n13873 = 32'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13875 = bus_execute_rnw;
      7'b0100000: n13875 = bus_execute_rnw;
      7'b0010000: n13875 = n13738;
      7'b0001000: n13875 = bus_execute_rnw;
      7'b0000100: n13875 = bus_execute_rnw;
      7'b0000010: n13875 = bus_execute_rnw;
      7'b0000001: n13875 = bus_execute_rnw;
      default: n13875 = 1'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13878 = 1'b0;
      7'b0100000: n13878 = 1'b0;
      7'b0010000: n13878 = n13741;
      7'b0001000: n13878 = 1'b0;
      7'b0000100: n13878 = 1'b0;
      7'b0000010: n13878 = 1'b0;
      7'b0000001: n13878 = 1'b0;
      default: n13878 = 1'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13880 = bus_execute_acc;
      7'b0100000: n13880 = bus_execute_acc;
      7'b0010000: n13880 = n13742;
      7'b0001000: n13880 = bus_execute_acc;
      7'b0000100: n13880 = bus_execute_acc;
      7'b0000010: n13880 = bus_execute_acc;
      7'b0000001: n13880 = bus_execute_acc;
      default: n13880 = 2'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13884 = 3'b000;
      7'b0100000: n13884 = n13825;
      7'b0010000: n13884 = n13744;
      7'b0001000: n13884 = 3'b100;
      7'b0000100: n13884 = n13587;
      7'b0000010: n13884 = n13566;
      7'b0000001: n13884 = n13552;
      default: n13884 = 3'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13886 = busaddress;
      7'b0100000: n13886 = n13782;
      7'b0010000: n13886 = busaddress;
      7'b0001000: n13886 = n13594;
      7'b0000100: n13886 = busaddress;
      7'b0000010: n13886 = busaddress;
      7'b0000001: n13886 = n13554;
      default: n13886 = 32'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13888 = busaddmod;
      7'b0100000: n13888 = busaddmod;
      7'b0010000: n13888 = busaddmod;
      7'b0001000: n13888 = busaddmod;
      7'b0000100: n13888 = n13588;
      7'b0000010: n13888 = busaddmod;
      7'b0000001: n13888 = n13555;
      default: n13888 = 32'bX;
    endcase
  always @*
    case (n13832)
      7'b1000000: n13890 = swap_write;
      7'b0100000: n13890 = n13800;
      7'b0010000: n13890 = swap_write;
      7'b0001000: n13890 = swap_write;
      7'b0000100: n13890 = swap_write;
      7'b0000010: n13890 = swap_write;
      7'b0000001: n13890 = n13557;
      default: n13890 = 1'bX;
    endcase
  assign n13892 = execute_functions_detail == 5'b01110;
  assign n13894 = execute_functions_detail == 5'b01111;
  assign n13895 = n13892 | n13894;
  assign n13897 = {1'b0, execute_rn_op1};  // uext
  assign n13899 = 5'b10001 - n13897;
  assign n13902 = n15586[30:0];  // trunc
  assign n13903 = {1'b0, n13902};  // uext
  assign n13904 = {{24{execute_block_addrmod[7]}}, execute_block_addrmod}; // sext
  assign n13905 = n13903 + n13904;
  assign n13906 = n13905[30:0];  // trunc
  assign n13907 = {1'b0, n13906};  // uext
  assign n13909 = {1'b0, execute_rn_op1};  // uext
  assign n13911 = 5'b10001 - n13909;
  assign n13914 = n15589[30:0];  // trunc
  assign n13915 = {1'b0, n13914};  // uext
  assign n13916 = {{24{execute_block_endmod[7]}}, execute_block_endmod}; // sext
  assign n13917 = n13915 + n13916;
  assign n13918 = n13917[30:0];  // trunc
  assign n13919 = {1'b0, n13918};  // uext
  assign n13921 = {1'b0, execute_rn_op1};  // uext
  assign n13923 = 5'b10001 - n13921;
  assign n13926 = n15592[30:0];  // trunc
  assign n13927 = {1'b0, n13926};  // uext
  assign n13928 = {{24{execute_block_addrmod_baserlist[7]}}, execute_block_addrmod_baserlist}; // sext
  assign n13929 = n13927 + n13928;
  assign n13930 = n13929[30:0];  // trunc
  assign n13931 = {1'b0, n13930};  // uext
  assign n13932 = execute_start ? n13907 : busaddress;
  assign n13934 = execute_start ? 1'b1 : first_mem_access;
  assign n13936 = execute_start ? 3'b001 : block_rw_stage;
  assign n13938 = execute_start ? 4'b0000 : block_regindex;
  assign n13939 = execute_start ? n13919 : endaddress;
  assign n13940 = execute_start ? n13931 : endaddressrlist;
  assign n13941 = execute_start ? execute_block_reglist : block_reglist;
  assign n13942 = execute_start ? execute_pc : block_switch_pc;
  assign n13944 = block_rw_stage == 3'b000;
  assign n13945 = block_reglist[15]; // extract
  assign n13948 = n13945 ? 4'b1111 : 4'b0000;
  assign n13950 = block_reglist[14]; // extract
  assign n13952 = n13950 ? 4'b1110 : n13948;
  assign n13953 = block_reglist[13]; // extract
  assign n13955 = n13953 ? 4'b1101 : n13952;
  assign n13956 = block_reglist[12]; // extract
  assign n13958 = n13956 ? 4'b1100 : n13955;
  assign n13959 = block_reglist[11]; // extract
  assign n13961 = n13959 ? 4'b1011 : n13958;
  assign n13962 = block_reglist[10]; // extract
  assign n13964 = n13962 ? 4'b1010 : n13961;
  assign n13965 = block_reglist[9]; // extract
  assign n13967 = n13965 ? 4'b1001 : n13964;
  assign n13968 = block_reglist[8]; // extract
  assign n13970 = n13968 ? 4'b1000 : n13967;
  assign n13971 = block_reglist[7]; // extract
  assign n13973 = n13971 ? 4'b0111 : n13970;
  assign n13974 = block_reglist[6]; // extract
  assign n13976 = n13974 ? 4'b0110 : n13973;
  assign n13977 = block_reglist[5]; // extract
  assign n13979 = n13977 ? 4'b0101 : n13976;
  assign n13980 = block_reglist[4]; // extract
  assign n13982 = n13980 ? 4'b0100 : n13979;
  assign n13983 = block_reglist[3]; // extract
  assign n13985 = n13983 ? 4'b0011 : n13982;
  assign n13986 = block_reglist[2]; // extract
  assign n13988 = n13986 ? 4'b0010 : n13985;
  assign n13989 = block_reglist[1]; // extract
  assign n13991 = n13989 ? 4'b0001 : n13988;
  assign n13992 = block_reglist[0]; // extract
  assign n13993 = block_reglist[15:1]; // extract
  assign n13995 = {1'b0, n13993};
  assign n13997 = execute_functions_detail == 5'b10000;
  assign n14000 = n13997 ? 3'b100 : 3'b010;
  assign n14001 = {28'b0, n13991};  // uext
  assign n14002 = block_reglist >> n14001;
  assign n14003 = {28'b0, block_regindex};  // uext
  assign n14004 = {28'b0, n13991};  // uext
  assign n14005 = n14003 + n14004;
  assign n14006 = n14005[3:0];  // trunc
  assign n14007 = n13992 ? n14000 : block_rw_stage;
  assign n14008 = n13992 ? block_regindex : n14006;
  assign n14009 = n13992 ? n13995 : n14002;
  assign n14011 = block_reglist == 16'b0000000000000000;
  assign n14013 = busaddress - 32'b00000000000000000000000000000100;
  assign n14014 = execute_datatransfer_preadd ? n14013 : busaddress;
  assign n14015 = execute_datatransfer_addup ? n14014 : endaddress;
  assign n14016 = execute_block_emptylist ? endaddress : n14015;
  assign n14017 = execute_block_reglist[15]; // extract
  assign n14018 = ~n14017;
  assign n14020 = execute_functions_detail == 5'b10001;
  assign n14021 = n14018 | n14020;
  assign n14022 = {27'b0, codeticksaccess1632};  // uext
  assign n14024 = 32'b00000000000000000000000000000001 + n14022;
  assign n14025 = n14024[4:0];  // trunc
  assign n14026 = n14021 ? n14025 : n12527;
  assign n14029 = n14021 ? 1'b1 : 1'b0;
  assign n14031 = n14021 ? codebaseaccess1632 : 5'b00000;
  assign n14032 = execute_block_switchmode ? n12527 : n14026;
  assign n14034 = execute_block_switchmode ? 1'b0 : n14029;
  assign n14036 = execute_block_switchmode ? 5'b00000 : n14031;
  assign n14038 = execute_block_switchmode ? n12554 : 1'b1;
  assign n14041 = execute_block_switchmode ? 3'b111 : 3'b000;
  assign n14042 = execute_datatransfer_writeback ? n12527 : n14032;
  assign n14044 = execute_datatransfer_writeback ? 1'b0 : n14034;
  assign n14046 = execute_datatransfer_writeback ? 5'b00000 : n14036;
  assign n14047 = execute_datatransfer_writeback ? n12554 : n14038;
  assign n14048 = n14057 ? n14016 : busaddress;
  assign n14050 = execute_datatransfer_writeback ? 3'b110 : n14041;
  assign n14051 = n14011 ? n14042 : n12527;
  assign n14053 = n14011 ? n14044 : 1'b0;
  assign n14055 = n14011 ? n14046 : 5'b00000;
  assign n14056 = n14011 ? n14047 : n12554;
  assign n14057 = execute_datatransfer_writeback & n14011;
  assign n14058 = n14011 ? n14050 : n14007;
  assign n14060 = cpu_mode != 4'b0000;
  assign n14061 = n14060 & execute_block_usermoderegs;
  assign n14063 = cpu_mode != 4'b1111;
  assign n14064 = n14063 & n14061;
  assign n14066 = block_regindex == 4'b1000;
  assign n14068 = block_regindex == 4'b1001;
  assign n14070 = block_regindex == 4'b1010;
  assign n14072 = block_regindex == 4'b1011;
  assign n14074 = block_regindex == 4'b1100;
  assign n14076 = block_regindex == 4'b1101;
  assign n14078 = block_regindex == 4'b1110;
  assign n14079 = {n14078, n14076, n14074, n14072, n14070, n14068, n14066};
  always @*
    case (n14079)
      7'b1000000: n14081 = regs_0_14;
      7'b0100000: n14081 = regs_0_13;
      7'b0010000: n14081 = regs_0_12;
      7'b0001000: n14081 = regs_0_11;
      7'b0000100: n14081 = regs_0_10;
      7'b0000010: n14081 = regs_0_9;
      7'b0000001: n14081 = regs_0_8;
      default: n14081 = 32'b00000000000000000000000000000000;
    endcase
  assign n14082 = {28'b0, block_regindex};  // uext
  assign n14084 = n14082 == 32'b00000000000000000000000000001111;
  assign n14085 = ~first_mem_access;
  assign n14086 = {27'b0, execute_rn_op1};  // uext
  assign n14087 = {1'b0, n14086};  // uext
  assign n14088 = {28'b0, block_regindex};  // uext
  assign n14089 = n14087 == n14088;
  assign n14090 = n14089 & n14085;
  assign n14091 = {1'b0, block_regindex};  // uext
  assign n14093 = 5'b10001 - n14091;
  assign n14096 = n14090 ? endaddressrlist : n15595;
  assign n14097 = n14084 ? block_pc_next : n14096;
  assign n14098 = n14064 ? n14081 : n14097;
  assign n14100 = block_rw_stage == 3'b001;
  assign n14101 = ~decode_request;
  assign n14102 = n14101 & fetch_available;
  assign n14103 = busaddress[31:2]; // extract
  assign n14105 = {n14103, 2'b00};
  assign n14106 = busaddress[1:0]; // extract
  assign n14107 = busaddress[27]; // extract
  assign n14108 = {27'b0, dataticksaccess32};  // uext
  assign n14110 = 32'b00000000000000000000000000000001 + n14108;
  assign n14111 = n14110[4:0];  // trunc
  assign n14112 = {27'b0, dataticksaccess32};  // uext
  assign n14114 = 32'b00000000000000000000000000000010 + n14112;
  assign n14115 = {27'b0, codeticksaccess16};  // uext
  assign n14116 = {27'b0, codeticksaccessseq16};  // uext
  assign n14117 = n14115 - n14116;
  assign n14119 = n14117 - 32'b00000000000000000000000000000001;
  assign n14120 = n14114 + n14119;
  assign n14121 = n14120[4:0];  // trunc
  assign n14122 = {27'b0, dataticksaccessseq32};  // uext
  assign n14124 = 32'b00000000000000000000000000000001 + n14122;
  assign n14125 = n14124[4:0];  // trunc
  assign n14126 = {27'b0, dataticksaccessseq32};  // uext
  assign n14128 = 32'b00000000000000000000000000000001 + n14126;
  assign n14129 = {27'b0, codeticksaccess16};  // uext
  assign n14130 = {27'b0, codeticksaccessseq16};  // uext
  assign n14131 = n14129 - n14130;
  assign n14133 = n14131 - 32'b00000000000000000000000000000001;
  assign n14134 = n14128 + n14133;
  assign n14135 = n14134[4:0];  // trunc
  assign n14136 = first_mem_access ? n14111 : n14125;
  assign n14137 = first_mem_access ? n14121 : n14135;
  assign n14138 = n14102 ? block_writevalue : n15160;
  assign n14140 = n14102 ? n14106 : 2'b00;
  assign n14141 = n14102 ? n14136 : n12527;
  assign n14144 = n14102 ? 1'b1 : 1'b0;
  assign n14145 = n14102 ? n14107 : n12530;
  assign n14147 = n14102 ? n14137 : 5'b00000;
  assign n14149 = n14102 ? 1'b1 : executebus;
  assign n14150 = n14102 ? n14105 : bus_execute_adr;
  assign n14152 = n14102 ? 1'b0 : bus_execute_rnw;
  assign n14155 = n14102 ? 1'b1 : 1'b0;
  assign n14157 = n14102 ? 2'b10 : bus_execute_acc;
  assign n14159 = n14102 ? 1'b0 : first_mem_access;
  assign n14161 = n14102 ? 3'b011 : block_rw_stage;
  assign n14163 = block_rw_stage == 3'b010;
  assign n14165 = busaddress + 32'b00000000000000000000000000000100;
  assign n14166 = {28'b0, block_regindex};  // uext
  assign n14168 = $signed(n14166) < $signed(32'b00000000000000000000000000001111);
  assign n14169 = {28'b0, block_regindex};  // uext
  assign n14171 = n14169 + 32'b00000000000000000000000000000001;
  assign n14172 = n14171[3:0];  // trunc
  assign n14173 = n14179 ? n14172 : block_regindex;
  assign n14175 = gb_bus_done ? 1'b0 : executebus;
  assign n14176 = gb_bus_done ? n14165 : busaddress;
  assign n14178 = gb_bus_done ? 3'b001 : block_rw_stage;
  assign n14179 = n14168 & gb_bus_done;
  assign n14181 = block_rw_stage == 3'b011;
  assign n14182 = ~decode_request;
  assign n14183 = n14182 & fetch_available;
  assign n14184 = busaddress[31:2]; // extract
  assign n14186 = {n14184, 2'b00};
  assign n14187 = busaddress[1:0]; // extract
  assign n14188 = busaddress[27]; // extract
  assign n14189 = {27'b0, dataticksaccess32};  // uext
  assign n14191 = 32'b00000000000000000000000000000010 + n14189;
  assign n14192 = n14191[4:0];  // trunc
  assign n14193 = {27'b0, dataticksaccess32};  // uext
  assign n14195 = 32'b00000000000000000000000000000011 + n14193;
  assign n14196 = {27'b0, codeticksaccess16};  // uext
  assign n14197 = {27'b0, codeticksaccessseq16};  // uext
  assign n14198 = n14196 - n14197;
  assign n14200 = n14198 - 32'b00000000000000000000000000000001;
  assign n14201 = n14195 + n14200;
  assign n14202 = n14201[4:0];  // trunc
  assign n14203 = {27'b0, dataticksaccessseq32};  // uext
  assign n14205 = 32'b00000000000000000000000000000001 + n14203;
  assign n14206 = n14205[4:0];  // trunc
  assign n14207 = {27'b0, dataticksaccessseq32};  // uext
  assign n14209 = 32'b00000000000000000000000000000001 + n14207;
  assign n14210 = {27'b0, codeticksaccess16};  // uext
  assign n14211 = {27'b0, codeticksaccessseq16};  // uext
  assign n14212 = n14210 - n14211;
  assign n14214 = n14212 - 32'b00000000000000000000000000000001;
  assign n14215 = n14209 + n14214;
  assign n14216 = n14215[4:0];  // trunc
  assign n14217 = first_mem_access ? n14192 : n14206;
  assign n14218 = first_mem_access ? n14202 : n14216;
  assign n14220 = n14183 ? n14187 : 2'b00;
  assign n14221 = n14183 ? n14217 : n12527;
  assign n14224 = n14183 ? 1'b1 : 1'b0;
  assign n14225 = n14183 ? n14188 : n12530;
  assign n14227 = n14183 ? n14218 : 5'b00000;
  assign n14229 = n14183 ? 1'b1 : executebus;
  assign n14230 = n14183 ? n14186 : bus_execute_adr;
  assign n14232 = n14183 ? 1'b1 : bus_execute_rnw;
  assign n14235 = n14183 ? 1'b1 : 1'b0;
  assign n14237 = n14183 ? 2'b10 : bus_execute_acc;
  assign n14239 = n14183 ? 1'b0 : first_mem_access;
  assign n14241 = n14183 ? 3'b101 : block_rw_stage;
  assign n14243 = block_rw_stage == 3'b100;
  assign n14245 = busaddress + 32'b00000000000000000000000000000100;
  assign n14246 = {28'b0, block_regindex};  // uext
  assign n14248 = $signed(n14246) < $signed(32'b00000000000000000000000000001111);
  assign n14249 = {28'b0, block_regindex};  // uext
  assign n14251 = n14249 + 32'b00000000000000000000000000000001;
  assign n14252 = n14251[3:0];  // trunc
  assign n14253 = n14284 ? n14252 : block_regindex;
  assign n14255 = cpu_mode != 4'b0000;
  assign n14256 = n14255 & execute_block_usermoderegs;
  assign n14258 = cpu_mode != 4'b1111;
  assign n14259 = n14258 & n14256;
  assign n14261 = n14259 ? n12560 : 1'b1;
  assign n14264 = n14259 ? 1'b1 : 1'b0;
  assign n14266 = {28'b0, block_regindex};  // uext
  assign n14268 = n14266 == 32'b00000000000000000000000000001111;
  assign n14270 = n14268 ? execute_block_switchmode : 1'b0;
  assign n14271 = n14285 ? gb_bus_din : block_switch_pc;
  assign n14273 = gb_bus_done ? n14270 : 1'b0;
  assign n14275 = gb_bus_done ? 1'b0 : executebus;
  assign n14276 = gb_bus_done ? gb_bus_din : n12555;
  assign n14277 = gb_bus_done ? block_regindex : n12557;
  assign n14278 = gb_bus_done ? n14261 : n12560;
  assign n14280 = gb_bus_done ? n14264 : 1'b0;
  assign n14281 = gb_bus_done ? n14245 : busaddress;
  assign n14283 = gb_bus_done ? 3'b001 : block_rw_stage;
  assign n14284 = n14248 & gb_bus_done;
  assign n14285 = n14268 & gb_bus_done;
  assign n14287 = block_rw_stage == 3'b101;
  assign n14288 = execute_block_reglist[15]; // extract
  assign n14289 = ~n14288;
  assign n14291 = execute_functions_detail == 5'b10001;
  assign n14292 = n14289 | n14291;
  assign n14293 = {27'b0, codeticksaccess1632};  // uext
  assign n14295 = 32'b00000000000000000000000000000001 + n14293;
  assign n14296 = n14295[4:0];  // trunc
  assign n14297 = n14292 ? n14296 : n12527;
  assign n14300 = n14292 ? 1'b1 : 1'b0;
  assign n14302 = n14292 ? codebaseaccess1632 : 5'b00000;
  assign n14303 = execute_block_switchmode ? n12527 : n14297;
  assign n14305 = execute_block_switchmode ? 1'b0 : n14300;
  assign n14307 = execute_block_switchmode ? 5'b00000 : n14302;
  assign n14309 = execute_block_switchmode ? n12554 : 1'b1;
  assign n14312 = execute_block_switchmode ? 3'b111 : 3'b000;
  assign n14314 = block_rw_stage == 3'b110;
  assign n14315 = regs[3:0]; // extract
  assign n14316 = cpu_mode != n14315;
  assign n14318 = n14316 ? 1'b1 : n12563;
  assign n14320 = cpu_mode == 4'b0000;
  assign n14321 = regs[3:0]; // extract
  assign n14323 = n14321 == 4'b1111;
  assign n14324 = n14323 & n14320;
  assign n14326 = cpu_mode == 4'b1111;
  assign n14327 = regs[3:0]; // extract
  assign n14329 = n14327 == 4'b0000;
  assign n14330 = n14329 & n14326;
  assign n14331 = n14324 | n14330;
  assign n14333 = n14331 ? 1'b0 : n14318;
  assign n14334 = regs[3:0]; // extract
  assign n14335 = regs[5]; // extract
  assign n14336 = regs[6]; // extract
  assign n14337 = regs[7]; // extract
  assign n14338 = regs[31]; // extract
  assign n14339 = regs[30]; // extract
  assign n14340 = regs[29]; // extract
  assign n14341 = regs[28]; // extract
  assign n14342 = regs[5]; // extract
  assign n14343 = block_switch_pc[31:1]; // extract
  assign n14345 = {n14343, 1'b0};
  assign n14346 = block_switch_pc[31:2]; // extract
  assign n14348 = {n14346, 2'b00};
  assign n14349 = n14342 ? n14345 : n14348;
  assign n14350 = regs[5]; // extract
  assign n14351 = thumbmode == n14350;
  assign n14352 = {27'b0, codeticksaccess1632};  // uext
  assign n14354 = 32'b00000000000000000000000000000001 + n14352;
  assign n14355 = n14354[4:0];  // trunc
  assign n14357 = n14351 ? 1'b1 : n12550;
  assign n14359 = n14351 ? n12503 : 1'b1;
  assign n14360 = n14351 ? n14355 : n12527;
  assign n14363 = n14351 ? 1'b1 : 1'b0;
  assign n14365 = n14351 ? codebaseaccess1632 : 5'b00000;
  assign n14367 = block_rw_stage == 3'b111;
  assign n14368 = {n14367, n14314, n14287, n14243, n14181, n14163, n14100, n13944};
  always @*
    case (n14368)
      8'b10000000: n14370 = n15160;
      8'b01000000: n14370 = n15160;
      8'b00100000: n14370 = n15160;
      8'b00010000: n14370 = n15160;
      8'b00001000: n14370 = n15160;
      8'b00000100: n14370 = n14138;
      8'b00000010: n14370 = n15160;
      8'b00000001: n14370 = n15160;
      default: n14370 = 32'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14373 = 2'b00;
      8'b01000000: n14373 = 2'b00;
      8'b00100000: n14373 = 2'b00;
      8'b00010000: n14373 = n14220;
      8'b00001000: n14373 = 2'b00;
      8'b00000100: n14373 = n14140;
      8'b00000010: n14373 = 2'b00;
      8'b00000001: n14373 = 2'b00;
      default: n14373 = 2'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14375 = n14335;
      8'b01000000: n14375 = n12543;
      8'b00100000: n14375 = n12543;
      8'b00010000: n14375 = n12543;
      8'b00001000: n14375 = n12543;
      8'b00000100: n14375 = n12543;
      8'b00000010: n14375 = n12543;
      8'b00000001: n14375 = n12543;
      default: n14375 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14377 = n14337;
      8'b01000000: n14377 = n12545;
      8'b00100000: n14377 = n12545;
      8'b00010000: n14377 = n12545;
      8'b00001000: n14377 = n12545;
      8'b00000100: n14377 = n12545;
      8'b00000010: n14377 = n12545;
      8'b00000001: n14377 = n12545;
      default: n14377 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14379 = n14336;
      8'b01000000: n14379 = fiq_disable;
      8'b00100000: n14379 = fiq_disable;
      8'b00010000: n14379 = fiq_disable;
      8'b00001000: n14379 = fiq_disable;
      8'b00000100: n14379 = fiq_disable;
      8'b00000010: n14379 = fiq_disable;
      8'b00000001: n14379 = fiq_disable;
      default: n14379 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14381 = n14339;
      8'b01000000: n14381 = flag_zero;
      8'b00100000: n14381 = flag_zero;
      8'b00010000: n14381 = flag_zero;
      8'b00001000: n14381 = flag_zero;
      8'b00000100: n14381 = flag_zero;
      8'b00000010: n14381 = flag_zero;
      8'b00000001: n14381 = flag_zero;
      default: n14381 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14383 = n14340;
      8'b01000000: n14383 = flag_carry;
      8'b00100000: n14383 = flag_carry;
      8'b00010000: n14383 = flag_carry;
      8'b00001000: n14383 = flag_carry;
      8'b00000100: n14383 = flag_carry;
      8'b00000010: n14383 = flag_carry;
      8'b00000001: n14383 = flag_carry;
      default: n14383 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14385 = n14338;
      8'b01000000: n14385 = flag_negative;
      8'b00100000: n14385 = flag_negative;
      8'b00010000: n14385 = flag_negative;
      8'b00001000: n14385 = flag_negative;
      8'b00000100: n14385 = flag_negative;
      8'b00000010: n14385 = flag_negative;
      8'b00000001: n14385 = flag_negative;
      default: n14385 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14387 = n14341;
      8'b01000000: n14387 = flag_v_overflow;
      8'b00100000: n14387 = flag_v_overflow;
      8'b00010000: n14387 = flag_v_overflow;
      8'b00001000: n14387 = flag_v_overflow;
      8'b00000100: n14387 = flag_v_overflow;
      8'b00000010: n14387 = flag_v_overflow;
      8'b00000001: n14387 = flag_v_overflow;
      default: n14387 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14389 = n14334;
      8'b01000000: n14389 = n12547;
      8'b00100000: n14389 = n12547;
      8'b00010000: n14389 = n12547;
      8'b00001000: n14389 = n12547;
      8'b00000100: n14389 = n12547;
      8'b00000010: n14389 = n12547;
      8'b00000001: n14389 = n12547;
      default: n14389 = 4'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14391 = cpu_mode;
      8'b01000000: n14391 = n12548;
      8'b00100000: n14391 = n12548;
      8'b00010000: n14391 = n12548;
      8'b00001000: n14391 = n12548;
      8'b00000100: n14391 = n12548;
      8'b00000010: n14391 = n12548;
      8'b00000001: n14391 = n12548;
      default: n14391 = 4'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14393 = n14357;
      8'b01000000: n14393 = n12550;
      8'b00100000: n14393 = n12550;
      8'b00010000: n14393 = n12550;
      8'b00001000: n14393 = n12550;
      8'b00000100: n14393 = n12550;
      8'b00000010: n14393 = n12550;
      8'b00000001: n14393 = n12550;
      default: n14393 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14395 = n14349;
      8'b01000000: n14395 = n12552;
      8'b00100000: n14395 = n12552;
      8'b00010000: n14395 = n12552;
      8'b00001000: n14395 = n12552;
      8'b00000100: n14395 = n12552;
      8'b00000010: n14395 = n12552;
      8'b00000001: n14395 = n12552;
      default: n14395 = 32'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14397 = n14359;
      8'b01000000: n14397 = n12503;
      8'b00100000: n14397 = n12503;
      8'b00010000: n14397 = n12503;
      8'b00001000: n14397 = n12503;
      8'b00000100: n14397 = n12503;
      8'b00000010: n14397 = n12503;
      8'b00000001: n14397 = n12503;
      default: n14397 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14400 = 1'b0;
      8'b01000000: n14400 = 1'b0;
      8'b00100000: n14400 = n14273;
      8'b00010000: n14400 = 1'b0;
      8'b00001000: n14400 = 1'b0;
      8'b00000100: n14400 = 1'b0;
      8'b00000010: n14400 = 1'b0;
      8'b00000001: n14400 = 1'b0;
      default: n14400 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14402 = n14360;
      8'b01000000: n14402 = n14303;
      8'b00100000: n14402 = n12527;
      8'b00010000: n14402 = n14221;
      8'b00001000: n14402 = n12527;
      8'b00000100: n14402 = n14141;
      8'b00000010: n14402 = n14051;
      8'b00000001: n14402 = n12527;
      default: n14402 = 5'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14405 = 1'b0;
      8'b01000000: n14405 = 1'b0;
      8'b00100000: n14405 = 1'b0;
      8'b00010000: n14405 = n14224;
      8'b00001000: n14405 = 1'b0;
      8'b00000100: n14405 = n14144;
      8'b00000010: n14405 = 1'b0;
      8'b00000001: n14405 = 1'b0;
      default: n14405 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14408 = n14363;
      8'b01000000: n14408 = n14305;
      8'b00100000: n14408 = 1'b0;
      8'b00010000: n14408 = 1'b0;
      8'b00001000: n14408 = 1'b0;
      8'b00000100: n14408 = 1'b0;
      8'b00000010: n14408 = n14053;
      8'b00000001: n14408 = 1'b0;
      default: n14408 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14410 = n12530;
      8'b01000000: n14410 = n12530;
      8'b00100000: n14410 = n12530;
      8'b00010000: n14410 = n14225;
      8'b00001000: n14410 = n12530;
      8'b00000100: n14410 = n14145;
      8'b00000010: n14410 = n12530;
      8'b00000001: n14410 = n12530;
      default: n14410 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14413 = 5'b00000;
      8'b01000000: n14413 = 5'b00000;
      8'b00100000: n14413 = 5'b00000;
      8'b00010000: n14413 = n14227;
      8'b00001000: n14413 = 5'b00000;
      8'b00000100: n14413 = n14147;
      8'b00000010: n14413 = 5'b00000;
      8'b00000001: n14413 = 5'b00000;
      default: n14413 = 5'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14416 = n14365;
      8'b01000000: n14416 = n14307;
      8'b00100000: n14416 = 5'b00000;
      8'b00010000: n14416 = 5'b00000;
      8'b00001000: n14416 = 5'b00000;
      8'b00000100: n14416 = 5'b00000;
      8'b00000010: n14416 = n14055;
      8'b00000001: n14416 = 5'b00000;
      default: n14416 = 5'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14419 = 1'b1;
      8'b01000000: n14419 = n14309;
      8'b00100000: n14419 = n12554;
      8'b00010000: n14419 = n12554;
      8'b00001000: n14419 = n12554;
      8'b00000100: n14419 = n12554;
      8'b00000010: n14419 = n14056;
      8'b00000001: n14419 = n12554;
      default: n14419 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14421 = executebus;
      8'b01000000: n14421 = executebus;
      8'b00100000: n14421 = n14275;
      8'b00010000: n14421 = n14229;
      8'b00001000: n14421 = n14175;
      8'b00000100: n14421 = n14149;
      8'b00000010: n14421 = executebus;
      8'b00000001: n14421 = executebus;
      default: n14421 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14423 = n12555;
      8'b01000000: n14423 = busaddress;
      8'b00100000: n14423 = n14276;
      8'b00010000: n14423 = n12555;
      8'b00001000: n14423 = n12555;
      8'b00000100: n14423 = n12555;
      8'b00000010: n14423 = n12555;
      8'b00000001: n14423 = n12555;
      default: n14423 = 32'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14425 = n12557;
      8'b01000000: n14425 = execute_rn_op1;
      8'b00100000: n14425 = n14277;
      8'b00010000: n14425 = n12557;
      8'b00001000: n14425 = n12557;
      8'b00000100: n14425 = n12557;
      8'b00000010: n14425 = n12557;
      8'b00000001: n14425 = n12557;
      default: n14425 = 4'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14428 = n12560;
      8'b01000000: n14428 = 1'b1;
      8'b00100000: n14428 = n14278;
      8'b00010000: n14428 = n12560;
      8'b00001000: n14428 = n12560;
      8'b00000100: n14428 = n12560;
      8'b00000010: n14428 = n12560;
      8'b00000001: n14428 = n12560;
      default: n14428 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14431 = 1'b0;
      8'b01000000: n14431 = 1'b0;
      8'b00100000: n14431 = n14280;
      8'b00010000: n14431 = 1'b0;
      8'b00001000: n14431 = 1'b0;
      8'b00000100: n14431 = 1'b0;
      8'b00000010: n14431 = 1'b0;
      8'b00000001: n14431 = 1'b0;
      default: n14431 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14433 = n14333;
      8'b01000000: n14433 = n12563;
      8'b00100000: n14433 = n12563;
      8'b00010000: n14433 = n12563;
      8'b00001000: n14433 = n12563;
      8'b00000100: n14433 = n12563;
      8'b00000010: n14433 = n12563;
      8'b00000001: n14433 = n12563;
      default: n14433 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14436 = 1'b1;
      8'b01000000: n14436 = n12567;
      8'b00100000: n14436 = n12567;
      8'b00010000: n14436 = n12567;
      8'b00001000: n14436 = n12567;
      8'b00000100: n14436 = n12567;
      8'b00000010: n14436 = n12567;
      8'b00000001: n14436 = n12567;
      default: n14436 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14438 = bus_execute_adr;
      8'b01000000: n14438 = bus_execute_adr;
      8'b00100000: n14438 = bus_execute_adr;
      8'b00010000: n14438 = n14230;
      8'b00001000: n14438 = bus_execute_adr;
      8'b00000100: n14438 = n14150;
      8'b00000010: n14438 = bus_execute_adr;
      8'b00000001: n14438 = bus_execute_adr;
      default: n14438 = 32'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14440 = bus_execute_rnw;
      8'b01000000: n14440 = bus_execute_rnw;
      8'b00100000: n14440 = bus_execute_rnw;
      8'b00010000: n14440 = n14232;
      8'b00001000: n14440 = bus_execute_rnw;
      8'b00000100: n14440 = n14152;
      8'b00000010: n14440 = bus_execute_rnw;
      8'b00000001: n14440 = bus_execute_rnw;
      default: n14440 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14443 = 1'b0;
      8'b01000000: n14443 = 1'b0;
      8'b00100000: n14443 = 1'b0;
      8'b00010000: n14443 = n14235;
      8'b00001000: n14443 = 1'b0;
      8'b00000100: n14443 = n14155;
      8'b00000010: n14443 = 1'b0;
      8'b00000001: n14443 = 1'b0;
      default: n14443 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14445 = bus_execute_acc;
      8'b01000000: n14445 = bus_execute_acc;
      8'b00100000: n14445 = bus_execute_acc;
      8'b00010000: n14445 = n14237;
      8'b00001000: n14445 = bus_execute_acc;
      8'b00000100: n14445 = n14157;
      8'b00000010: n14445 = bus_execute_acc;
      8'b00000001: n14445 = bus_execute_acc;
      default: n14445 = 2'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14447 = busaddress;
      8'b01000000: n14447 = busaddress;
      8'b00100000: n14447 = n14281;
      8'b00010000: n14447 = busaddress;
      8'b00001000: n14447 = n14176;
      8'b00000100: n14447 = busaddress;
      8'b00000010: n14447 = n14048;
      8'b00000001: n14447 = n13932;
      default: n14447 = 32'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14449 = first_mem_access;
      8'b01000000: n14449 = first_mem_access;
      8'b00100000: n14449 = first_mem_access;
      8'b00010000: n14449 = n14239;
      8'b00001000: n14449 = first_mem_access;
      8'b00000100: n14449 = n14159;
      8'b00000010: n14449 = first_mem_access;
      8'b00000001: n14449 = n13934;
      default: n14449 = 1'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14452 = 3'b000;
      8'b01000000: n14452 = n14312;
      8'b00100000: n14452 = n14283;
      8'b00010000: n14452 = n14241;
      8'b00001000: n14452 = n14178;
      8'b00000100: n14452 = n14161;
      8'b00000010: n14452 = n14058;
      8'b00000001: n14452 = n13936;
      default: n14452 = 3'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14454 = block_regindex;
      8'b01000000: n14454 = block_regindex;
      8'b00100000: n14454 = n14253;
      8'b00010000: n14454 = block_regindex;
      8'b00001000: n14454 = n14173;
      8'b00000100: n14454 = block_regindex;
      8'b00000010: n14454 = n14008;
      8'b00000001: n14454 = n13938;
      default: n14454 = 4'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14456 = endaddress;
      8'b01000000: n14456 = endaddress;
      8'b00100000: n14456 = endaddress;
      8'b00010000: n14456 = endaddress;
      8'b00001000: n14456 = endaddress;
      8'b00000100: n14456 = endaddress;
      8'b00000010: n14456 = endaddress;
      8'b00000001: n14456 = n13939;
      default: n14456 = 32'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14458 = endaddressrlist;
      8'b01000000: n14458 = endaddressrlist;
      8'b00100000: n14458 = endaddressrlist;
      8'b00010000: n14458 = endaddressrlist;
      8'b00001000: n14458 = endaddressrlist;
      8'b00000100: n14458 = endaddressrlist;
      8'b00000010: n14458 = endaddressrlist;
      8'b00000001: n14458 = n13940;
      default: n14458 = 32'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14460 = block_writevalue;
      8'b01000000: n14460 = block_writevalue;
      8'b00100000: n14460 = block_writevalue;
      8'b00010000: n14460 = block_writevalue;
      8'b00001000: n14460 = block_writevalue;
      8'b00000100: n14460 = block_writevalue;
      8'b00000010: n14460 = n14098;
      8'b00000001: n14460 = block_writevalue;
      default: n14460 = 32'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14462 = block_reglist;
      8'b01000000: n14462 = block_reglist;
      8'b00100000: n14462 = block_reglist;
      8'b00010000: n14462 = block_reglist;
      8'b00001000: n14462 = block_reglist;
      8'b00000100: n14462 = block_reglist;
      8'b00000010: n14462 = n14009;
      8'b00000001: n14462 = n13941;
      default: n14462 = 16'bX;
    endcase
  always @*
    case (n14368)
      8'b10000000: n14464 = block_switch_pc;
      8'b01000000: n14464 = block_switch_pc;
      8'b00100000: n14464 = n14271;
      8'b00010000: n14464 = block_switch_pc;
      8'b00001000: n14464 = block_switch_pc;
      8'b00000100: n14464 = block_switch_pc;
      8'b00000010: n14464 = block_switch_pc;
      8'b00000001: n14464 = n13942;
      default: n14464 = 32'bX;
    endcase
  assign n14468 = execute_functions_detail == 5'b10000;
  assign n14470 = execute_functions_detail == 5'b10001;
  assign n14471 = n14468 | n14470;
  assign n14473 = execute_pcprev + 32'b00000000000000000000000000000010;
  assign n14475 = execute_pcprev + 32'b00000000000000000000000000000100;
  assign n14476 = thumbmode ? n14473 : n14475;
  assign n14478 = cpu_mode != 4'b0011;
  assign n14480 = n14497 ? 1'b1 : n12563;
  assign n14482 = execute_start ? 1'b0 : n12543;
  assign n14484 = execute_start ? 1'b1 : n12545;
  assign n14486 = execute_start ? 4'b0011 : n12547;
  assign n14487 = execute_start ? cpu_mode : n12548;
  assign n14489 = execute_start ? 32'b00000000000000000000000000001000 : n12552;
  assign n14491 = execute_start ? 1'b1 : n12503;
  assign n14492 = execute_start ? n14476 : n12555;
  assign n14494 = execute_start ? 4'b1110 : n12557;
  assign n14496 = execute_start ? 1'b1 : n12560;
  assign n14497 = n14478 & execute_start;
  assign n14499 = execute_start ? 1'b1 : n12567;
  assign n14502 = execute_start ? 1'b1 : 1'b0;
  assign n14504 = execute_functions_detail == 5'b10010;
  assign n14505 = regs[127:97]; // extract
  assign n14507 = {n14505, 1'b0};
  assign n14508 = execute_immidiate[10:0]; // extract
  assign n14510 = {n14508, 1'b0};
  assign n14511 = {20'b0, n14510};  // uext
  assign n14512 = n14507 + n14511;
  assign n14514 = execute_pc[31:1]; // extract
  assign n14515 = execute_start ? n14512 : n12552;
  assign n14517 = execute_start ? 1'b1 : n12503;
  assign n14518 = {n14514, 1'b1};
  assign n14519 = execute_start ? n14518 : n12555;
  assign n14521 = execute_start ? 4'b1110 : n12557;
  assign n14523 = execute_start ? 1'b1 : n12560;
  assign n14525 = execute_functions_detail == 5'b10011;
  assign n14526 = {n14525, n14504, n14471, n13895, n13488, n13442, n13264, n13243, n12992};
  always @*
    case (n14526)
      9'b100000000: n14528 = n15160;
      9'b010000000: n14528 = n15160;
      9'b001000000: n14528 = n14370;
      9'b000100000: n14528 = n13834;
      9'b000010000: n14528 = n15160;
      9'b000001000: n14528 = n15160;
      9'b000000100: n14528 = n15160;
      9'b000000010: n14528 = n15160;
      9'b000000001: n14528 = n15160;
      default: n14528 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14531 = 2'b00;
      9'b010000000: n14531 = 2'b00;
      9'b001000000: n14531 = n14373;
      9'b000100000: n14531 = 2'b00;
      9'b000010000: n14531 = 2'b00;
      9'b000001000: n14531 = 2'b00;
      9'b000000100: n14531 = 2'b00;
      9'b000000010: n14531 = 2'b00;
      9'b000000001: n14531 = 2'b00;
      default: n14531 = 2'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14534 = n12543;
      9'b010000000: n14534 = n14482;
      9'b001000000: n14534 = n14375;
      9'b000100000: n14534 = n12543;
      9'b000010000: n14534 = n13477;
      9'b000001000: n14534 = n13387;
      9'b000000100: n14534 = n12543;
      9'b000000010: n14534 = n12543;
      9'b000000001: n14534 = n12882;
      default: n14534 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14536 = n12545;
      9'b010000000: n14536 = n14484;
      9'b001000000: n14536 = n14377;
      9'b000100000: n14536 = n12545;
      9'b000010000: n14536 = n12545;
      9'b000001000: n14536 = n13389;
      9'b000000100: n14536 = n12545;
      9'b000000010: n14536 = n12545;
      9'b000000001: n14536 = n12884;
      default: n14536 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14538 = fiq_disable;
      9'b010000000: n14538 = fiq_disable;
      9'b001000000: n14538 = n14379;
      9'b000100000: n14538 = fiq_disable;
      9'b000010000: n14538 = fiq_disable;
      9'b000001000: n14538 = n13391;
      9'b000000100: n14538 = fiq_disable;
      9'b000000010: n14538 = fiq_disable;
      9'b000000001: n14538 = n12886;
      default: n14538 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14540 = flag_zero;
      9'b010000000: n14540 = flag_zero;
      9'b001000000: n14540 = n14381;
      9'b000100000: n14540 = flag_zero;
      9'b000010000: n14540 = flag_zero;
      9'b000001000: n14540 = n13393;
      9'b000000100: n14540 = flag_zero;
      9'b000000010: n14540 = n13197;
      9'b000000001: n14540 = n12888;
      default: n14540 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14542 = flag_carry;
      9'b010000000: n14542 = flag_carry;
      9'b001000000: n14542 = n14383;
      9'b000100000: n14542 = flag_carry;
      9'b000010000: n14542 = flag_carry;
      9'b000001000: n14542 = n13395;
      9'b000000100: n14542 = flag_carry;
      9'b000000010: n14542 = flag_carry;
      9'b000000001: n14542 = n12890;
      default: n14542 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14544 = flag_negative;
      9'b010000000: n14544 = flag_negative;
      9'b001000000: n14544 = n14385;
      9'b000100000: n14544 = flag_negative;
      9'b000010000: n14544 = flag_negative;
      9'b000001000: n14544 = n13397;
      9'b000000100: n14544 = flag_negative;
      9'b000000010: n14544 = n13199;
      9'b000000001: n14544 = n12892;
      default: n14544 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14546 = flag_v_overflow;
      9'b010000000: n14546 = flag_v_overflow;
      9'b001000000: n14546 = n14387;
      9'b000100000: n14546 = flag_v_overflow;
      9'b000010000: n14546 = flag_v_overflow;
      9'b000001000: n14546 = n13399;
      9'b000000100: n14546 = flag_v_overflow;
      9'b000000010: n14546 = flag_v_overflow;
      9'b000000001: n14546 = n12894;
      default: n14546 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14548 = n12547;
      9'b010000000: n14548 = n14486;
      9'b001000000: n14548 = n14389;
      9'b000100000: n14548 = n12547;
      9'b000010000: n14548 = n12547;
      9'b000001000: n14548 = n13401;
      9'b000000100: n14548 = n12547;
      9'b000000010: n14548 = n12547;
      9'b000000001: n14548 = n12896;
      default: n14548 = 4'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14550 = n12548;
      9'b010000000: n14550 = n14487;
      9'b001000000: n14550 = n14391;
      9'b000100000: n14550 = n12548;
      9'b000010000: n14550 = n12548;
      9'b000001000: n14550 = n13403;
      9'b000000100: n14550 = n12548;
      9'b000000010: n14550 = n12548;
      9'b000000001: n14550 = n12898;
      default: n14550 = 4'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14552 = n12550;
      9'b010000000: n14552 = n12550;
      9'b001000000: n14552 = n14393;
      9'b000100000: n14552 = n12550;
      9'b000010000: n14552 = n12550;
      9'b000001000: n14552 = n13405;
      9'b000000100: n14552 = n12550;
      9'b000000010: n14552 = n12550;
      9'b000000001: n14552 = n12550;
      default: n14552 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14554 = n14515;
      9'b010000000: n14554 = n14489;
      9'b001000000: n14554 = n14395;
      9'b000100000: n14554 = n12552;
      9'b000010000: n14554 = n13480;
      9'b000001000: n14554 = n13407;
      9'b000000100: n14554 = n12552;
      9'b000000010: n14554 = n12552;
      9'b000000001: n14554 = n12552;
      default: n14554 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14556 = n14517;
      9'b010000000: n14556 = n14491;
      9'b001000000: n14556 = n14397;
      9'b000100000: n14556 = n12503;
      9'b000010000: n14556 = n13482;
      9'b000001000: n14556 = n12503;
      9'b000000100: n14556 = n12503;
      9'b000000010: n14556 = n12503;
      9'b000000001: n14556 = n12503;
      default: n14556 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14559 = 1'b0;
      9'b010000000: n14559 = 1'b0;
      9'b001000000: n14559 = n14400;
      9'b000100000: n14559 = 1'b0;
      9'b000010000: n14559 = 1'b0;
      9'b000001000: n14559 = 1'b0;
      9'b000000100: n14559 = 1'b0;
      9'b000000010: n14559 = 1'b0;
      9'b000000001: n14559 = 1'b0;
      default: n14559 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14562 = n12527;
      9'b010000000: n14562 = n12527;
      9'b001000000: n14562 = n14402;
      9'b000100000: n14562 = n13836;
      9'b000010000: n14562 = n12527;
      9'b000001000: n14562 = n13409;
      9'b000000100: n14562 = n13251;
      9'b000000010: n14562 = n13201;
      9'b000000001: n14562 = n12900;
      default: n14562 = 5'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14565 = 1'b0;
      9'b010000000: n14565 = 1'b0;
      9'b001000000: n14565 = n14405;
      9'b000100000: n14565 = n13839;
      9'b000010000: n14565 = 1'b0;
      9'b000001000: n14565 = 1'b0;
      9'b000000100: n14565 = 1'b0;
      9'b000000010: n14565 = n13204;
      9'b000000001: n14565 = n12903;
      default: n14565 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14568 = 1'b0;
      9'b010000000: n14568 = 1'b0;
      9'b001000000: n14568 = n14408;
      9'b000100000: n14568 = n13842;
      9'b000010000: n14568 = 1'b0;
      9'b000001000: n14568 = n13413;
      9'b000000100: n14568 = n13254;
      9'b000000010: n14568 = n13208;
      9'b000000001: n14568 = n12906;
      default: n14568 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14570 = n12530;
      9'b010000000: n14570 = n12530;
      9'b001000000: n14570 = n14410;
      9'b000100000: n14570 = n13844;
      9'b000010000: n14570 = n12530;
      9'b000001000: n14570 = n12530;
      9'b000000100: n14570 = n12530;
      9'b000000010: n14570 = n12530;
      9'b000000001: n14570 = n12530;
      default: n14570 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14573 = 5'b00000;
      9'b010000000: n14573 = 5'b00000;
      9'b001000000: n14573 = n14413;
      9'b000100000: n14573 = n13847;
      9'b000010000: n14573 = 5'b00000;
      9'b000001000: n14573 = 5'b00000;
      9'b000000100: n14573 = 5'b00000;
      9'b000000010: n14573 = n13211;
      9'b000000001: n14573 = n12909;
      default: n14573 = 5'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14576 = 5'b00000;
      9'b010000000: n14576 = 5'b00000;
      9'b001000000: n14576 = n14416;
      9'b000100000: n14576 = n13850;
      9'b000010000: n14576 = 5'b00000;
      9'b000001000: n14576 = n13416;
      9'b000000100: n14576 = n13256;
      9'b000000010: n14576 = n13214;
      9'b000000001: n14576 = n12912;
      default: n14576 = 5'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14578 = n12554;
      9'b010000000: n14578 = n12554;
      9'b001000000: n14578 = n14419;
      9'b000100000: n14578 = n13853;
      9'b000010000: n14578 = n12554;
      9'b000001000: n14578 = n13420;
      9'b000000100: n14578 = n13258;
      9'b000000010: n14578 = n13217;
      9'b000000001: n14578 = n12915;
      default: n14578 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14580 = executebus;
      9'b010000000: n14580 = executebus;
      9'b001000000: n14580 = n14421;
      9'b000100000: n14580 = n13855;
      9'b000010000: n14580 = executebus;
      9'b000001000: n14580 = executebus;
      9'b000000100: n14580 = executebus;
      9'b000000010: n14580 = executebus;
      9'b000000001: n14580 = executebus;
      default: n14580 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14582 = n14519;
      9'b010000000: n14582 = n14492;
      9'b001000000: n14582 = n14423;
      9'b000100000: n14582 = n13857;
      9'b000010000: n14582 = n13443;
      9'b000001000: n14582 = n12555;
      9'b000000100: n14582 = n13259;
      9'b000000010: n14582 = n13219;
      9'b000000001: n14582 = n12917;
      default: n14582 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14584 = n14521;
      9'b010000000: n14584 = n14494;
      9'b001000000: n14584 = n14425;
      9'b000100000: n14584 = n13859;
      9'b000010000: n14584 = n13444;
      9'b000001000: n14584 = n12557;
      9'b000000100: n14584 = n13260;
      9'b000000010: n14584 = n13221;
      9'b000000001: n14584 = n12919;
      default: n14584 = 4'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14586 = n14523;
      9'b010000000: n14586 = n14496;
      9'b001000000: n14586 = n14428;
      9'b000100000: n14586 = n13862;
      9'b000010000: n14586 = n13446;
      9'b000001000: n14586 = n12560;
      9'b000000100: n14586 = n13262;
      9'b000000010: n14586 = n13225;
      9'b000000001: n14586 = n12921;
      default: n14586 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14589 = 1'b0;
      9'b010000000: n14589 = 1'b0;
      9'b001000000: n14589 = 1'b0;
      9'b000100000: n14589 = 1'b0;
      9'b000010000: n14589 = 1'b0;
      9'b000001000: n14589 = n13424;
      9'b000000100: n14589 = 1'b0;
      9'b000000010: n14589 = 1'b0;
      9'b000000001: n14589 = 1'b0;
      default: n14589 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14593 = 1'b0;
      9'b010000000: n14593 = 1'b0;
      9'b001000000: n14593 = n14431;
      9'b000100000: n14593 = 1'b0;
      9'b000010000: n14593 = 1'b0;
      9'b000001000: n14593 = 1'b0;
      9'b000000100: n14593 = 1'b0;
      9'b000000010: n14593 = 1'b0;
      9'b000000001: n14593 = 1'b0;
      default: n14593 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14596 = n12563;
      9'b010000000: n14596 = n14480;
      9'b001000000: n14596 = n14433;
      9'b000100000: n14596 = n12563;
      9'b000010000: n14596 = n12563;
      9'b000001000: n14596 = n13426;
      9'b000000100: n14596 = n12563;
      9'b000000010: n14596 = n12563;
      9'b000000001: n14596 = n12923;
      default: n14596 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14598 = n12567;
      9'b010000000: n14598 = n14499;
      9'b001000000: n14598 = n14436;
      9'b000100000: n14598 = n12567;
      9'b000010000: n14598 = n12567;
      9'b000001000: n14598 = n12567;
      9'b000000100: n14598 = n12567;
      9'b000000010: n14598 = n12567;
      9'b000000001: n14598 = n12926;
      default: n14598 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14601 = 1'b0;
      9'b010000000: n14601 = n14502;
      9'b001000000: n14601 = 1'b0;
      9'b000100000: n14601 = 1'b0;
      9'b000010000: n14601 = 1'b0;
      9'b000001000: n14601 = 1'b0;
      9'b000000100: n14601 = 1'b0;
      9'b000000010: n14601 = 1'b0;
      9'b000000001: n14601 = 1'b0;
      default: n14601 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14604 = alu_stage;
      9'b010000000: n14604 = alu_stage;
      9'b001000000: n14604 = alu_stage;
      9'b000100000: n14604 = alu_stage;
      9'b000010000: n14604 = alu_stage;
      9'b000001000: n14604 = alu_stage;
      9'b000000100: n14604 = alu_stage;
      9'b000000010: n14604 = alu_stage;
      9'b000000001: n14604 = n12931;
      default: n14604 = 3'bX;
    endcase
  assign n14605 = alu_op1[0]; // extract
  always @*
    case (n14526)
      9'b100000000: n14607 = n14605;
      9'b010000000: n14607 = n14605;
      9'b001000000: n14607 = n14605;
      9'b000100000: n14607 = n14605;
      9'b000010000: n14607 = n14605;
      9'b000001000: n14607 = n14605;
      9'b000000100: n14607 = n14605;
      9'b000000010: n14607 = n14605;
      9'b000000001: n14607 = n12936;
      default: n14607 = 1'bX;
    endcase
  assign n14608 = alu_op1[1]; // extract
  always @*
    case (n14526)
      9'b100000000: n14610 = n14608;
      9'b010000000: n14610 = n14608;
      9'b001000000: n14610 = n14608;
      9'b000100000: n14610 = n14608;
      9'b000010000: n14610 = n14608;
      9'b000001000: n14610 = n14608;
      9'b000000100: n14610 = n14608;
      9'b000000010: n14610 = n14608;
      9'b000000001: n14610 = n12941;
      default: n14610 = 1'bX;
    endcase
  assign n14611 = alu_op1[31:2]; // extract
  always @*
    case (n14526)
      9'b100000000: n14613 = n14611;
      9'b010000000: n14613 = n14611;
      9'b001000000: n14613 = n14611;
      9'b000100000: n14613 = n14611;
      9'b000010000: n14613 = n14611;
      9'b000001000: n14613 = n14611;
      9'b000000100: n14613 = n14611;
      9'b000000010: n14613 = n14611;
      9'b000000001: n14613 = n12946;
      default: n14613 = 30'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14615 = alu_op2;
      9'b010000000: n14615 = alu_op2;
      9'b001000000: n14615 = alu_op2;
      9'b000100000: n14615 = alu_op2;
      9'b000010000: n14615 = alu_op2;
      9'b000001000: n14615 = alu_op2;
      9'b000000100: n14615 = alu_op2;
      9'b000000010: n14615 = alu_op2;
      9'b000000001: n14615 = n12948;
      default: n14615 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14617 = alu_result;
      9'b010000000: n14617 = alu_result;
      9'b001000000: n14617 = alu_result;
      9'b000100000: n14617 = alu_result;
      9'b000010000: n14617 = alu_result;
      9'b000001000: n14617 = alu_result;
      9'b000000100: n14617 = alu_result;
      9'b000000010: n14617 = alu_result;
      9'b000000001: n14617 = n12950;
      default: n14617 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14619 = alu_result_add;
      9'b010000000: n14619 = alu_result_add;
      9'b001000000: n14619 = alu_result_add;
      9'b000100000: n14619 = alu_result_add;
      9'b000010000: n14619 = alu_result_add;
      9'b000001000: n14619 = alu_result_add;
      9'b000000100: n14619 = alu_result_add;
      9'b000000010: n14619 = alu_result_add;
      9'b000000001: n14619 = n12952;
      default: n14619 = 33'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14621 = alu_shiftercarry;
      9'b010000000: n14621 = alu_shiftercarry;
      9'b001000000: n14621 = alu_shiftercarry;
      9'b000100000: n14621 = alu_shiftercarry;
      9'b000010000: n14621 = alu_shiftercarry;
      9'b000001000: n14621 = alu_shiftercarry;
      9'b000000100: n14621 = alu_shiftercarry;
      9'b000000010: n14621 = alu_shiftercarry;
      9'b000000001: n14621 = n12954;
      default: n14621 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14623 = mul_stage;
      9'b010000000: n14623 = mul_stage;
      9'b001000000: n14623 = mul_stage;
      9'b000100000: n14623 = mul_stage;
      9'b000010000: n14623 = mul_stage;
      9'b000001000: n14623 = mul_stage;
      9'b000000100: n14623 = mul_stage;
      9'b000000010: n14623 = n13229;
      9'b000000001: n14623 = mul_stage;
      default: n14623 = 3'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14625 = mul_op1;
      9'b010000000: n14625 = mul_op1;
      9'b001000000: n14625 = mul_op1;
      9'b000100000: n14625 = mul_op1;
      9'b000010000: n14625 = mul_op1;
      9'b000001000: n14625 = mul_op1;
      9'b000000100: n14625 = mul_op1;
      9'b000000010: n14625 = n13231;
      9'b000000001: n14625 = mul_op1;
      default: n14625 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14627 = mul_op2;
      9'b010000000: n14627 = mul_op2;
      9'b001000000: n14627 = mul_op2;
      9'b000100000: n14627 = mul_op2;
      9'b000010000: n14627 = mul_op2;
      9'b000001000: n14627 = mul_op2;
      9'b000000100: n14627 = mul_op2;
      9'b000000010: n14627 = n13233;
      9'b000000001: n14627 = mul_op2;
      default: n14627 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14629 = mul_opaddlow;
      9'b010000000: n14629 = mul_opaddlow;
      9'b001000000: n14629 = mul_opaddlow;
      9'b000100000: n14629 = mul_opaddlow;
      9'b000010000: n14629 = mul_opaddlow;
      9'b000001000: n14629 = mul_opaddlow;
      9'b000000100: n14629 = mul_opaddlow;
      9'b000000010: n14629 = n13235;
      9'b000000001: n14629 = mul_opaddlow;
      default: n14629 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14631 = mul_opaddhigh;
      9'b010000000: n14631 = mul_opaddhigh;
      9'b001000000: n14631 = mul_opaddhigh;
      9'b000100000: n14631 = mul_opaddhigh;
      9'b000010000: n14631 = mul_opaddhigh;
      9'b000001000: n14631 = mul_opaddhigh;
      9'b000000100: n14631 = mul_opaddhigh;
      9'b000000010: n14631 = n13237;
      9'b000000001: n14631 = mul_opaddhigh;
      default: n14631 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14633 = mul_result;
      9'b010000000: n14633 = mul_result;
      9'b001000000: n14633 = mul_result;
      9'b000100000: n14633 = mul_result;
      9'b000010000: n14633 = mul_result;
      9'b000001000: n14633 = mul_result;
      9'b000000100: n14633 = mul_result;
      9'b000000010: n14633 = n13239;
      9'b000000001: n14633 = mul_result;
      default: n14633 = 64'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14635 = mul_wait;
      9'b010000000: n14635 = mul_wait;
      9'b001000000: n14635 = mul_wait;
      9'b000100000: n14635 = mul_wait;
      9'b000010000: n14635 = mul_wait;
      9'b000001000: n14635 = mul_wait;
      9'b000000100: n14635 = mul_wait;
      9'b000000010: n14635 = n13241;
      9'b000000001: n14635 = mul_wait;
      default: n14635 = 2'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14638 = 1'b0;
      9'b010000000: n14638 = 1'b0;
      9'b001000000: n14638 = 1'b0;
      9'b000100000: n14638 = n13865;
      9'b000010000: n14638 = 1'b0;
      9'b000001000: n14638 = 1'b0;
      9'b000000100: n14638 = 1'b0;
      9'b000000010: n14638 = 1'b0;
      9'b000000001: n14638 = n12957;
      default: n14638 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14641 = shiftreg;
      9'b010000000: n14641 = shiftreg;
      9'b001000000: n14641 = shiftreg;
      9'b000100000: n14641 = n13867;
      9'b000010000: n14641 = shiftreg;
      9'b000001000: n14641 = shiftreg;
      9'b000000100: n14641 = shiftreg;
      9'b000000010: n14641 = shiftreg;
      9'b000000001: n14641 = n12959;
      default: n14641 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14643 = shiftbyreg;
      9'b010000000: n14643 = shiftbyreg;
      9'b001000000: n14643 = shiftbyreg;
      9'b000100000: n14643 = n13869;
      9'b000010000: n14643 = shiftbyreg;
      9'b000001000: n14643 = shiftbyreg;
      9'b000000100: n14643 = shiftbyreg;
      9'b000000010: n14643 = shiftbyreg;
      9'b000000001: n14643 = n12961;
      default: n14643 = 8'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14645 = shiftwait;
      9'b010000000: n14645 = shiftwait;
      9'b001000000: n14645 = shiftwait;
      9'b000100000: n14645 = n13871;
      9'b000010000: n14645 = shiftwait;
      9'b000001000: n14645 = shiftwait;
      9'b000000100: n14645 = shiftwait;
      9'b000000010: n14645 = shiftwait;
      9'b000000001: n14645 = n12963;
      default: n14645 = 2'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14647 = bus_execute_adr;
      9'b010000000: n14647 = bus_execute_adr;
      9'b001000000: n14647 = n14438;
      9'b000100000: n14647 = n13873;
      9'b000010000: n14647 = bus_execute_adr;
      9'b000001000: n14647 = bus_execute_adr;
      9'b000000100: n14647 = bus_execute_adr;
      9'b000000010: n14647 = bus_execute_adr;
      9'b000000001: n14647 = bus_execute_adr;
      default: n14647 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14649 = bus_execute_rnw;
      9'b010000000: n14649 = bus_execute_rnw;
      9'b001000000: n14649 = n14440;
      9'b000100000: n14649 = n13875;
      9'b000010000: n14649 = bus_execute_rnw;
      9'b000001000: n14649 = bus_execute_rnw;
      9'b000000100: n14649 = bus_execute_rnw;
      9'b000000010: n14649 = bus_execute_rnw;
      9'b000000001: n14649 = bus_execute_rnw;
      default: n14649 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14652 = 1'b0;
      9'b010000000: n14652 = 1'b0;
      9'b001000000: n14652 = n14443;
      9'b000100000: n14652 = n13878;
      9'b000010000: n14652 = 1'b0;
      9'b000001000: n14652 = 1'b0;
      9'b000000100: n14652 = 1'b0;
      9'b000000010: n14652 = 1'b0;
      9'b000000001: n14652 = 1'b0;
      default: n14652 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14655 = bus_execute_acc;
      9'b010000000: n14655 = bus_execute_acc;
      9'b001000000: n14655 = n14445;
      9'b000100000: n14655 = n13880;
      9'b000010000: n14655 = bus_execute_acc;
      9'b000001000: n14655 = bus_execute_acc;
      9'b000000100: n14655 = bus_execute_acc;
      9'b000000010: n14655 = bus_execute_acc;
      9'b000000001: n14655 = bus_execute_acc;
      default: n14655 = 2'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14657 = data_rw_stage;
      9'b010000000: n14657 = data_rw_stage;
      9'b001000000: n14657 = data_rw_stage;
      9'b000100000: n14657 = n13884;
      9'b000010000: n14657 = data_rw_stage;
      9'b000001000: n14657 = data_rw_stage;
      9'b000000100: n14657 = data_rw_stage;
      9'b000000010: n14657 = data_rw_stage;
      9'b000000001: n14657 = data_rw_stage;
      default: n14657 = 3'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14659 = busaddress;
      9'b010000000: n14659 = busaddress;
      9'b001000000: n14659 = n14447;
      9'b000100000: n14659 = n13886;
      9'b000010000: n14659 = busaddress;
      9'b000001000: n14659 = busaddress;
      9'b000000100: n14659 = busaddress;
      9'b000000010: n14659 = busaddress;
      9'b000000001: n14659 = busaddress;
      default: n14659 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14661 = busaddmod;
      9'b010000000: n14661 = busaddmod;
      9'b001000000: n14661 = busaddmod;
      9'b000100000: n14661 = n13888;
      9'b000010000: n14661 = busaddmod;
      9'b000001000: n14661 = busaddmod;
      9'b000000100: n14661 = busaddmod;
      9'b000000010: n14661 = busaddmod;
      9'b000000001: n14661 = busaddmod;
      default: n14661 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14663 = swap_write;
      9'b010000000: n14663 = swap_write;
      9'b001000000: n14663 = swap_write;
      9'b000100000: n14663 = n13890;
      9'b000010000: n14663 = swap_write;
      9'b000001000: n14663 = swap_write;
      9'b000000100: n14663 = swap_write;
      9'b000000010: n14663 = swap_write;
      9'b000000001: n14663 = swap_write;
      default: n14663 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14665 = first_mem_access;
      9'b010000000: n14665 = first_mem_access;
      9'b001000000: n14665 = n14449;
      9'b000100000: n14665 = first_mem_access;
      9'b000010000: n14665 = first_mem_access;
      9'b000001000: n14665 = first_mem_access;
      9'b000000100: n14665 = first_mem_access;
      9'b000000010: n14665 = first_mem_access;
      9'b000000001: n14665 = first_mem_access;
      default: n14665 = 1'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14667 = block_rw_stage;
      9'b010000000: n14667 = block_rw_stage;
      9'b001000000: n14667 = n14452;
      9'b000100000: n14667 = block_rw_stage;
      9'b000010000: n14667 = block_rw_stage;
      9'b000001000: n14667 = block_rw_stage;
      9'b000000100: n14667 = block_rw_stage;
      9'b000000010: n14667 = block_rw_stage;
      9'b000000001: n14667 = block_rw_stage;
      default: n14667 = 3'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14669 = block_regindex;
      9'b010000000: n14669 = block_regindex;
      9'b001000000: n14669 = n14454;
      9'b000100000: n14669 = block_regindex;
      9'b000010000: n14669 = block_regindex;
      9'b000001000: n14669 = block_regindex;
      9'b000000100: n14669 = block_regindex;
      9'b000000010: n14669 = block_regindex;
      9'b000000001: n14669 = block_regindex;
      default: n14669 = 4'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14671 = endaddress;
      9'b010000000: n14671 = endaddress;
      9'b001000000: n14671 = n14456;
      9'b000100000: n14671 = endaddress;
      9'b000010000: n14671 = endaddress;
      9'b000001000: n14671 = endaddress;
      9'b000000100: n14671 = endaddress;
      9'b000000010: n14671 = endaddress;
      9'b000000001: n14671 = endaddress;
      default: n14671 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14673 = endaddressrlist;
      9'b010000000: n14673 = endaddressrlist;
      9'b001000000: n14673 = n14458;
      9'b000100000: n14673 = endaddressrlist;
      9'b000010000: n14673 = endaddressrlist;
      9'b000001000: n14673 = endaddressrlist;
      9'b000000100: n14673 = endaddressrlist;
      9'b000000010: n14673 = endaddressrlist;
      9'b000000001: n14673 = endaddressrlist;
      default: n14673 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14675 = block_writevalue;
      9'b010000000: n14675 = block_writevalue;
      9'b001000000: n14675 = n14460;
      9'b000100000: n14675 = block_writevalue;
      9'b000010000: n14675 = block_writevalue;
      9'b000001000: n14675 = block_writevalue;
      9'b000000100: n14675 = block_writevalue;
      9'b000000010: n14675 = block_writevalue;
      9'b000000001: n14675 = block_writevalue;
      default: n14675 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14677 = block_reglist;
      9'b010000000: n14677 = block_reglist;
      9'b001000000: n14677 = n14462;
      9'b000100000: n14677 = block_reglist;
      9'b000010000: n14677 = block_reglist;
      9'b000001000: n14677 = block_reglist;
      9'b000000100: n14677 = block_reglist;
      9'b000000010: n14677 = block_reglist;
      9'b000000001: n14677 = block_reglist;
      default: n14677 = 16'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14679 = block_switch_pc;
      9'b010000000: n14679 = block_switch_pc;
      9'b001000000: n14679 = n14464;
      9'b000100000: n14679 = block_switch_pc;
      9'b000010000: n14679 = block_switch_pc;
      9'b000001000: n14679 = block_switch_pc;
      9'b000000100: n14679 = block_switch_pc;
      9'b000000010: n14679 = block_switch_pc;
      9'b000000001: n14679 = block_switch_pc;
      default: n14679 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14681 = msr_stage;
      9'b010000000: n14681 = msr_stage;
      9'b001000000: n14681 = msr_stage;
      9'b000100000: n14681 = msr_stage;
      9'b000010000: n14681 = msr_stage;
      9'b000001000: n14681 = n13430;
      9'b000000100: n14681 = msr_stage;
      9'b000000010: n14681 = msr_stage;
      9'b000000001: n14681 = msr_stage;
      default: n14681 = 2'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14683 = msr_value;
      9'b010000000: n14683 = msr_value;
      9'b001000000: n14683 = msr_value;
      9'b000100000: n14683 = msr_value;
      9'b000010000: n14683 = msr_value;
      9'b000001000: n14683 = n13432;
      9'b000000100: n14683 = msr_value;
      9'b000000010: n14683 = msr_value;
      9'b000000001: n14683 = msr_value;
      default: n14683 = 32'bX;
    endcase
  always @*
    case (n14526)
      9'b100000000: n14685 = msr_writebackvalue;
      9'b010000000: n14685 = msr_writebackvalue;
      9'b001000000: n14685 = msr_writebackvalue;
      9'b000100000: n14685 = msr_writebackvalue;
      9'b000010000: n14685 = msr_writebackvalue;
      9'b000001000: n14685 = n13434;
      9'b000000100: n14685 = msr_writebackvalue;
      9'b000000010: n14685 = msr_writebackvalue;
      9'b000000001: n14685 = msr_writebackvalue;
      default: n14685 = 32'bX;
    endcase
  assign n14696 = gb_on ? n14528 : n15160;
  assign n14697 = gb_on ? n14531 : n15161;
  assign n14698 = gb_on ? n14534 : thumbmode;
  assign n14699 = gb_on ? n14536 : irq_disable;
  assign n14700 = gb_on ? n14538 : fiq_disable;
  assign n14701 = gb_on ? n14540 : flag_zero;
  assign n14702 = gb_on ? n14542 : flag_carry;
  assign n14703 = gb_on ? n14544 : flag_negative;
  assign n14704 = gb_on ? n14546 : flag_v_overflow;
  assign n14705 = gb_on ? n14548 : cpu_mode;
  assign n14706 = gb_on ? n14550 : cpu_mode_old;
  assign n14707 = gb_on ? n14552 : jump;
  assign n14708 = gb_on ? n14554 : new_pc;
  assign n14709 = gb_on ? n14556 : branchnext;
  assign n14710 = gb_on ? n14559 : blockr15jump;
  assign n14712 = gb_on ? n14562 : 5'b00000;
  assign n14714 = gb_on ? n14565 : 1'b0;
  assign n14716 = gb_on ? n14568 : 1'b0;
  assign n14718 = gb_on ? n14570 : 1'b0;
  assign n14720 = gb_on ? n14573 : 5'b00000;
  assign n14722 = gb_on ? n14576 : 5'b00000;
  assign n14723 = gb_on ? n14578 : calc_done;
  assign n14724 = gb_on ? n14580 : executebus;
  assign n14725 = gb_on ? n14582 : calc_result;
  assign n14726 = gb_on ? n14584 : writeback_reg;
  assign n14727 = gb_on ? n14586 : execute_writeback_calc;
  assign n14728 = gb_on ? n14589 : execute_writeback_r17;
  assign n14729 = gb_on ? n14593 : execute_writeback_userreg;
  assign n14730 = gb_on ? n14596 : execute_switchregs;
  assign n14731 = gb_on ? n14598 : execute_savestate;
  assign n14732 = gb_on ? n14601 : execute_swi;
  assign n14733 = gb_on ? n12571 : execute_irp;
  assign n14734 = gb_on ? n14604 : alu_stage;
  assign n14735 = {n14613, n14610, n14607};
  assign n14736 = gb_on ? n14735 : alu_op1;
  assign n14737 = gb_on ? n14615 : alu_op2;
  assign n14738 = gb_on ? n14617 : alu_result;
  assign n14739 = gb_on ? n14619 : alu_result_add;
  assign n14740 = gb_on ? n14621 : alu_shiftercarry;
  assign n14741 = gb_on ? n14623 : mul_stage;
  assign n14742 = gb_on ? n14625 : mul_op1;
  assign n14743 = gb_on ? n14627 : mul_op2;
  assign n14744 = gb_on ? n14629 : mul_opaddlow;
  assign n14745 = gb_on ? n14631 : mul_opaddhigh;
  assign n14746 = gb_on ? n14633 : mul_result;
  assign n14747 = gb_on ? n14635 : mul_wait;
  assign n14748 = gb_on ? n14638 : shifter_start;
  assign n14749 = gb_on ? n14641 : shiftreg;
  assign n14750 = gb_on ? n14643 : shiftbyreg;
  assign n14751 = gb_on ? n14645 : shiftwait;
  assign n14752 = gb_on ? n14647 : bus_execute_adr;
  assign n14753 = gb_on ? n14649 : bus_execute_rnw;
  assign n14754 = gb_on ? n14652 : bus_execute_ena;
  assign n14755 = gb_on ? n14655 : bus_execute_acc;
  assign n14756 = gb_on ? n14657 : data_rw_stage;
  assign n14757 = gb_on ? n14659 : busaddress;
  assign n14758 = gb_on ? n14661 : busaddmod;
  assign n14759 = gb_on ? n14663 : swap_write;
  assign n14760 = gb_on ? n14665 : first_mem_access;
  assign n14761 = gb_on ? n14667 : block_rw_stage;
  assign n14762 = gb_on ? n14669 : block_regindex;
  assign n14763 = gb_on ? n14671 : endaddress;
  assign n14764 = gb_on ? n14673 : endaddressrlist;
  assign n14765 = gb_on ? n14675 : block_writevalue;
  assign n14766 = gb_on ? n14677 : block_reglist;
  assign n14767 = gb_on ? n14679 : block_switch_pc;
  assign n14768 = gb_on ? n14681 : msr_stage;
  assign n14769 = gb_on ? n14683 : msr_value;
  assign n14770 = gb_on ? n14685 : msr_writebackvalue;
  assign n14775 = reset ? n15160 : n14696;
  assign n14776 = reset ? n15161 : n14697;
  assign n14777 = reset ? savestate_thumbmode : n14698;
  assign n14778 = reset ? savestate_irq_disable : n14699;
  assign n14779 = reset ? savestate_fiq_disable : n14700;
  assign n14780 = reset ? savestate_flag_zero : n14701;
  assign n14781 = reset ? savestate_flag_carry : n14702;
  assign n14782 = reset ? savestate_flag_negative : n14703;
  assign n14783 = reset ? savestate_flag_v_overflow : n14704;
  assign n14784 = reset ? savestate_cpu_mode : n14705;
  assign n14785 = reset ? cpu_mode_old : n14706;
  assign n14786 = reset ? jump : n14707;
  assign n14787 = reset ? new_pc : n14708;
  assign n14788 = reset ? branchnext : n14709;
  assign n14789 = reset ? blockr15jump : n14710;
  assign n14791 = reset ? 5'b00000 : n14712;
  assign n14794 = reset ? 1'b0 : n14714;
  assign n14797 = reset ? 1'b0 : n14716;
  assign n14800 = reset ? 1'b0 : n14718;
  assign n14803 = reset ? 5'b00000 : n14720;
  assign n14806 = reset ? 5'b00000 : n14722;
  assign n14808 = reset ? calc_done : n14723;
  assign n14810 = reset ? 1'b0 : n14724;
  assign n14811 = reset ? calc_result : n14725;
  assign n14812 = reset ? writeback_reg : n14726;
  assign n14813 = reset ? execute_writeback_calc : n14727;
  assign n14814 = reset ? execute_writeback_r17 : n14728;
  assign n14815 = reset ? execute_writeback_userreg : n14729;
  assign n14816 = reset ? execute_switchregs : n14730;
  assign n14817 = reset ? execute_savestate : n14731;
  assign n14818 = reset ? execute_swi : n14732;
  assign n14819 = reset ? execute_irp : n14733;
  assign n14820 = reset ? alu_stage : n14734;
  assign n14821 = reset ? alu_op1 : n14736;
  assign n14822 = reset ? alu_op2 : n14737;
  assign n14823 = reset ? alu_result : n14738;
  assign n14824 = reset ? alu_result_add : n14739;
  assign n14825 = reset ? alu_shiftercarry : n14740;
  assign n14826 = reset ? mul_stage : n14741;
  assign n14827 = reset ? mul_op1 : n14742;
  assign n14828 = reset ? mul_op2 : n14743;
  assign n14829 = reset ? mul_opaddlow : n14744;
  assign n14830 = reset ? mul_opaddhigh : n14745;
  assign n14831 = reset ? mul_result : n14746;
  assign n14832 = reset ? mul_wait : n14747;
  assign n14833 = reset ? shifter_start : n14748;
  assign n14834 = reset ? shiftreg : n14749;
  assign n14835 = reset ? shiftbyreg : n14750;
  assign n14836 = reset ? shiftwait : n14751;
  assign n14837 = reset ? bus_execute_adr : n14752;
  assign n14838 = reset ? bus_execute_rnw : n14753;
  assign n14839 = reset ? bus_execute_ena : n14754;
  assign n14840 = reset ? bus_execute_acc : n14755;
  assign n14841 = reset ? data_rw_stage : n14756;
  assign n14842 = reset ? busaddress : n14757;
  assign n14843 = reset ? busaddmod : n14758;
  assign n14844 = reset ? swap_write : n14759;
  assign n14845 = reset ? first_mem_access : n14760;
  assign n14846 = reset ? block_rw_stage : n14761;
  assign n14847 = reset ? block_regindex : n14762;
  assign n14848 = reset ? endaddress : n14763;
  assign n14849 = reset ? endaddressrlist : n14764;
  assign n14850 = reset ? block_writevalue : n14765;
  assign n14851 = reset ? block_reglist : n14766;
  assign n14852 = reset ? block_switch_pc : n14767;
  assign n14853 = reset ? msr_stage : n14768;
  assign n14854 = reset ? msr_value : n14769;
  assign n14855 = reset ? msr_writebackvalue : n14770;
  assign n14934 = execute_shiftsettings[0]; // extract
  assign n14935 = ~n14934;
  assign n14936 = execute_shiftsettings[7:3]; // extract
  assign n14938 = {3'b0, n14936};  // uext
  assign n14939 = execute_shiftsettings[2:1]; // extract
  assign n14941 = n14939 == 2'b01;
  assign n14942 = execute_shiftsettings[2:1]; // extract
  assign n14944 = n14942 == 2'b10;
  assign n14945 = n14941 | n14944;
  assign n14946 = execute_shiftsettings[7:3]; // extract
  assign n14948 = n14946 == 5'b00000;
  assign n14949 = n14948 & n14945;
  assign n14951 = n14949 ? 8'b00100000 : n14938;
  assign n14952 = execute_shiftsettings[2:1]; // extract
  assign n14954 = n14952 == 2'b11;
  assign n14955 = execute_shiftsettings[7:3]; // extract
  assign n14957 = n14955 == 5'b00000;
  assign n14958 = n14957 & n14954;
  assign n14961 = n14958 ? 1'b1 : 1'b0;
  assign n14963 = execute_rm_op2 == 4'b1111;
  assign n14965 = shiftreg + 32'b00000000000000000000000000000100;
  assign n14966 = n14963 ? n14965 : shiftreg;
  assign n14967 = execute_shiftsettings[2:1]; // extract
  assign n14969 = n14967 == 2'b11;
  assign n14971 = $unsigned(shiftbyreg) > $unsigned(8'b00100000);
  assign n14972 = n14971 & n14969;
  assign n14973 = shiftbyreg[4:0]; // extract
  assign n14975 = {3'b0, n14973};  // uext
  assign n14977 = n14972 ? n14975 : shiftbyreg;
  assign n14978 = n14935 ? n14951 : n14977;
  assign n14979 = n14935 ? shiftreg : n14966;
  assign n14981 = n14935 ? n14961 : 1'b0;
  assign n14986 = {24'b0, shiftamount};  // uext
  assign n14988 = $signed(n14986) >= $signed(32'b00000000000000000000000000100000);
  assign n14989 = {24'b0, shiftamount};  // uext
  assign n14991 = n14989 == 32'b00000000000000000000000000100000;
  assign n14992 = shiftervalue[0]; // extract
  assign n14994 = n14991 ? n14992 : 1'b0;
  assign n14995 = {24'b0, shiftamount};  // uext
  assign n14997 = $signed(n14995) > $signed(32'b00000000000000000000000000000000);
  assign n14998 = {24'b0, shiftamount};  // uext
  assign n15000 = 32'b00000000000000000000000000100000 - n14998;
  assign n15001 = n15000[4:0];  // trunc
  assign n15004 = {24'b0, shiftamount};  // uext
  assign n15005 = shiftervalue << n15004;
  assign n15006 = n14997 ? n15596 : flag_carry;
  assign n15007 = n14997 ? n15005 : shiftervalue;
  assign n15008 = n14988 ? n14994 : n15006;
  assign n15010 = n14988 ? 32'b00000000000000000000000000000000 : n15007;
  assign n15011 = {24'b0, shiftamount};  // uext
  assign n15013 = $signed(n15011) >= $signed(32'b00000000000000000000000000100000);
  assign n15014 = {24'b0, shiftamount};  // uext
  assign n15016 = n15014 == 32'b00000000000000000000000000100000;
  assign n15017 = shiftervalue[31]; // extract
  assign n15019 = n15016 ? n15017 : 1'b0;
  assign n15020 = {24'b0, shiftamount};  // uext
  assign n15022 = $signed(n15020) > $signed(32'b00000000000000000000000000000000);
  assign n15023 = {24'b0, shiftamount};  // uext
  assign n15025 = n15023 - 32'b00000000000000000000000000000001;
  assign n15026 = n15025[4:0];  // trunc
  assign n15029 = {24'b0, shiftamount};  // uext
  assign n15030 = shiftervalue >> n15029;
  assign n15031 = n15022 ? n15597 : flag_carry;
  assign n15032 = n15022 ? n15030 : shiftervalue;
  assign n15033 = n15013 ? n15019 : n15031;
  assign n15035 = n15013 ? 32'b00000000000000000000000000000000 : n15032;
  assign n15036 = {24'b0, shiftamount};  // uext
  assign n15038 = $signed(n15036) >= $signed(32'b00000000000000000000000000100000);
  assign n15039 = shiftervalue[31]; // extract
  assign n15041 = $signed(shiftervalue) >>> 31'b0000000000000000000000000011111;
  assign n15042 = {24'b0, shiftamount};  // uext
  assign n15044 = $signed(n15042) > $signed(32'b00000000000000000000000000000000);
  assign n15045 = {24'b0, shiftamount};  // uext
  assign n15047 = n15045 - 32'b00000000000000000000000000000001;
  assign n15048 = n15047[4:0];  // trunc
  assign n15051 = {23'b0, shiftamount};  // uext
  assign n15052 = $signed(shiftervalue) >>> n15051;
  assign n15053 = n15044 ? n15598 : flag_carry;
  assign n15054 = n15044 ? n15052 : shiftervalue;
  assign n15055 = n15038 ? n15039 : n15053;
  assign n15056 = n15038 ? n15041 : n15054;
  assign n15057 = {24'b0, shiftamount};  // uext
  assign n15059 = $signed(n15057) >= $signed(32'b00000000000000000000000000100000);
  assign n15060 = shiftervalue[31]; // extract
  assign n15061 = {24'b0, shiftamount};  // uext
  assign n15063 = $signed(n15061) > $signed(32'b00000000000000000000000000000000);
  assign n15064 = {24'b0, shiftamount};  // uext
  assign n15066 = n15064 - 32'b00000000000000000000000000000001;
  assign n15067 = n15066[4:0];  // trunc
  assign n15071 = shiftamount[4:0];  // trunc
  assign n15073 = n15063 ? n15599 : flag_carry;
  assign n15074 = n15063 ? n15604 : shiftervalue;
  assign n15075 = n15059 ? n15060 : n15073;
  assign n15076 = n15059 ? shiftervalue : n15074;
  assign n15077 = shiftervalue[0]; // extract
  assign n15078 = shiftervalue[31:1]; // extract
  assign n15079 = {flag_carry, n15078};
  assign n15080 = execute_shiftsettings[2:1]; // extract
  assign n15082 = n15080 == 2'b00;
  assign n15084 = n15080 == 2'b01;
  assign n15086 = n15080 == 2'b10;
  assign n15088 = n15080 == 2'b11;
  assign n15089 = {n15088, n15086, n15084, n15082};
  always @*
    case (n15089)
      4'b1000: n15090 = shiftresult_ror;
      4'b0100: n15090 = shiftresult_ars;
      4'b0010: n15090 = shiftresult_rsl;
      4'b0001: n15090 = shiftresult_lsl;
      default: n15090 = shiftresult;
    endcase
  always @*
    case (n15089)
      4'b1000: n15091 = shiftercarry_ror;
      4'b0100: n15091 = shiftercarry_ars;
      4'b0010: n15091 = shiftercarry_rsl;
      4'b0001: n15091 = shiftercarry_lsl;
      default: n15091 = shiftercarry;
    endcase
  assign n15092 = shift_rrx ? shiftresult_rrx : n15090;
  assign n15093 = shift_rrx ? shiftercarry_rrx : n15091;
  assign n15111 = {esc_gsavestate_regs_n1_isavestate_regs_dout , esc_gsavestate_regs_n2_isavestate_regs_dout , esc_gsavestate_regs_n3_isavestate_regs_dout , esc_gsavestate_regs_n4_isavestate_regs_dout , esc_gsavestate_regs_n5_isavestate_regs_dout , esc_gsavestate_regs_n6_isavestate_regs_dout , esc_gsavestate_regs_n7_isavestate_regs_dout , esc_gsavestate_regs_n8_isavestate_regs_dout , esc_gsavestate_regs_n9_isavestate_regs_dout , esc_gsavestate_regs_n10_isavestate_regs_dout , esc_gsavestate_regs_n11_isavestate_regs_dout , esc_gsavestate_regs_n12_isavestate_regs_dout , esc_gsavestate_regs_n13_isavestate_regs_dout , esc_gsavestate_regs_n14_isavestate_regs_dout , esc_gsavestate_regs_n15_isavestate_regs_dout , esc_gsavestate_regs_n16_isavestate_regs_dout , esc_gsavestate_regs_n17_isavestate_regs_dout , esc_gsavestate_regs_n18_isavestate_regs_dout };
  assign n15112 = {fiq_disable, irq_disable, cpu_mode, thumbmode, flag_v_overflow, flag_negative, flag_carry, flag_zero, halt};
  assign n15113 = n8822 | n8825;
  assign n15114 = n15113 | n8829;
  assign n15115 = n15114 | n8833;
  assign n15116 = n15115 | n8837;
  assign n15117 = n15116 | n8841;
  assign n15118 = n15117 | n8845;
  assign n15119 = n15118 | n8849;
  assign n15120 = n15119 | n8853;
  assign n15121 = n15120 | n8857;
  assign n15122 = n15121 | n8861;
  assign n15123 = n15122 | n8865;
  assign n15124 = n15123 | n8869;
  assign n15125 = n15124 | n8873;
  assign n15126 = n15125 | n8877;
  assign n15127 = n15126 | n8881;
  assign n15128 = n15127 | n8885;
  assign n15129 = n15128 | n8889;
  assign n15130 = n15129 | n8893;
  assign n15131 = n15130 | n8897;
  assign n15132 = n15131 | n8900;
  assign n15133 = n15132 | n8903;
  assign n15134 = n15133 | n8906;
  assign n15135 = n15134 | n8909;
  assign n15136 = n15135 | n8912;
  assign n15137 = n15136 | n8915;
  assign n15138 = n15137 | n8918;
  assign n15139 = n15138 | n8921;
  assign n15140 = n15139 | n8924;
  assign n15141 = n15140 | n8927;
  assign n15142 = n15141 | n8930;
  assign n15143 = n15142 | n8933;
  assign n15144 = n15143 | n8936;
  assign n15145 = n15144 | n8939;
  assign n15146 = n15145 | n8942;
  assign n15147 = n15146 | n8945;
  assign n15148 = n15147 | n8948;
  assign n15149 = n15148 | n8951;
  assign n15150 = n15149 | n8954;
  assign n15151 = n15150 | n8957;
  assign n15152 = n15151 | n8960;
  assign n15153 = n15152 | n8963;
  assign n15154 = n15153 | n8966;
  assign n15155 = n15154 | n8969;
  assign n15156 = n15155 | n8972;
  assign n15157 = n15156 | n8975;
  assign n15158 = n15157 | n8978;
  assign n15159 = {20'b00000000000000000000, fiq_disable, irq_disable, cpu_mode, thumbmode, flag_v_overflow, flag_negative, flag_carry, flag_zero, halt};
  always @(posedge clk100)
    n15160 <= n14775;
  always @(posedge clk100)
    n15161 <= n14776;
  initial
    n15161 = 2'b00;
  always @(posedge clk100)
    n15162 <= n10178;
  initial
    n15162 = 1'b0;
  always @(posedge clk100)
    n15163 <= n9039;
  always @(posedge clk100)
    n15164 <= n10180;
  always @(posedge clk100)
    n15165 <= n10181;
  initial
    n15165 = 8'b00000000;
  always @(posedge clk100)
    n15166 <= n10183;
  initial
    n15166 = 1'b0;
  always @(posedge clk100)
    n15167 <= n14777;
  initial
    n15167 = 1'b0;
  always @(posedge clk100)
    n15168 <= n10185;
  initial
    n15168 = 1'b0;
  always @(posedge clk100)
    n15169 <= n14778;
  initial
    n15169 = 1'b1;
  always @(posedge clk100)
    n15170 <= n14779;
  initial
    n15170 = 1'b1;
  always @(posedge clk100)
    n15171 <= n14780;
  initial
    n15171 = 1'b0;
  always @(posedge clk100)
    n15172 <= n14781;
  initial
    n15172 = 1'b0;
  always @(posedge clk100)
    n15173 <= n14782;
  initial
    n15173 = 1'b0;
  always @(posedge clk100)
    n15174 <= n14783;
  initial
    n15174 = 1'b0;
  always @(posedge clk100)
    n15175 <= n14784;
  initial
    n15175 = 4'b0011;
  always @(posedge clk100)
    n15176 <= n14785;
  initial
    n15176 = 4'b0000;
  always @(posedge clk100)
    n15177 <= n10187;
  initial
    n15177 = 576'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  always @(posedge clk100)
    n15178 <= n10188;
  always @(posedge clk100)
    n15179 <= n10189;
  always @(posedge clk100)
    n15180 <= n10190;
  initial
    n15180 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15181 <= n10191;
  initial
    n15181 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15182 <= n10192;
  initial
    n15182 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15183 <= n10193;
  initial
    n15183 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15184 <= n10194;
  initial
    n15184 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15185 <= n10195;
  initial
    n15185 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15186 <= n10196;
  initial
    n15186 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15187 <= n10197;
  initial
    n15187 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15188 <= n10198;
  initial
    n15188 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15189 <= n10199;
  initial
    n15189 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15190 <= n10200;
  initial
    n15190 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15191 <= n10201;
  initial
    n15191 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15192 <= n10202;
  initial
    n15192 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15193 <= n10203;
  initial
    n15193 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15194 <= n10204;
  initial
    n15194 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15195 <= n10205;
  initial
    n15195 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15196 <= n10206;
  initial
    n15196 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15197 <= n10207;
  initial
    n15197 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15198 <= n10208;
  initial
    n15198 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15199 <= n10209;
  initial
    n15199 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15200 <= n10210;
  initial
    n15200 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15201 <= n10211;
  initial
    n15201 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15202 <= n10212;
  initial
    n15202 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15203 <= n10213;
  initial
    n15203 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15204 <= n10214;
  initial
    n15204 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15205 <= n10215;
  initial
    n15205 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15206 <= n10216;
  initial
    n15206 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15207 <= n10217;
  initial
    n15207 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15208 <= n14786;
  initial
    n15208 = 1'b0;
  always @(posedge clk100)
    n15209 <= n14787;
  initial
    n15209 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15210 <= n14788;
  initial
    n15210 = 1'b0;
  always @(posedge clk100)
    n15211 <= n14789;
  initial
    n15211 = 1'b0;
  always @(posedge clk100)
    n15212 <= n10218;
  initial
    n15212 = 4'b0000;
  always @(posedge clk100)
    n15213 <= n10219;
  initial
    n15213 = 8'b00000000;
  always @(posedge clk100)
    n15214 <= n14791;
  initial
    n15214 = 5'b00000;
  always @(posedge clk100)
    n15215 <= n10220;
  initial
    n15215 = 5'b00000;
  always @(posedge clk100)
    n15216 <= n10221;
  initial
    n15216 = 5'b00000;
  always @(posedge clk100)
    n15217 <= n12360;
  initial
    n15217 = 80'b00000000000001000000000000000000000000000010000100001000010000100001000010000000;
  always @(posedge clk100)
    n15218 <= n12362;
  initial
    n15218 = 80'b00000000000010100000000000000100001000000011100111010010100101101011010010000000;
  always @(posedge clk100)
    n15219 <= n12364;
  initial
    n15219 = 80'b00000000000001000000000000000000000000000001000010001000010001000010000010000000;
  always @(posedge clk100)
    n15220 <= n12366;
  initial
    n15220 = 80'b00000000000010100000000000000100001000000010100101010010100110001100010010000000;
  always @(posedge clk100)
    n15221 <= wait_cnt_update;
  initial
    n15221 = 1'b0;
  always @(posedge clk100)
    n15222 <= n12319;
  initial
    n15222 = 1'b0;
  always @(posedge clk100)
    n15223 <= n14794;
  initial
    n15223 = 1'b0;
  always @(posedge clk100)
    n15224 <= n14797;
  initial
    n15224 = 1'b0;
  always @(posedge clk100)
    n15225 <= n14800;
  initial
    n15225 = 1'b0;
  always @(posedge clk100)
    n15226 <= n12359;
  always @(posedge clk100)
    n15227 <= n12329;
  always @(posedge clk100)
    n15228 <= n14803;
  always @(posedge clk100)
    n15229 <= n14806;
  always @(posedge clk100)
    n15230 <= n10223;
  initial
    n15230 = 1'b0;
  always @(posedge clk100)
    n15231 <= n10225;
  initial
    n15231 = 1'b0;
  always @(posedge clk100)
    n15232 <= n10227;
  initial
    n15232 = 1'b0;
  always @(posedge clk100)
    n15233 <= n10229;
  initial
    n15233 = 1'b0;
  always @(posedge clk100)
    n15234 <= n10230;
  initial
    n15234 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15235 <= n10232;
  initial
    n15235 = 1'b0;
  always @(posedge clk100)
    n15236 <= n10233;
  initial
    n15236 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15237 <= n10234;
  initial
    n15237 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15238 <= n11406;
  always @(posedge clk100)
    n15239 <= n10236;
  always @(posedge clk100)
    n15240 <= n10238;
  initial
    n15240 = 1'b0;
  always @(posedge clk100)
    n15241 <= n14808;
  initial
    n15241 = 1'b0;
  always @(posedge clk100)
    n15242 <= n14810;
  initial
    n15242 = 1'b0;
  always @(posedge clk100)
    n15243 <= n10240;
  initial
    n15243 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15244 <= n10241;
  initial
    n15244 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15245 <= n10242;
  initial
    n15245 = 3'b000;
  always @(posedge clk100)
    n15246 <= n10243;
  initial
    n15246 = 1'b0;
  always @(posedge clk100)
    n15247 <= n10244;
  always @(posedge clk100)
    n15248 <= n10245;
  initial
    n15248 = 1'b0;
  always @(posedge clk100)
    n15249 <= n14811;
  always @(posedge clk100)
    n15250 <= n14812;
  initial
    n15250 = 4'b0000;
  always @(posedge clk100)
    n15251 <= n14813;
  initial
    n15251 = 1'b0;
  always @(posedge clk100)
    n15252 <= n14814;
  initial
    n15252 = 1'b0;
  always @(posedge clk100)
    n15253 <= n14815;
  initial
    n15253 = 1'b0;
  always @(posedge clk100)
    n15254 <= n14816;
  initial
    n15254 = 1'b0;
  always @(posedge clk100)
    n15255 <= n14817;
  initial
    n15255 = 1'b0;
  always @(posedge clk100)
    n15256 <= n14818;
  initial
    n15256 = 1'b0;
  always @(posedge clk100)
    n15257 <= n14819;
  initial
    n15257 = 1'b0;
  always @(posedge clk100)
    n15258 <= n10247;
  always @(posedge clk100)
    n15259 <= n11875;
  always @(posedge clk100)
    n15260 <= n11877;
  always @(posedge clk100)
    n15261 <= n11408;
  initial
    n15261 = 1'b0;
  always @(posedge clk100)
    n15262 <= n11881;
  initial
    n15262 = 4'b0000;
  always @(posedge clk100)
    n15263 <= n11883;
  initial
    n15263 = 4'b0000;
  always @(posedge clk100)
    n15264 <= n11885;
  initial
    n15264 = 4'b0000;
  always @(posedge clk100)
    n15265 <= n11888;
  initial
    n15265 = 1'b0;
  always @(posedge clk100)
    n15266 <= n11892;
  initial
    n15266 = 1'b0;
  always @(posedge clk100)
    n15267 <= n11895;
  initial
    n15267 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15268 <= n11424;
  initial
    n15268 = 8'b00000000;
  always @(posedge clk100)
    n15269 <= n11897;
  initial
    n15269 = 1'b0;
  always @(posedge clk100)
    n15270 <= n11899;
  initial
    n15270 = 1'b0;
  always @(posedge clk100)
    n15271 <= n11902;
  initial
    n15271 = 1'b0;
  always @(posedge clk100)
    n15272 <= n11905;
  initial
    n15272 = 4'b0000;
  always @(posedge clk100)
    n15273 <= n11907;
  initial
    n15273 = 1'b0;
  always @(posedge clk100)
    n15274 <= n11909;
  initial
    n15274 = 1'b0;
  always @(posedge clk100)
    n15275 <= n11911;
  initial
    n15275 = 1'b0;
  always @(posedge clk100)
    n15276 <= n11913;
  initial
    n15276 = 1'b0;
  always @(posedge clk100)
    n15277 <= n11916;
  initial
    n15277 = 1'b0;
  always @(posedge clk100)
    n15278 <= n11921;
  initial
    n15278 = 1'b0;
  always @(posedge clk100)
    n15279 <= n11925;
  initial
    n15279 = 1'b0;
  always @(posedge clk100)
    n15280 <= n11928;
  initial
    n15280 = 1'b0;
  always @(posedge clk100)
    n15281 <= n11930;
  initial
    n15281 = 26'b00000000000000000000000000;
  always @(posedge clk100)
    n15282 <= n11932;
  initial
    n15282 = 2'b00;
  always @(posedge clk100)
    n15283 <= n11934;
  initial
    n15283 = 1'b0;
  always @(posedge clk100)
    n15284 <= n11936;
  initial
    n15284 = 1'b0;
  always @(posedge clk100)
    n15285 <= n11939;
  initial
    n15285 = 1'b0;
  always @(posedge clk100)
    n15286 <= n11942;
  initial
    n15286 = 12'b000000000000;
  always @(posedge clk100)
    n15287 <= n11945;
  initial
    n15287 = 1'b0;
  always @(posedge clk100)
    n15288 <= n11949;
  initial
    n15288 = 1'b0;
  always @(posedge clk100)
    n15289 <= n11953;
  initial
    n15289 = 1'b0;
  always @(posedge clk100)
    n15290 <= n11956;
  initial
    n15290 = 1'b0;
  always @(posedge clk100)
    n15291 <= n11958;
  initial
    n15291 = 1'b0;
  always @(posedge clk100)
    n15292 <= n11960;
  initial
    n15292 = 8'b00000000;
  always @(posedge clk100)
    n15293 <= n11962;
  initial
    n15293 = 8'b00000000;
  always @(posedge clk100)
    n15294 <= n11964;
  initial
    n15294 = 8'b00000000;
  always @(posedge clk100)
    n15295 <= n12028;
  initial
    n15295 = 16'b0000000000000000;
  always @(posedge clk100)
    n15296 <= n11972;
  initial
    n15296 = 1'b0;
  always @(posedge clk100)
    n15297 <= n11974;
  initial
    n15297 = 1'b0;
  always @(posedge clk100)
    n15298 <= n11977;
  initial
    n15298 = 1'b0;
  always @(posedge clk100)
    n15299 <= n11981;
  initial
    n15299 = 1'b0;
  always @(posedge clk100)
    n15300 <= n10248;
  always @(posedge clk100)
    n15301 <= n10249;
  always @(posedge clk100)
    n15302 <= n10250;
  initial
    n15302 = 1'b0;
  always @(posedge clk100)
    n15303 <= n10251;
  initial
    n15303 = 4'b0000;
  always @(posedge clk100)
    n15304 <= n10252;
  initial
    n15304 = 4'b0000;
  always @(posedge clk100)
    n15305 <= n10253;
  initial
    n15305 = 4'b0000;
  always @(posedge clk100)
    n15306 <= n10254;
  initial
    n15306 = 1'b0;
  always @(posedge clk100)
    n15307 <= n10255;
  initial
    n15307 = 1'b0;
  always @(posedge clk100)
    n15308 <= n10256;
  initial
    n15308 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15309 <= n10257;
  initial
    n15309 = 8'b00000000;
  always @(posedge clk100)
    n15310 <= n10258;
  initial
    n15310 = 1'b0;
  always @(posedge clk100)
    n15311 <= n10259;
  initial
    n15311 = 1'b0;
  always @(posedge clk100)
    n15312 <= n10260;
  initial
    n15312 = 1'b0;
  always @(posedge clk100)
    n15313 <= n10261;
  initial
    n15313 = 4'b0000;
  always @(posedge clk100)
    n15314 <= n10262;
  initial
    n15314 = 1'b0;
  always @(posedge clk100)
    n15315 <= n10263;
  initial
    n15315 = 1'b0;
  always @(posedge clk100)
    n15316 <= n10264;
  initial
    n15316 = 1'b0;
  always @(posedge clk100)
    n15317 <= n10265;
  initial
    n15317 = 1'b0;
  always @(posedge clk100)
    n15318 <= n10266;
  initial
    n15318 = 1'b0;
  always @(posedge clk100)
    n15319 <= n10267;
  initial
    n15319 = 1'b0;
  always @(posedge clk100)
    n15320 <= n10268;
  initial
    n15320 = 1'b0;
  always @(posedge clk100)
    n15321 <= n10269;
  initial
    n15321 = 1'b0;
  always @(posedge clk100)
    n15322 <= n10270;
  initial
    n15322 = 26'b00000000000000000000000000;
  always @(posedge clk100)
    n15323 <= n10271;
  initial
    n15323 = 2'b00;
  always @(posedge clk100)
    n15324 <= n10272;
  initial
    n15324 = 1'b0;
  always @(posedge clk100)
    n15325 <= n10273;
  initial
    n15325 = 1'b0;
  always @(posedge clk100)
    n15326 <= n10274;
  initial
    n15326 = 1'b0;
  always @(posedge clk100)
    n15327 <= n10275;
  initial
    n15327 = 12'b000000000000;
  always @(posedge clk100)
    n15328 <= n10276;
  initial
    n15328 = 1'b0;
  always @(posedge clk100)
    n15329 <= n10277;
  initial
    n15329 = 1'b0;
  always @(posedge clk100)
    n15330 <= n10278;
  initial
    n15330 = 1'b0;
  always @(posedge clk100)
    n15331 <= n10279;
  initial
    n15331 = 1'b0;
  always @(posedge clk100)
    n15332 <= n10280;
  initial
    n15332 = 1'b0;
  always @(posedge clk100)
    n15333 <= n10281;
  initial
    n15333 = 8'b00000000;
  always @(posedge clk100)
    n15334 <= n10282;
  initial
    n15334 = 8'b00000000;
  always @(posedge clk100)
    n15335 <= n10283;
  initial
    n15335 = 8'b00000000;
  always @(posedge clk100)
    n15336 <= n10284;
  initial
    n15336 = 16'b0000000000000000;
  always @(posedge clk100)
    n15337 <= n10285;
  initial
    n15337 = 1'b0;
  always @(posedge clk100)
    n15338 <= n10286;
  initial
    n15338 = 1'b0;
  always @(posedge clk100)
    n15339 <= n10287;
  initial
    n15339 = 1'b0;
  always @(posedge clk100)
    n15340 <= n10288;
  initial
    n15340 = 1'b0;
  always @(posedge clk100)
    n15341 <= n14820;
  initial
    n15341 = 3'b000;
  always @(posedge clk100)
    n15342 <= n14821;
  always @(posedge clk100)
    n15343 <= n14822;
  always @(posedge clk100)
    n15344 <= n14823;
  always @(posedge clk100)
    n15345 <= n14824;
  always @(posedge clk100)
    n15346 <= n14825;
  always @(posedge clk100)
    n15347 <= n14826;
  initial
    n15347 = 3'b000;
  always @(posedge clk100)
    n15348 <= n14827;
  always @(posedge clk100)
    n15349 <= n14828;
  always @(posedge clk100)
    n15350 <= n14829;
  always @(posedge clk100)
    n15351 <= n14830;
  always @(posedge clk100)
    n15352 <= n14831;
  always @(posedge clk100)
    n15353 <= n14832;
  always @(posedge clk100)
    n15354 <= n14833;
  initial
    n15354 = 1'b0;
  always @(posedge clk100)
    n15355 <= n14834;
  initial
    n15355 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15356 <= n14835;
  initial
    n15356 = 8'b00000000;
  always @(posedge clk100)
    n15357 <= n15092;
  initial
    n15357 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15358 <= n15093;
  initial
    n15358 = 1'b0;
  always @(posedge clk100)
    n15359 <= n14836;
  initial
    n15359 = 2'b00;
  assign n15360 = shifter_start ? n14978 : shiftamount;
  always @(posedge clk100)
    n15361 <= n15360;
  initial
    n15361 = 8'b00000000;
  assign n15362 = shifter_start ? n14979 : shiftervalue;
  always @(posedge clk100)
    n15363 <= n15362;
  initial
    n15363 = 32'b00000000000000000000000000000000;
  assign n15364 = shifter_start ? n14981 : shift_rrx;
  always @(posedge clk100)
    n15365 <= n15364;
  initial
    n15365 = 1'b0;
  always @(posedge clk100)
    n15366 <= n15008;
  initial
    n15366 = 1'b0;
  always @(posedge clk100)
    n15367 <= n15033;
  initial
    n15367 = 1'b0;
  always @(posedge clk100)
    n15368 <= n15055;
  initial
    n15368 = 1'b0;
  always @(posedge clk100)
    n15369 <= n15075;
  initial
    n15369 = 1'b0;
  always @(posedge clk100)
    n15370 <= n15077;
  initial
    n15370 = 1'b0;
  always @(posedge clk100)
    n15371 <= n15010;
  initial
    n15371 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15372 <= n15035;
  initial
    n15372 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15373 <= n15056;
  initial
    n15373 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15374 <= n15076;
  initial
    n15374 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15375 <= n15079;
  initial
    n15375 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15376 <= n10289;
  always @(posedge clk100)
    n15377 <= n10290;
  always @(posedge clk100)
    n15378 <= n10291;
  always @(posedge clk100)
    n15379 <= n14837;
  initial
    n15379 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15380 <= n14838;
  initial
    n15380 = 1'b0;
  always @(posedge clk100)
    n15381 <= n14839;
  initial
    n15381 = 1'b0;
  always @(posedge clk100)
    n15382 <= n14840;
  initial
    n15382 = 2'b00;
  always @(posedge clk100)
    n15383 <= n14841;
  initial
    n15383 = 3'b000;
  always @(posedge clk100)
    n15384 <= n14842;
  always @(posedge clk100)
    n15385 <= n14843;
  always @(posedge clk100)
    n15386 <= n14844;
  always @(posedge clk100)
    n15387 <= n14845;
  always @(posedge clk100)
    n15388 <= n14846;
  initial
    n15388 = 3'b000;
  always @(posedge clk100)
    n15389 <= n14847;
  always @(posedge clk100)
    n15390 <= n14848;
  initial
    n15390 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15391 <= n14849;
  initial
    n15391 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15392 <= n14850;
  initial
    n15392 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15393 <= n14851;
  initial
    n15393 = 16'b0000000000000000;
  always @(posedge clk100)
    n15394 <= n14852;
  initial
    n15394 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n15395 <= n14853;
  initial
    n15395 = 2'b00;
  always @(posedge clk100)
    n15396 <= n14854;
  always @(posedge clk100)
    n15397 <= n14855;
  always @(posedge clk100)
    n15398 <= n11414;
  initial
    n15398 = 4'b0000;
  reg [3:0] n15399[3:0] ; // memory
  initial begin
    n15399[3] = 4'b1000;
    n15399[2] = 4'b0010;
    n15399[1] = 4'b0011;
    n15399[0] = 4'b0100;
    end
  assign n15401 = n15399[n12065];
  assign n15402 = n15399[n12057];
  reg [3:0] n15403[3:0] ; // memory
  initial begin
    n15403[3] = 4'b1000;
    n15403[2] = 4'b0010;
    n15403[1] = 4'b0011;
    n15403[0] = 4'b0100;
    end
  assign n15405 = n15403[n12146];
  assign n15406 = n15403[n12131];
  assign n15407 = n15403[n12117];
  assign n15408 = n15403[n12102];
  assign n15409 = n15403[n12088];
  assign n15410 = n15403[n12072];
  reg [3:0] n15411[1:0] ; // memory
  initial begin
    n15411[1] = 4'b0001;
    n15411[0] = 4'b0010;
    end
  assign n15413 = n15411[n12095];
  assign n15414 = n15411[n12080];
  reg [3:0] n15415[1:0] ; // memory
  initial begin
    n15415[1] = 4'b0001;
    n15415[0] = 4'b0100;
    end
  assign n15417 = n15415[n12124];
  assign n15418 = n15415[n12109];
  reg [3:0] n15419[1:0] ; // memory
  initial begin
    n15419[1] = 4'b0001;
    n15419[0] = 4'b1000;
    end
  assign n15421 = n15419[n12153];
  assign n15422 = n15419[n12138];
  assign n15423 = memorywaitseq16[n9166 * 5 +: 5]; //(Bmux)
  assign n15424 = memorywaitseq32[n9176 * 5 +: 5]; //(Bmux)
  assign n15425 = memorywait32[n9256 * 5 +: 5]; //(Bmux)
  assign n15426 = memorywait32[n9266 * 5 +: 5]; //(Bmux)
  assign n15427 = memorywaitseq32[n9277 * 5 +: 5]; //(Bmux)
  assign n15428 = memorywait16[n9288 * 5 +: 5]; //(Bmux)
  assign n15429 = memorywait16[n9298 * 5 +: 5]; //(Bmux)
  assign n15430 = memorywaitseq16[n9309 * 5 +: 5]; //(Bmux)
  assign n15431 = n9327[4]; // extract
  assign n15432 = ~n15431;
  assign n15433 = n9327[3]; // extract
  assign n15434 = ~n15433;
  assign n15435 = n15432 & n15434;
  assign n15436 = n15432 & n15433;
  assign n15437 = n15431 & n15434;
  assign n15438 = n9327[2]; // extract
  assign n15439 = ~n15438;
  assign n15440 = n15435 & n15439;
  assign n15441 = n15435 & n15438;
  assign n15442 = n15436 & n15439;
  assign n15443 = n15436 & n15438;
  assign n15444 = n15437 & n15439;
  assign n15445 = n9327[1]; // extract
  assign n15446 = ~n15445;
  assign n15447 = n15440 & n15446;
  assign n15448 = n15440 & n15445;
  assign n15449 = n15441 & n15446;
  assign n15450 = n15441 & n15445;
  assign n15451 = n15442 & n15446;
  assign n15452 = n15442 & n15445;
  assign n15453 = n15443 & n15446;
  assign n15454 = n15443 & n15445;
  assign n15455 = n15444 & n15446;
  assign n15456 = n9327[0]; // extract
  assign n15457 = ~n15456;
  assign n15458 = n15447 & n15457;
  assign n15459 = n15447 & n15456;
  assign n15460 = n15448 & n15457;
  assign n15461 = n15448 & n15456;
  assign n15462 = n15449 & n15457;
  assign n15463 = n15449 & n15456;
  assign n15464 = n15450 & n15457;
  assign n15465 = n15450 & n15456;
  assign n15466 = n15451 & n15457;
  assign n15467 = n15451 & n15456;
  assign n15468 = n15452 & n15457;
  assign n15469 = n15452 & n15456;
  assign n15470 = n15453 & n15457;
  assign n15471 = n15453 & n15456;
  assign n15472 = n15454 & n15457;
  assign n15473 = n15454 & n15456;
  assign n15474 = n15455 & n15457;
  assign n15475 = n15455 & n15456;
  assign n15476 = n9331[31:0]; // extract
  assign n15477 = n15458 ? calc_result : n15476;
  assign n15478 = n9331[63:32]; // extract
  assign n15479 = n15459 ? calc_result : n15478;
  assign n15480 = n9331[95:64]; // extract
  assign n15481 = n15460 ? calc_result : n15480;
  assign n15482 = n9331[127:96]; // extract
  assign n15483 = n15461 ? calc_result : n15482;
  assign n15484 = n9331[159:128]; // extract
  assign n15485 = n15462 ? calc_result : n15484;
  assign n15486 = n9331[191:160]; // extract
  assign n15487 = n15463 ? calc_result : n15486;
  assign n15488 = n9331[223:192]; // extract
  assign n15489 = n15464 ? calc_result : n15488;
  assign n15490 = n9331[255:224]; // extract
  assign n15491 = n15465 ? calc_result : n15490;
  assign n15492 = n9331[287:256]; // extract
  assign n15493 = n15466 ? calc_result : n15492;
  assign n15494 = n9331[319:288]; // extract
  assign n15495 = n15467 ? calc_result : n15494;
  assign n15496 = n9331[351:320]; // extract
  assign n15497 = n15468 ? calc_result : n15496;
  assign n15498 = n9331[383:352]; // extract
  assign n15499 = n15469 ? calc_result : n15498;
  assign n15500 = n9331[415:384]; // extract
  assign n15501 = n15470 ? calc_result : n15500;
  assign n15502 = n9331[447:416]; // extract
  assign n15503 = n15471 ? calc_result : n15502;
  assign n15504 = n9331[479:448]; // extract
  assign n15505 = n15472 ? calc_result : n15504;
  assign n15506 = n9331[511:480]; // extract
  assign n15507 = n15473 ? calc_result : n15506;
  assign n15508 = n9331[543:512]; // extract
  assign n15509 = n15474 ? calc_result : n15508;
  assign n15510 = n9331[575:544]; // extract
  assign n15511 = n15475 ? calc_result : n15510;
  assign n15512 = {n15511, n15509, n15507, n15505, n15503, n15501, n15499, n15497, n15495, n15493, n15491, n15489, n15487, n15485, n15483, n15481, n15479, n15477};
  assign n15513 = n11430[n11437 * 1 +: 1]; //(Bmux)
  assign n15514 = n11430 >> n11449;
  assign n15516 = 5'b00000 - n11449;
  assign n15517 = n11430 << n15516;
  assign n15518 = n15514 | n15517;
  assign n15520 = {4'bX, n11416};
  assign n15521 = n15520[n11730 * 1 +: 1]; //(Bmux)
  assign n15522 = memorywaitseq16[n12323 * 5 +: 5]; //(Bmux)
  assign n15523 = memorywait16[n12376 * 5 +: 5]; //(Bmux)
  assign n15524 = memorywait32[n12382 * 5 +: 5]; //(Bmux)
  assign n15525 = memorywaitseq32[n12388 * 5 +: 5]; //(Bmux)
  assign n15526 = memorywait16[n12394 * 5 +: 5]; //(Bmux)
  assign n15527 = memorywait32[n12400 * 5 +: 5]; //(Bmux)
  assign n15528 = memorywaitseq16[n12406 * 5 +: 5]; //(Bmux)
  assign n15529 = memorywaitseq32[n12412 * 5 +: 5]; //(Bmux)
  assign n15530 = memorywait16[n12418 * 5 +: 5]; //(Bmux)
  assign n15531 = memorywait32[n12424 * 5 +: 5]; //(Bmux)
  assign n15532 = memorywaitseq16[n12430 * 5 +: 5]; //(Bmux)
  assign n15533 = memorywaitseq32[n12436 * 5 +: 5]; //(Bmux)
  assign n15535 = {448'bX, regs};
  assign n15536 = n15535[n12587 * 32 +: 32]; //(Bmux)
  assign n15538 = {448'bX, regs};
  assign n15539 = n15538[n12598 * 32 +: 32]; //(Bmux)
  assign n15541 = {448'bX, regs};
  assign n15542 = n15541[n12604 * 32 +: 32]; //(Bmux)
  assign n15544 = {448'bX, regs};
  assign n15545 = n15544[n12613 * 32 +: 32]; //(Bmux)
  assign n15546 = n15545[7:0]; // extract
  assign n15548 = {448'bX, regs};
  assign n15549 = n15548[n12996 * 32 +: 32]; //(Bmux)
  assign n15551 = {448'bX, regs};
  assign n15552 = n15551[n13002 * 32 +: 32]; //(Bmux)
  assign n15554 = {448'bX, regs};
  assign n15555 = n15554[n13008 * 32 +: 32]; //(Bmux)
  assign n15557 = {448'bX, regs};
  assign n15558 = n15557[n13014 * 32 +: 32]; //(Bmux)
  assign n15560 = {448'bX, regs};
  assign n15561 = n15560[n13268 * 32 +: 32]; //(Bmux)
  assign n15563 = {448'bX, regs};
  assign n15564 = n15563[n13450 * 32 +: 32]; //(Bmux)
  assign n15566 = {448'bX, regs};
  assign n15567 = n15566[n13492 * 32 +: 32]; //(Bmux)
  assign n15569 = {448'bX, regs};
  assign n15570 = n15569[n13500 * 32 +: 32]; //(Bmux)
  assign n15572 = {448'bX, regs};
  assign n15573 = n15572[n13508 * 32 +: 32]; //(Bmux)
  assign n15575 = {448'bX, regs};
  assign n15576 = n15575[n13521 * 32 +: 32]; //(Bmux)
  assign n15578 = {448'bX, regs};
  assign n15579 = n15578[n13527 * 32 +: 32]; //(Bmux)
  assign n15581 = {448'bX, regs};
  assign n15582 = n15581[n13538 * 32 +: 32]; //(Bmux)
  assign n15583 = n15582[7:0]; // extract
  assign n15585 = {448'bX, regs};
  assign n15586 = n15585[n13899 * 32 +: 32]; //(Bmux)
  assign n15588 = {448'bX, regs};
  assign n15589 = n15588[n13911 * 32 +: 32]; //(Bmux)
  assign n15591 = {448'bX, regs};
  assign n15592 = n15591[n13923 * 32 +: 32]; //(Bmux)
  assign n15594 = {448'bX, regs};
  assign n15595 = n15594[n14093 * 32 +: 32]; //(Bmux)
  assign n15596 = shiftervalue[n15001 * 1 +: 1]; //(Bmux)
  assign n15597 = shiftervalue[n15026 * 1 +: 1]; //(Bmux)
  assign n15598 = shiftervalue[n15048 * 1 +: 1]; //(Bmux)
  assign n15599 = shiftervalue[n15067 * 1 +: 1]; //(Bmux)
  assign n15600 = shiftervalue >> n15071;
  assign n15602 = 5'b00000 - n15071;
  assign n15603 = shiftervalue << n15602;
  assign n15604 = n15600 | n15603;
  initial n15160 = 0;
  initial n15163 = 0;
  initial n15164 = 0;
  initial n15178 = 0;
  initial n15179 = 0;
  initial n15226 = 0;
  initial n15227 = 0;
  initial n15228 = 0;
  initial n15229 = 0;
  initial n15238 = 0;
  initial n15239 = 0;
  initial n15247 = 0;
  initial n15249 = 0;
  initial n15258 = 0;
  initial n15259 = 0;
  initial n15260 = 0;
  initial n15300 = 0;
  initial n15301 = 0;
  initial n15342 = 0;
  initial n15343 = 0;
  initial n15344 = 0;
  initial n15345 = 0;
  initial n15346 = 0;
  initial n15348 = 0;
  initial n15349 = 0;
  initial n15350 = 0;
  initial n15351 = 0;
  initial n15352 = 0;
  initial n15353 = 0;
  initial n15376 = 0;
  initial n15377 = 0;
  initial n15378 = 0;
  initial n15384 = 0;
  initial n15385 = 0;
  initial n15386 = 0;
  initial n15387 = 0;
  initial n15389 = 0;
  initial n15396 = 0;
  initial n15397 = 0;
endmodule
