`ifndef TV80S
`define TV80S
`endif
`ifndef COLMIX
`define COLMIX jtngpc_colmix
`endif
`ifndef NGPC
`define NGPC
`endif
/*  This file is part of JT900H.
    JT900H program is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    JT900H program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with JT900H.  If not, see <http://www.gnu.org/licenses/>.

    Author: Jose Tejada Gomez. https://patreon.com/jotego
    Version: 1.0
    Date: 15-12-2023 */

module jt900h_ctrl(
    input             rst,
    input             clk,
    input             cen,
    input       [7:0] md,
    input       [7:0] flags,
    input             zu,       // z from ALU
    input             div_busy,
    input             mem_busy,
    output reg        bs,
    output reg        ws,
    output reg        qs,
    output reg        cc,       // condition code
    output reg        dec_err,  // decode error, will halt forever
    output            halt,
    // interrupts
    input             irq,
    output reg        irq_ack,
    output reg        nstdec,
    input       [2:0] int_lvl,      // interrupt level
    input       [2:0] riff,
    input       [4:0] mode,
    input             dmaen,
    // signals from ucode
    output            da2ea,
    output            div,
    output            exff,
    output            alt,
    output            inc_pc,
    output            mulcheck,
    output            mulsel,
    output            sex,
    output            wr,
    output            zex,
    output      [2:0] cra_sel,
    output      [2:0] ea_sel,
    output      [1:0] opnd_sel,
    output      [2:0] cx_sel,
    output      [1:0] fetch_sel,
    output      [2:0] ral_sel,
    output      [3:0] ld_sel,
    output      [4:0] alu_sel,
    output      [4:0] cc_sel,
    output      [3:0] rmux_sel
);

/* SPDX-FileCopyrightText: 2026 Jose Tejada Gomez
 * SPDX-License-Identifier: GPL-3.0-or-later
 * Date: 26-12-2026 */

// Control signals
localparam [4:0] // ALU
         ADD_ALU = 5'd1,
         AND_ALU = 5'd2,
        BAND_ALU = 5'd3,
         BOR_ALU = 5'd4,
        BS1B_ALU = 5'd5,
        BSET_ALU = 5'd6,
        BXOR_ALU = 5'd7,
         CPL_ALU = 5'd8,
         DAA_ALU = 5'd9,
         DIV_ALU = 5'd10,
        MIRR_ALU = 5'd11,
         MOD_ALU = 5'd12,
         MUL_ALU = 5'd13,
        MULS_ALU = 5'd14,
          OR_ALU = 5'd15,
         RLD_ALU = 5'd16,
         RRD_ALU = 5'd17,
         SH4_ALU = 5'd18,
         SHL_ALU = 5'd19,
         SHR_ALU = 5'd20,
         SUB_ALU = 5'd21,
         XOR_ALU = 5'd22;

localparam [4:0] // CC
            C_CC = 5'd1,
          COR_CC = 5'd2,
        H0N0C_CC = 5'd3,
       H0V3N0_CC = 5'd4,
         H1N1_CC = 5'd5,
          N0C_CC = 5'd6,
      SZH0PN0_CC = 5'd7,
     SZH0PN0C_CC = 5'd8,
    SZH0PN0C0_CC = 5'd9,
    SZH1PN0C0_CC = 5'd10,
        SZHN1_CC = 5'd11,
         SZHP_CC = 5'd12,
       SZHVN0_CC = 5'd13,
      SZHVN0C_CC = 5'd14,
      SZHVN0X_CC = 5'd15,
      SZHVN1C_CC = 5'd16,
      SZHVN1D_CC = 5'd17,
     SZHVN1DX_CC = 5'd18,
          SZV_CC = 5'd19,
            V_CC = 5'd20,
          Z2V_CC = 5'd21,
          Z3V_CC = 5'd22,
       ZCH1N0_CC = 5'd23;

localparam [2:0] // CRA
         CNT_CRA = 3'd1,
         DST_CRA = 3'd2,
          LD_CRA = 3'd3,
         MOD_CRA = 3'd4,
         SRC_CRA = 3'd5;

localparam [2:0] // CX
           B0_CX = 3'd1,
          CIN_CX = 3'd2,
          COM_CX = 3'd3,
           HI_CX = 3'd4,
           SA_CX = 3'd5,
           SH_CX = 3'd6,
           ZF_CX = 3'd7;

localparam [2:0] // EA
           DA_EA = 3'd1,
          DMA_EA = 3'd2,
            M_EA = 3'd3,
           SP_EA = 3'd4;

localparam [1:0] // FETCH
         Q_FETCH = 2'd1,
        S8_FETCH = 2'd2,
        VS_FETCH = 2'd3;

localparam [4:0] // JSR
         ACC_JSR = 5'd1,
         CC0_JSR = 5'd2,
         CR0_JSR = 5'd3,
        CRMD_JSR = 5'd4,
    DA2EA2G3_JSR = 5'd5,
    DA2EA2MD_JSR = 5'd6,
         DAA_JSR = 5'd7,
       DIR16_JSR = 5'd8,
        DST1_JSR = 5'd9,
         EA0_JSR = 5'd10,
        IMM0_JSR = 5'd11,
        IMM1_JSR = 5'd12,
       IMM24_JSR = 5'd13,
     IMMSEX0_JSR = 5'd14,
     INTEXEC_JSR = 5'd15,
       N30PP_JSR = 5'd16,
        N31P_JSR = 5'd17,
       N41PP_JSR = 5'd18,
        N81P_JSR = 5'd19,
         NCC_JSR = 5'd20,
         PSH_JSR = 5'd21,
       PSHNI_JSR = 5'd22,
      R32COM_JSR = 5'd23,
         RET_JSR = 5'd24,
         RFP_JSR = 5'd25,
        SHL8_JSR = 5'd26,
        SRC1_JSR = 5'd27,
      SWI2PC_JSR = 5'd28,
        ZERO_JSR = 5'd29,
         ZNI_JSR = 5'd30;

localparam [3:0] // LD
            A_LD = 4'd1,
           BC_LD = 4'd2,
           CR_LD = 4'd3,
           DA_LD = 4'd4,
          DAS_LD = 4'd5,
          DST_LD = 4'd6,
         DSTQ_LD = 4'd7,
          IFF_LD = 4'd8,
         IFF7_LD = 4'd9,
           MD_LD = 4'd10,
          OP2_LD = 4'd11,
           PC_LD = 4'd12,
          RFP_LD = 4'd13,
           SR_LD = 4'd14,
          XSP_LD = 4'd15;

localparam [1:0] // LOOP
         NZ_LOOP = 2'd1,
        SET_LOOP = 2'd2,
          V_LOOP = 2'd3;

localparam [1:0] // NXGR
         G1_NXGR = 2'd1,
         G2_NXGR = 2'd2,
         G3_NXGR = 2'd3;

localparam [1:0] // OPND
        LD0_OPND = 2'd1,
        LD1_OPND = 2'd2,
        SWP_OPND = 2'd3;

localparam [2:0] // RAL
           A_RAL = 3'd1,
         DST_RAL = 3'd2,
         SRC_RAL = 3'd3,
         SWP_RAL = 3'd4,
         XDE_RAL = 3'd5,
         XHL_RAL = 3'd6,
        XSRC_RAL = 3'd7;

localparam [3:0] // RMUX
         BC_RMUX = 4'd1,
         CC_RMUX = 4'd2,
         CR_RMUX = 4'd3,
        DST_RMUX = 4'd4,
         EA_RMUX = 4'd5,
         MD_RMUX = 4'd6,
         N3_RMUX = 4'd7,
         N4_RMUX = 4'd8,
         PC_RMUX = 4'd9,
        RFP_RMUX = 4'd10,
        SPD_RMUX = 4'd11,
         SR_RMUX = 4'd12,
        SRC_RMUX = 4'd13,
        XSP_RMUX = 4'd14,
       ZERO_RMUX = 4'd15;

localparam [2:0] // SETW
          B_SETW = 3'd1,
          Q_SETW = 3'd2,
        RLD_SETW = 3'd3,
          S_SETW = 3'd4,
      SHRTN_SETW = 3'd5,
          W_SETW = 3'd6,
      WIDEN_SETW = 3'd7;

// entry points for ucode procedures
localparam ACC_SEQA             = 14'h33A0;
localparam CC0_SEQA             = 14'h3380;
localparam CR0_SEQA             = 14'h31B0;
localparam CRMD_SEQA            = 14'h31C0;
localparam DA2EA2G3_SEQA        = 14'h3090;
localparam DA2EA2MD_SEQA        = 14'h3080;
localparam DAA_SEQA             = 14'h32F0;
localparam DIR16_SEQA           = 14'h34B0;
localparam DST0_SEQA            = 14'h3190;
localparam DST1_SEQA            = 14'h31A0;
localparam EA0_SEQA             = 14'h34C0;
localparam IMM0_SEQA            = 14'h31D0;
localparam IMM1_SEQA            = 14'h31E0;
localparam IMM24_SEQA           = 14'h3390;
localparam IMMSEX0_SEQA         = 14'h31F0;
localparam INTEXEC_SEQA         = 14'h3010;
localparam INTPSH_SEQA          = 14'h3030;
localparam N30PP_SEQA           = 14'h33E0;
localparam N31P_SEQA            = 14'h33C0;
localparam N41PP_SEQA           = 14'h33B0;
localparam N81P_SEQA            = 14'h33D0;
localparam NCC_SEQA             = 14'h3480;
localparam PSH_SEQA             = 14'h34A0;
localparam PSHNI_SEQA           = 14'h3490;
localparam R32_00_SEQA          = 14'h30A0;
localparam R32_00_NORD_SEQA     = 14'h30B0;
localparam R32_01_SEQA          = 14'h30C0;
localparam R32_01_NORD_SEQA     = 14'h30D0;
localparam R32_16_SEQA          = 14'h30F0;
localparam R32_16_NORD_SEQA     = 14'h3110;
localparam R32_8_SEQA           = 14'h30E0;
localparam R32_8_NORD_SEQA      = 14'h3100;
localparam R32_LDAR_SEQA        = 14'h3120;
localparam R32COM_SEQA          = 14'h3150;
localparam RFP_SEQA             = 14'h32E0;
localparam SHL8_SEQA            = 14'h3070;
localparam SRC0_SEQA            = 14'h3170;
localparam SRC1_SEQA            = 14'h3180;
localparam SWI2PC_SEQA          = 14'h3050;
localparam UDMA00_SEQA          = 14'h34E0;
localparam UDMA01_SEQA          = 14'h34F0;
localparam UDMA10_SEQA          = 14'h3580;
localparam UDMA11_SEQA          = 14'h3590;
localparam UDMABASE_SEQA        = 14'h34D0;
localparam UDMACNT_SEQA         = 14'h35B0;
localparam UDMAFIX_SEQA         = 14'h35A0;
localparam ZERO_SEQA            = 14'h32D0;
localparam ZNI_SEQA             = 14'h33F0;
reg jsr_en;
reg [13:0] jsr_ua, jsr_ret, uaddr;

// wire [4:0] alu_sel;
// wire [4:0] cc_sel;
// wire [2:0] cra_sel;
// wire [2:0] cx_sel;
// wire [2:0] ea_sel;
// wire [1:0] fetch_sel;
// wire [4:0] jsr_sel;
// wire [3:0] ld_sel;
// wire [1:0] loop_sel;
// wire [1:0] nxgr_sel;
// wire [1:0] opnd_sel;
// wire [2:0] ral_sel;
// wire [3:0] rmux_sel;
// wire [2:0] setw_sel;

// wire       alt;
// wire       div;
// wire       da2ea;
// wire       exff;
// wire       halt;
// wire       ni;
// wire       mulcheck;
// wire       rets;
// wire       r32jmp;
// wire       mulsel;
// wire       inc_pc;
// wire       waitmem;
// wire       udmajmp;
// wire       sex;
// wire       wr;
// wire       zex;

reg  [61:0] ucode_rom[0:2**14-1];
reg  [61:0] ucode_data;

initial begin
    $readmemb("900h.uc",ucode_rom);
end

always @(posedge clk) if(!cen) ucode_data = ucode_rom[uaddr];

assign alt        = ucode_data[ 0+:1];
assign div        = ucode_data[17+:1];
assign da2ea      = ucode_data[18+:1];
assign exff       = ucode_data[22+:1];
assign halt       = ucode_data[25+:1];
assign ni         = ucode_data[37+:1];
assign mulcheck   = ucode_data[38+:1];
assign rets       = ucode_data[39+:1];
assign r32jmp     = ucode_data[40+:1];
assign mulsel     = ucode_data[41+:1];
assign inc_pc     = ucode_data[46+:1];
assign waitmem    = ucode_data[57+:1];
assign udmajmp    = ucode_data[58+:1];
assign sex        = ucode_data[59+:1];
assign wr         = ucode_data[60+:1];
assign zex        = ucode_data[61+:1];
assign alu_sel    = ucode_data[ 1+:5];
assign cc_sel     = ucode_data[ 6+:5];
assign cra_sel    = ucode_data[11+:3];
assign cx_sel     = ucode_data[14+:3];
assign ea_sel     = ucode_data[19+:3];
assign fetch_sel  = ucode_data[23+:2];
assign jsr_sel    = ucode_data[26+:5];
assign ld_sel     = ucode_data[31+:4];
assign loop_sel   = ucode_data[35+:2];
assign nxgr_sel   = ucode_data[42+:2];
assign opnd_sel   = ucode_data[44+:2];
assign ral_sel    = ucode_data[47+:3];
assign rmux_sel   = ucode_data[50+:4];
assign setw_sel   = ucode_data[54+:3];


always @* begin
    case( jsr_sel )
        INTEXEC_JSR: begin jsr_en=1; jsr_ua = 14'h301*14'd16; end 
        SWI2PC_JSR:  begin jsr_en=1; jsr_ua = 14'h305*14'd16; end 
        SHL8_JSR:    begin jsr_en=1; jsr_ua = 14'h307*14'd16; end 
        DA2EA2MD_JSR: begin jsr_en=1; jsr_ua = 14'h308*14'd16; end 
        DA2EA2G3_JSR: begin jsr_en=1; jsr_ua = 14'h309*14'd16; end 
        R32COM_JSR:  begin jsr_en=1; jsr_ua = 14'h315*14'd16; end 
        SRC1_JSR:    begin jsr_en=1; jsr_ua = 14'h318*14'd16; end 
        DST1_JSR:    begin jsr_en=1; jsr_ua = 14'h31A*14'd16; end 
        CR0_JSR:     begin jsr_en=1; jsr_ua = 14'h31B*14'd16; end 
        CRMD_JSR:    begin jsr_en=1; jsr_ua = 14'h31C*14'd16; end 
        IMM0_JSR:    begin jsr_en=1; jsr_ua = 14'h31D*14'd16; end 
        IMM1_JSR:    begin jsr_en=1; jsr_ua = 14'h31E*14'd16; end 
        IMMSEX0_JSR: begin jsr_en=1; jsr_ua = 14'h31F*14'd16; end 
        ZERO_JSR:    begin jsr_en=1; jsr_ua = 14'h32D*14'd16; end 
        RFP_JSR:     begin jsr_en=1; jsr_ua = 14'h32E*14'd16; end 
        DAA_JSR:     begin jsr_en=1; jsr_ua = 14'h32F*14'd16; end 
        CC0_JSR:     begin jsr_en=1; jsr_ua = 14'h338*14'd16; end 
        IMM24_JSR:   begin jsr_en=1; jsr_ua = 14'h339*14'd16; end 
        ACC_JSR:     begin jsr_en=1; jsr_ua = 14'h33A*14'd16; end 
        N41PP_JSR:   begin jsr_en=1; jsr_ua = 14'h33B*14'd16; end 
        N31P_JSR:    begin jsr_en=1; jsr_ua = 14'h33C*14'd16; end 
        N81P_JSR:    begin jsr_en=1; jsr_ua = 14'h33D*14'd16; end 
        N30PP_JSR:   begin jsr_en=1; jsr_ua = 14'h33E*14'd16; end 
        ZNI_JSR:     begin jsr_en=1; jsr_ua = 14'h33F*14'd16; end 
        NCC_JSR:     begin jsr_en=1; jsr_ua = 14'h348*14'd16; end 
        PSHNI_JSR:   begin jsr_en=1; jsr_ua = 14'h349*14'd16; end 
        PSH_JSR:     begin jsr_en=1; jsr_ua = 14'h34A*14'd16; end 
        DIR16_JSR:   begin jsr_en=1; jsr_ua = 14'h34B*14'd16; end 
        EA0_JSR:     begin jsr_en=1; jsr_ua = 14'h34C*14'd16; end 
        RET_JSR:     begin jsr_en=1; jsr_ua = jsr_ret; end
        default:     begin jsr_en=0; jsr_ua = 'h00; end
    endcase
end


localparam FS=7, FZ=6, FH=4, FV=2, FN=1, FC=0; // Flag bits

wire [ 4:0] jsr_sel;
reg  [ 2:0] iv_sel;
reg  [ 2:0] altss;
wire        swi, still;
reg         nmi_l;
wire [ 3:0] nx_ualo;
reg         stack_bsy;
wire        dis_jsr, irq_en;
wire [13:0] newa;
// signals from ucode
wire  [1:0] nxgr_sel, loop_sel;
wire  [2:0] setw_sel;
wire        ni, r32jmp, udmajmp, rets,
            waitmem;

assign still   = div_busy | (waitmem & mem_busy) | halt | dec_err;
assign nx_ualo = uaddr[3:0] + 4'd1;
assign dis_jsr = (jsr_sel==NCC_JSR && cc) || (jsr_sel==ZNI_JSR && !zu);
assign newa    = irq_en ? (dmaen ? UDMABASE_SEQA : INTPSH_SEQA) : {nxgr_sel, md[7:0], 4'd0};
assign irq_en  = irq && int_lvl>=riff && nxgr_sel==0; // it looks like the manual, which points to a > comparison, is wrong

always @* begin
    case( md[3:0] )                                 // 4-bit cc conditions
        0:  cc = 0;                                 // false
        1:  cc = flags[FS]^flags[FV];               // signed <
        2:  cc = flags[FZ] | (flags[FS]^flags[FV]); // signed <=
        3:  cc = flags[FZ] | flags[FC];             // <=
        4:  cc = flags[FV];                         // overflow
        5:  cc = flags[FS];                         // minux
        6:  cc = flags[FZ];                         // =
        7:  cc = flags[FC];                         // carry
        8:  cc = 1;                                 // true
        9:  cc = ~(flags[FS]^flags[FV]);            // >=
        10: cc = ~(flags[FZ]|(flags[FS]^flags[FV]));// signed >
        11: cc = ~(flags[FZ]|flags[FC]);            // >
        12: cc = ~flags[FV];
        13: cc = ~flags[FS];
        14: cc = ~flags[FZ];
        15: cc = ~flags[FC];
    endcase
end

always @(posedge clk) begin
    if( rst ) begin
        uaddr      <= INTEXEC_SEQA;
        irq_ack    <= 0;
        jsr_ret    <= 0;
        stack_bsy  <= 1;
        {bs,ws,qs} <= 0;
        altss      <= 0;
        dec_err    <= 0;
        nstdec     <= 0;
    end else if(cen) begin
        if( halt && alt ) dec_err <= 1;
        case( setw_sel )
            // can modify altss
            B_SETW:     begin {qs,ws,bs} <= 3'b001; if(alt) altss <= 3'b001; end
            W_SETW:     begin {qs,ws,bs} <= 3'b010; if(alt) altss <= 3'b010; end
            Q_SETW:     begin {qs,ws,bs} <= 3'b100; if(alt) altss <= 3'b100; end
            S_SETW:     {altss,qs,ws,bs} <= {2{alt ? 3'b001 << md[1:0] : md[4] ? 3'b100 : 3'b010}};
            // only modify working ss
            WIDEN_SETW: {qs,ws,bs} <= alt ? 3'b001 << mode[1:0] : {qs,ws,bs}<<1;
            SHRTN_SETW: {qs,ws,bs} <= {qs,ws,bs}>>1;
            RLD_SETW:   {qs,ws,bs} <= altss;
            default:;
        endcase
        if( !still ) uaddr[3:0] <= nx_ualo;
        if( loop_sel==SET_LOOP ) jsr_ret[3:0] <= uaddr[3:0];
        if( (loop_sel==NZ_LOOP && !zu) ||
            (loop_sel== V_LOOP && (flags[FV] && (!alt || !flags[FZ]))) ) begin
            uaddr[3:0] <= jsr_ret[3:0];
        end else if(ni|(halt&irq_en)) begin
            irq_ack   <= dmaen ? irq_en : stack_bsy; // delay irq_ack until IFF has been loaded
            stack_bsy <= ~dmaen & irq_en;
            uaddr     <= newa; // relies on nxgr specific values (!)
            jsr_ret   <= newa;
            nstdec    <= newa == 14'h0070; // RETI ucode address
            // $display("uA = %X",newa>>4);
            if( nxgr_sel==0 ) {bs,ws,qs} <= 0;
        end
        if( rets&(alt?ws:bs) ) uaddr <= jsr_ret;
        if( jsr_en && !dis_jsr ) begin
            jsr_ret      <= uaddr;
            jsr_ret[3:0] <= nx_ualo;
            uaddr        <= jsr_ua;
        end
        if( r32jmp ) begin
            case( md[1:0] )
                0: uaddr <= alt ? R32_00_NORD_SEQA : R32_00_SEQA;
                1: uaddr <= alt ? R32_01_NORD_SEQA : R32_01_SEQA;
                3: case(md[7:2])
                    0: uaddr <= alt ? R32_8_NORD_SEQA  : R32_8_SEQA;
                    1: uaddr <= alt ? R32_16_NORD_SEQA : R32_16_SEQA;
                    4: uaddr <= R32_LDAR_SEQA;
                endcase
                default: dec_err <= 1;
            endcase
        end
        if( udmajmp ) begin
            jsr_ret      <= uaddr;
            jsr_ret[3:0] <= nx_ualo;
            case( mode[4:2] )   // DMA mode register must be selected
                0: uaddr <= UDMA00_SEQA;
                1: uaddr <= UDMA01_SEQA;
                2: uaddr <= UDMA10_SEQA;
                3: uaddr <= UDMA11_SEQA;
                4: uaddr <= UDMAFIX_SEQA;
                5: uaddr <= UDMACNT_SEQA;
                default: dec_err <= 1;
            endcase
        end
    end
end

endmodule