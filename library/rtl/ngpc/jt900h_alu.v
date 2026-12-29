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
    Date: 14-12-2023 */

module jt900h_alu(
    input             rst,
    input             clk,
    input             cen,

    input      [31:0] op0,      // destination
    input      [31:0] op1,      // source
    input      [31:0] op2,      // extra operand for shift and module operations
    input             bs,ws,qs,

    // control
    input             div_sign,      // used for signed mul/div
    input             div,
    output            div_busy,
    input       [4:0] alu_sel,
    input       [2:0] cx_sel,

    input             nin, hin, cin, zin,
    output            s,z,p,c,v,
    output reg        h,
    output reg [31:0] rslt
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

reg  cx,
     c8, c16, c32,
     z8, z16, z32,
     v8, v16, v32,
     s8, s16, s32;
reg  [ 7:0] daa;
wire [15:0] div_quot, div_rem;
wire [ 4:0] bidx;
wire [11:0] rdig;
wire        daa_carry, bsel,
            div_v;
reg         upper02, upper03, upper08, upper09, upperaf, upper9f,
            upper7f, upper6f, lower09, loweraf, lower03, lower6f, cdaa;

assign z = bs ? z8 : ws ? z16 : z32;
assign s = bs ? s8 : ws ? s16 : s32;
assign v = bs ? v8 : ws ? v16 : v32;
assign c = bs ? c8 : ws ? c16 : c32;
assign p = bs ? ~^rslt[7:0] : ~^rslt[15:0];
assign bidx = {1'b0,op1[3:0]};
assign bsel = op0[bidx];
assign rdig = {op1[3:0],op0[7:0]}; // op1=A, op0=mem

jt900h_div u_div (
    .rst  ( rst         ),
    .clk  ( clk         ),
    .cen  ( cen         ),
    .op0  ( op0         ), // dividend
    .op1  ( op1[15:0]   ),
    .len  ( qs          ),
    .sign ( div_sign    ),
    .start( div         ),
    .quot ( div_quot    ),
    .rem  ( div_rem     ),
    .busy ( div_busy    ),
    .v    ( div_v       )
);

function signed [31:0] smul( input signed [15:0] a,b );
    smul = a*b;
endfunction

// daa is the value to add during the DAA instruction
always @* begin
    {cdaa,daa} = 0;
    upper02 = op0[7:4]<=2;
    upper03 = op0[7:4]<=3;
    upper08 = op0[7:4]<=8;
    upper09 = op0[7:4]<=9;
    upperaf = ~upper09;
    upper9f = ~upper08;
    upper7f = op0[7:4]>=7;
    upper6f = op0[7:4]>=6;

    lower09 = op0[3:0]<=9;
    loweraf = ~lower09;
    lower03 = op0[3:0]<=3;
    lower6f = op0[3:0]>=6;
    if( !nin && !cin && upper09 && !hin && lower09 ) { cdaa, daa } = 9'h000;
    if( !nin && !cin && upper08 && !hin && loweraf ) { cdaa, daa } = 9'h006;
    if( !nin && !cin && upper09 &&  hin && lower03 ) { cdaa, daa } = 9'h006;
    if( !nin && !cin && upperaf && !hin && lower09 ) { cdaa, daa } = 9'h160;
    if( !nin && !cin && upper9f && !hin && loweraf ) { cdaa, daa } = 9'h166;
    if( !nin && !cin && upperaf &&  hin && lower03 ) { cdaa, daa } = 9'h166;
    if( !nin &&  cin && upper02 && !hin && lower09 ) { cdaa, daa } = 9'h160;
    if( !nin &&  cin && upper02 && !hin && loweraf ) { cdaa, daa } = 9'h166;
    if( !nin &&  cin && upper03 &&  hin && lower03 ) { cdaa, daa } = 9'h166;

    if(  nin && !cin && upper09 && !hin && lower09 ) { cdaa, daa } = 9'h000;
    if(  nin && !cin && upper08 &&  hin && lower6f ) { cdaa, daa } = 9'h0fa;
    if(  nin &&  cin && upper7f && !hin && lower09 ) { cdaa, daa } = 9'h1a0;
    if(  nin &&  cin && upper6f &&  hin && lower6f ) { cdaa, daa } = 9'h19a;
end

always @* begin
    case( cx_sel )
        CIN_CX:  cx =  cin;
        COM_CX:  cx = ~cin;
        B0_CX:   cx = op0[0]; // PAA instruction
        HI_CX:   cx = 1;
        ZF_CX:   cx = ~zin;
        // used for shifts (op2)
        SA_CX:   cx = bs ? op2[7] : ws ? op2[15] : op2[31];   // shift arithmetic
        SH_CX:   cx = op2[0];
        default: cx = 0;
    endcase

    {c32,c16,c8}={3{cx}};
    {v32,v16,v8}= 3'd0;
    rslt = op0;
    h    = 0;
    case(alu_sel)
        ADD_ALU: begin
            { h,   rslt[ 3: 0] } = {1'b0,op0[ 3: 0]}+{1'b0,op1[ 3: 0]}+{ 4'd0,cx };
            { c8,  rslt[ 7: 4] } = {1'b0,op0[ 7: 4]}+{1'b0,op1[ 7: 4]}+{ 4'b0,h  };
            { c16, rslt[15: 8] } = {1'b0,op0[15: 8]}+{1'b0,op1[15: 8]}+{ 8'b0,c8 };
            { c32, rslt[31:16] } = {1'b0,op0[31:16]}+{1'b0,op1[31:16]}+{16'b0,c16};
            v8  = &{op0[ 7],op1[ 7],~rslt[ 7]}|&{~op0[ 7],~op1[ 7],rslt[ 7]};
            v16 = &{op0[15],op1[15],~rslt[15]}|&{~op0[15],~op1[15],rslt[15]};
            v32 = &{op0[31],op1[31],~rslt[31]}|&{~op0[31],~op1[31],rslt[31]};
        end
        SUB_ALU: begin
            { h,   rslt[ 3: 0] } = {1'b0,op0[ 3: 0]}-{1'b0,op1[ 3: 0]}-{ 4'd0,cx };
            { c8,  rslt[ 7: 4] } = {1'b0,op0[ 7: 4]}-{1'b0,op1[ 7: 4]}-{ 4'b0,h  };
            { c16, rslt[15: 8] } = {1'b0,op0[15: 8]}-{1'b0,op1[15: 8]}-{ 8'b0,c8 };
            { c32, rslt[31:16] } = {1'b0,op0[31:16]}-{1'b0,op1[31:16]}-{16'b0,c16};
            v8  = &{op0[ 7],~op1[ 7],~rslt[ 7]}|&{~op0[ 7],op1[ 7],rslt[ 7]};
            v16 = &{op0[15],~op1[15],~rslt[15]}|&{~op0[15],op1[15],rslt[15]};
            v32 = &{op0[31],~op1[31],~rslt[31]}|&{~op0[31],op1[31],rslt[31]};
        end
        DAA_ALU:  {c8, rslt[7:0]}= {cdaa,daa};
        BAND_ALU: begin {c32,c16,c8} =  {3{bsel & cx}}; rslt[bidx]=c8; end
        BOR_ALU:  begin {c32,c16,c8} =  {3{bsel | cx}}; rslt[bidx]=c8; end
        BXOR_ALU: begin {c32,c16,c8} =  {3{bsel ^ cx}}; rslt[bidx]=c8; end
        BSET_ALU: begin {c32,c16,c8} =  {3{bsel ^ cx}}; rslt[bidx]=cx; end
        AND_ALU:  rslt = op0&op1;
        OR_ALU:   rslt = op0|op1;
        XOR_ALU:  rslt = op0^op1;
        CPL_ALU:  rslt[15:0] = ~op0[15:0];
        MUL_ALU:  rslt = op0[15:0]*op1[15:0];
        MULS_ALU: rslt = smul( op0[15:0], op1[15:0] );
        SH4_ALU:  rslt = { 27'd0, op1[3:0]==0, op1[3:0] }; // convert 4'd0 to 5'd16
        DIV_ALU: begin
            if( ws )
                rslt[15:0] = { div_rem[ 7:0], div_quot[ 7:0] };
            else
                rslt[31:0] = { div_rem[15:0], div_quot[15:0] };
            {v32,v16,v8} = {3{div_v}};
        end
        SHL_ALU: begin // shift one bit left
            {c32,rslt} = {op2,cx};
            c8  = op2[ 7];
            c16 = op2[15];
        end
        SHR_ALU: begin // shift one bit right
            {rslt,c8} = {cx,op2};
            if( bs ) rslt[ 7] = cx;
            if( ws ) rslt[15] = cx;
            {c32,c16} = {2{op2[0]}};
        end
        RRD_ALU: {rslt[7:0],rslt[15:8]}={op1[7:4], rdig[3:0],rdig[11:4]}; // op1=A
        RLD_ALU: {rslt[7:0],rslt[15:8]}={op1[7:4], rdig[7:0],rdig[11:8]}; // op1=A
        MIRR_ALU: rslt[15:0] = {
                op0[0], op0[1], op0[2], op0[3], op0[4], op0[5], op0[6], op0[7],
                op0[8], op0[9], op0[10], op0[11], op0[12], op0[13], op0[14], op0[15] };
        BS1B_ALU: casez(op0[15:0]) // used for BS1F too after a MIRR
            16'b1???_????_????_????: rslt[7:0] = 15;
            16'b01??_????_????_????: rslt[7:0] = 14;
            16'b001?_????_????_????: rslt[7:0] = 13;
            16'b0001_????_????_????: rslt[7:0] = 12;
            16'b0000_1???_????_????: rslt[7:0] = 11;
            16'b0000_01??_????_????: rslt[7:0] = 10;
            16'b0000_001?_????_????: rslt[7:0] = 9;
            16'b0000_0001_????_????: rslt[7:0] = 8;
            16'b0000_0000_1???_????: rslt[7:0] = 7;
            16'b0000_0000_01??_????: rslt[7:0] = 6;
            16'b0000_0000_001?_????: rslt[7:0] = 5;
            16'b0000_0000_0001_????: rslt[7:0] = 4;
            16'b0000_0000_0000_1???: rslt[7:0] = 3;
            16'b0000_0000_0000_01??: rslt[7:0] = 2;
            16'b0000_0000_0000_001?: rslt[7:0] = 1;
            16'b0000_0000_0000_0001: rslt[7:0] = 0;
            default: begin rslt[7:0]=0; {v32,v16,v8}=3'b111; end
        endcase
        MOD_ALU: rslt[15:0] = (op0[15:0]&~op1[15:0])|(op2[15:0]&op1[15:0]);
        default:;
    endcase
    z8  = rslt[ 7: 0]==0;
    z16 = rslt[15: 8]==0 && z8;     // comparing all 16 bits would result in faster logic, but this is smaller
    z32 = rslt[31:16]==0 && z16;
    s8  = rslt[ 7];
    s16 = rslt[15];
    s32 = rslt[31];
end

endmodule
