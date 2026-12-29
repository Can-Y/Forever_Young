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
    Date: 20-12-2023 */

module jt900h_mem(
    input             rst,
    input             clk,
    input             cen,
    // external interface
    output     [23:0] bus_addr,
    input      [15:0] bus_dout,
    input             bus_busy,
    output reg [15:0] bus_din,
    output reg [ 1:0] bus_we,
    output reg        bus_rd,
    // from ucode
    input       [1:0] fetch_sel,
    input       [2:0] ea_sel,
    input             da2ea,
    input             wr,
    input             inc_pc,       // only read memory for PC address if inc_pc is stable
    // from control unit
    input             bs, ws, qs,
    // from DMA
    input      [31:0] dma,
    // from register unit
    input      [31:0] da,
    input      [23:0] pc,
    input      [31:0] xsp,
    input      [31:0] md,
    // outputs
    output reg [31:0] ea,           // address calculated from memory addressing instructions
    output reg [31:0] mdata,
    output            busy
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

reg  [23:0] ca,     // cached address
            wa;     // write address
reg  [ 1:0] adelta;
wire [39:0] wdadj;
reg  [23:0] nx_din, nx_addr;
reg  [ 1:0] wp;
reg  [ 2:0] rp;
reg         wrk, wrl;
wire        part;
reg         bl, wl, ql;

assign wdadj    = nx_addr[0] ? {md,8'd0} : {8'd0,md};
assign bus_addr = (bus_we!=0?wa:ca) + {22'd0,adelta};
assign busy     = wrk || wr || (nx_addr != ca && (!inc_pc || ea_sel!=0));
assign part     = fetch_sel==VS_FETCH && (bl|wl);

always @* begin
    case( ea_sel )
        DA_EA:   nx_addr = da[23:0];
        SP_EA:   nx_addr = xsp[23:0];
        M_EA:    nx_addr = ea[23:0];
        DMA_EA:  nx_addr = dma[23:0];
        default: nx_addr = pc;
    endcase
end

always @(posedge clk) begin
    if(rst) begin
        ca         <= ~24'h0;
        wa         <= 0;
        bus_din    <= 0;
        bus_we     <= 0;
        bus_rd     <= 0;
        ea         <= 0;
        rp         <= 0;
        wp         <= 0;
        mdata      <= 0;
        adelta     <= 0;
        wrk        <= 0;
        wrl        <= 0;
        {ql,wl,bl} <= 0;
    end else if(cen) begin
        if( !bus_busy ) begin
            bus_we <= 0;
            wp     <= wp<<1;
            rp     <= rp<<1;
        end
        if( da2ea ) ea <= da;
        if( !wrk ) begin
            wrl <= wr;
            if( wr & ~wrl ) begin
                wa         <= nx_addr;
                adelta     <= 0;
                bus_din    <= wdadj[15:0];
                nx_din     <= wdadj[39-:24];
                bus_we     <= !nx_addr[0] ? { qs|ws, 1'b1 } : 2'b10;
                {ql,wl,bl} <= {qs,ws,bs};
                if( (ws & nx_addr[0]) | qs ) begin
                    wp  <= 1;
                    wrk <= 1;
                end
            end else if( !wr && nx_addr != ca && (!inc_pc || ea_sel!=0)) begin
                ca         <= nx_addr;
                adelta     <= 0;
                wrk        <= 1;
                bus_rd     <= 1;
                rp         <= 1;
                {ql,wl,bl} <= ea_sel==0 ? 3'b100 : {qs,ws,bs}; // always reads 32 bits for PC fetches
            end
        end else if( !bus_busy ) begin
            if( wp[0] ) begin
                adelta    <= bus_addr[0] ? 2'b01 : 2'b10;
                bus_din  <= nx_din[15:0];
                bus_we   <= { ql, ql | wl };
                nx_din   <= nx_din>>16;
                if( ~(ql&bus_addr[0]) ) begin
                    wp     <= 0;
                    wrk    <= 0;
                end
            end else if( wp[1] ) begin
                adelta  <= 2'b11;
                bus_din <= nx_din[15:0];
                bus_we  <= 2'b01;
                wrk     <= 0;
            end else if(rp[0]) begin
                mdata  <= 0;
                if(bus_addr[0]) begin
                    mdata[7:0] <= bus_dout[15:8];
                end else begin
                    mdata[15:0] <= bus_dout;
                end
                if(part & (bl|(wl&~bus_addr[0]))) begin
                    rp     <= 0;
                    wrk    <= 0;
                    bus_rd <= 0;
                end else begin
                    adelta <= bus_addr[0] ? 2'b01 : 2'b10;
                end
            end else if(rp[1]) begin
                mdata[(adelta[0]?8:16)+:16] <= bus_dout;
                if( ~adelta[0]|(part&wl) ) begin
                    rp     <= 0;
                    wrk    <= 0;
                    bus_rd <= 0;
                end else begin
                    adelta <= 2'b11;
                end
            end else if(rp[2]) begin
                mdata[31-:8] <= bus_dout[7:0];
                wrk    <= 0;
                bus_rd <= 0;
            end
        end
    end
end

endmodule