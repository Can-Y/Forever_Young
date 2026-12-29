`ifndef CPS15
`define CPS15 
`endif
`ifndef JTFRAME_MCLK
`define JTFRAME_MCLK 96000000
`endif
`ifndef JTFRAME_MEMGEN
`define JTFRAME_MEMGEN 
`endif
`ifndef JTFRAME_CLK48
`define JTFRAME_CLK48 
`endif
`ifndef JTFRAME_SDRAM96
`define JTFRAME_SDRAM96 
`endif
`ifndef JTFRAME_PXLCLK
`define JTFRAME_PXLCLK 8
`endif
`ifndef JTFRAME_COLORW
`define JTFRAME_COLORW 8
`endif
`ifndef JTFRAME_BUTTONS
`define JTFRAME_BUTTONS 6
`endif
`ifndef CPS_VRAM
`define CPS_VRAM 
`endif
`ifndef JTFRAME_VZ80
`define JTFRAME_VZ80 
`endif
`ifndef CPS_SCANWAIT
`define CPS_SCANWAIT 
`endif
`ifndef CPS15_TV11
`define CPS15_TV11 
`endif

/* SPDX-FileCopyrightText: 2026 Jose Tejada Gomez
 * SPDX-License-Identifier: GPL-3.0-or-later
 * Date: 13-1-2020 */


// A[22:20]   Usage
// 000        OBJ
// 001        SCROLL 1
// 010        SCROLL 2
// 011        SCROLL 3
// 100        Star field

module jtcps1_gfx_mappers(
    input              clk,
    input              rst,

    input      [ 5:0]  game,
    input      [15:0]  bank_offset,
    input      [15:0]  bank_mask,

    input      [ 2:0]  layer,
    input      [ 9:0]  cin,    // pins 2-9, 11,13,15,17,18

    output reg [ 3:0]  offset,
    output reg [ 3:0]  mask,
    output reg         unmapped
);

localparam [2:0] OBJ=3'd0, SCR1=3'd1, SCR2=3'd2, SCR3=3'd3, STARS=3'd4;

reg  [ 3:0]  bank_a, bank_b;
reg          set_used;

wire [15:6] code = cin;

reg last_enable;
wire [3:0] eff_bank = set_used ? bank_b : bank_a;

always @(posedge clk, posedge rst) begin
    if( rst ) begin
        unmapped <= 1'b1;
        offset   <= 4'd0;
        mask     <= 4'd0;
    end else begin
        unmapped <= eff_bank==4'd0; // no bank was selected
        case ( eff_bank )
            4'b0001: { offset, mask } <= { bank_offset[ 3: 0], bank_mask[ 3: 0] };
            4'b0010: { offset, mask } <= { bank_offset[ 7: 4], bank_mask[ 7: 4] };
            4'b0100: { offset, mask } <= { bank_offset[11: 8], bank_mask[11: 8] };
            4'b1000: { offset, mask } <= { bank_offset[15:12], bank_mask[15:12] };
            default: { offset, mask } <= { 4'h0, 4'hf };
        endcase
    end
end

always @(posedge clk, posedge rst) begin
    if( rst ) begin
        bank_a   <= 4'd0;
        bank_b   <= 4'd0;
        set_used <= 1'b0;
    end else begin
        case( game )
            default: begin
                bank_a   <= 4'd1;
                bank_b   <= 4'd0;
                set_used <= 1'b0;
            end
            `ifndef CPS2
                `ifdef CPS15
                /* verilator lint_off CMPCONST */
                /* verilator lint_off WIDTH */
                `endif
                6'he: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */  ||
         ( layer==SCR1  /* max=7f*/ ) /* 0 - 1ffff */ ;
        // Bank 1 size 0x08000
        bank_a[1] <=  ( layer>=STARS  /* max=7f*/ ) /* 0 - 1ffff */  ||
         ( layer==SCR2  /* max=7f*/ ) /* 0 - 1ffff */  ||
         ( layer==SCR3  /* max=7f*/  && code[15:14]==2'b00 ) /* 0 - 1ffff */ ;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'hf: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */  ||
         ( layer==SCR1  /* max=7f*/ ) /* 0 - 1ffff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer>=STARS  /* max=7f*/ ) /* 0 - 1ffff */  ||
         ( layer==SCR2  /* max=7f*/ ) /* 0 - 1ffff */  ||
         ( layer==SCR3  /* max=7f*/  && code[15:14]==2'b00 ) /* 0 - 1ffff */ ;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'ha: begin
        // Bank 1 size 0x02000
        bank_a[1] <=  ( layer==SCR3  && code[13:7]>=7'h20 && code[13:7]<=7'h2f && code[15:14]==2'b00 ) /* 8000 - bfff */ ;
        // Bank 2 size 0x02000
        bank_a[2] <=  ( layer==OBJ   && code[15:9]>=7'h8 && code[15:9]<=7'hf) /* 2000 - 3fff */ ;
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==SCR2  /* max=7f*/ ) /* 0 - 1ffff */ 
        ||  ( layer==SCR1  /* max=7f*/ ) /* 0 - 1ffff */ 
        ||  ( layer==SCR3  /* max=7f*/  && code[15:14]==2'b00 ) /* 0 - 1ffff */ 
        ||  ( layer>=STARS  /* max=7f*/ ) /* 0 - 1ffff */  ||
         ( layer==OBJ   && code[15:9]<=7'h7) /* 0 - 1fff */ ;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h9: begin
        // Bank 0 size 0x04000
        bank_b[0] <=  ( layer==OBJ   && code[15:9]<=7'h7) /* 0 - 1fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h8 && code[15:10]<=6'hf) /* 2000 - 3fff */ ;
        // Bank 1 size 0x04000
        bank_b[1] <=  ( layer==SCR2  && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */ ;
        // Bank 2 size 0x02000
        bank_b[2] <=  ( layer==SCR3  /* max=7f*/  && code[15:14]==2'b00 ) /* 0 - 1ffff */ ;
        // Bank 3 size 0x02000
        bank_b[3] <=  ( layer==OBJ   && code[15:9]>=7'h8 && code[15:9]<=7'hf) /* 2000 - 3fff */ ;
        set_used  <= 1'b1;
    end
6'h8: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'h7) /* 0 - 1fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h8 && code[15:10]<=6'hb) /* 2000 - 2fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_a[1] <=  ( layer==SCR3  /* max=7f*/  && code[15:14]==2'b00 ) /* 0 - 1ffff */  ||
         ( layer==OBJ   && code[15:9]>=7'h8 && code[15:9]<=7'hf) /* 2000 - 3fff */ ;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h22: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer>=STARS  && code[15:10]<=6'h0) /* 0 - 3ff */  ||
         ( layer==OBJ   && code[15:9]<=7'h13) /* 0 - 4fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_a[1] <=  ( layer==SCR3  /* max=1f*/  && code[15:14]==2'b00 ) /* 0 - 7fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h1c /* max=1f*/ ) /* 7000 - 7fff */ ;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h21: begin
        // Bank 0 size 0x04000
        bank_b[0] <=  ( layer>=STARS  /* max=7f*/ ) /* 0 - 1ffff */  ||
         ( layer==OBJ   && code[15:9]<=7'hf) /* 0 - 3fff */ ;
        // Bank 1 size 0x04000
        bank_b[1] <=  ( layer==OBJ   && code[15:9]>=7'h10 && code[15:9]<=7'h13) /* 4000 - 4fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */ ;
        // Bank 2 size 0x04000
        bank_b[2] <=  ( layer==SCR3  && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 0 - 3fff */ ;
        // Bank 3 size 0x04000
        bank_b[3] <=  ( layer==SCR3  && code[13:7]>=7'h10 /* max=1f*/  && code[15:14]==2'b00 ) /* 4000 - 7fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h1c /* max=1f*/ ) /* 7000 - 7fff */ ;
        set_used  <= 1'b1;
    end
6'h24: begin
        // Bank 0 size 0x04000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'hf) /* 0 - 3fff */ ;
        // Bank 1 size 0x04000
        bank_a[1] <=  ( layer==OBJ   && code[15:9]>=7'h10 && code[15:9]<=7'h17) /* 4000 - 5fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h18 /* max=1f*/ ) /* 6000 - 7fff */ ;
        // Bank 2 size 0x04000
        bank_a[2] <=  ( layer==SCR3  && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 0 - 3fff */ ;
        // Bank 3 size 0x04000
        bank_a[3] <=  ( layer==SCR2  && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */ ;
        set_used  <= 1'b0;
    end
6'h29: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   && code[15:9]<=7'h13) /* 0 - 4fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h14 && code[13:7]<=7'h1b && code[15:14]==2'b00 ) /* 5000 - 6fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h1c /* max=1f*/ ) /* 7000 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer==SCR2  && code[15:9]<=7'hf) /* 0 - 3fff */ ;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h1e: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'h10) /* 0 - 43ff */  ||
         ( layer==SCR1  && code[15:10]>=6'h11 && code[15:10]<=6'h12) /* 4400 - 4bff */  ||
         ( layer==SCR3  && code[13:7]>=7'h13 && code[13:7]<=7'h17 && code[15:14]==2'b00 ) /* 4c00 - 5fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h18 /* max=1f*/ ) /* 6000 - 7fff */ ;
        bank_a[1] <= 1'b0;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h2a: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'h7) /* 0 - 1fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h8 && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 2000 - 3fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h10 && code[15:10]<=6'h11) /* 4000 - 47ff */  ||
         ( layer==SCR2  && code[15:9]>=7'h12 /* max=1f*/ ) /* 4800 - 7fff */ ;
        bank_a[1] <= 1'b0;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h1: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   && code[15:9]<=7'hb) /* 0 - 2fff */  ||
         ( layer==SCR1  && code[15:10]>=6'hc && code[15:10]<=6'hf) /* 3000 - 3fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h10 && code[15:9]<=7'h17) /* 4000 - 5fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h18 /* max=1f*/  && code[15:14]==2'b00 ) /* 6000 - 7fff */ ;
        bank_b[1] <= 1'b0;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h0: begin
        // Bank 0 size 0x04000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'hb) /* 0 - 2fff */  ||
         ( layer==SCR1  && code[15:10]>=6'hc && code[15:10]<=6'hf) /* 3000 - 3fff */ ;
        // Bank 1 size 0x04000
        bank_a[1] <=  ( layer==SCR2  && code[15:9]>=7'h10 && code[15:9]<=7'h17) /* 4000 - 5fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h18 /* max=1f*/  && code[15:14]==2'b00 ) /* 6000 - 7fff */ ;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h13: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==SCR1  && code[15:10]<=6'h2) /* 0 - bff */  ||
         ( layer==SCR2  && code[15:9]>=7'h3 && code[15:9]<=7'he) /* c00 - 3bff */  ||
         ( layer==SCR3  && code[13:7]>=7'hf && code[13:7]<=7'h12 && code[15:14]==2'b00 ) /* 3c00 - 4bff */  ||
         ( layer==OBJ   && code[15:9]>=7'h13 /* max=1f*/ ) /* 4c00 - 7fff */ ;
        // Bank 1 size 0x04000
        bank_b[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h29) /* 8000 - a7ff */  ||
         ( layer==SCR2  && code[15:9]>=7'h2a && code[15:9]<=7'h2d) /* a800 - b7ff */  ||
         ( layer==SCR3  && code[13:7]>=7'h2e && code[13:7]<=7'h2f && code[15:14]==2'b00 ) /* b800 - bfff */ ;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h11: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   && code[15:9]<=7'hf) /* 0 - 3fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h10 && code[15:10]<=6'h13) /* 4000 - 4fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h14 && code[15:9]<=7'h1b) /* 5000 - 6fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h1c /* max=1f*/  && code[15:14]==2'b00 ) /* 7000 - 7fff */ ;
        bank_b[1] <= 1'b0;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h6: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'hb) /* 0 - 2fff */  ||
         ( layer==SCR1  && code[15:10]>=6'hc && code[15:10]<=6'hf) /* 3000 - 3fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h10 && code[15:9]<=7'h1b) /* 4000 - 6fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h1c /* max=1f*/  && code[15:14]==2'b00 ) /* 7000 - 7fff */ ;
        bank_a[1] <= 1'b0;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h12: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'hf) /* 0 - 3fff */  ||
         ( layer==SCR2  && code[15:9]<=7'hf) /* 0 - 3fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h10 && code[15:10]<=6'h11) /* 4000 - 47ff */  ||
         ( layer==OBJ   && code[15:9]>=7'h12 && code[15:9]<=7'h19) /* 4800 - 67ff */  ||
         ( layer==SCR2  && code[15:9]>=7'h12 && code[15:9]<=7'h19) /* 4800 - 67ff */  ||
         ( layer==SCR3  && code[13:7]>=7'h1a /* max=1f*/  && code[15:14]==2'b00 ) /* 6800 - 7fff */ ;
        bank_a[1] <= 1'b0;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h3: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   && code[15:9]<=7'hb) /* 0 - 2fff */  ||
         ( layer==SCR2  && code[15:9]<=7'hb) /* 0 - 2fff */  ||
         ( layer==SCR3  && code[13:7]>=7'hc && code[13:7]<=7'h13 && code[15:14]==2'b00 ) /* 3000 - 4fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h14 && code[15:10]<=6'h15) /* 5000 - 57ff */  ||
         ( layer==OBJ   && code[15:9]>=7'h16 /* max=1f*/ ) /* 5800 - 7fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h16 /* max=1f*/ ) /* 5800 - 7fff */ ;
        bank_b[1] <= 1'b0;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h2: begin
        // Bank 0 size 0x04000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'hb) /* 0 - 2fff */  ||
         ( layer==SCR2  && code[15:9]<=7'hb) /* 0 - 2fff */  ||
         ( layer==SCR3  && code[13:7]>=7'hc && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 3000 - 3fff */ ;
        // Bank 1 size 0x04000
        bank_a[1] <=  ( layer==SCR3  && code[13:7]>=7'h10 && code[13:7]<=7'h13 && code[15:14]==2'b00 ) /* 4000 - 4fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h14 && code[15:10]<=6'h15) /* 5000 - 57ff */  ||
         ( layer==OBJ   && code[15:9]>=7'h16 /* max=1f*/ ) /* 5800 - 7fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h16 /* max=1f*/ ) /* 5800 - 7fff */ ;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h23: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ ;
        // Bank 2 size 0x08000
        bank_b[2] <=  ( layer==OBJ   && code[15:9]>=7'h40 && code[15:9]<=7'h47) /* 10000 - 11fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h8 && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 2000 - 3fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h10 && code[15:10]<=6'h13) /* 4000 - 4fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h14 /* max=1f*/ ) /* 5000 - 7fff */ ;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h1d: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   && code[15:9]<=7'h14) /* 0 - 53ff */  ||
         ( layer==SCR1  && code[15:10]>=6'h15 && code[15:10]<=6'h1b) /* 5400 - 6fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h1c /* max=1f*/  && code[15:14]==2'b00 ) /* 7000 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer==SCR3  && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 0 - 3fff */  ||
         ( layer==SCR2  && code[15:9]>=7'ha /* max=1f*/ ) /* 2800 - 7fff */  ||
         ( layer==OBJ   && code[15:9]>=7'h15 /* max=1f*/ ) /* 5400 - 7fff */ ;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h1c: begin
        // Bank 0 size 0x04000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'hf) /* 0 - 3fff */ ;
        // Bank 1 size 0x04000
        bank_a[1] <=  ( layer==OBJ   && code[15:9]>=7'h10 && code[15:9]<=7'h14) /* 4000 - 53ff */  ||
         ( layer==SCR1  && code[15:10]>=6'h15 && code[15:10]<=6'h1b) /* 5400 - 6fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h1c /* max=1f*/  && code[15:14]==2'b00 ) /* 7000 - 7fff */ ;
        // Bank 2 size 0x04000
        bank_a[2] <=  ( layer==SCR3  && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 0 - 3fff */  ||
         ( layer==SCR2  && code[15:9]>=7'ha && code[15:9]<=7'hf) /* 2800 - 3fff */ ;
        // Bank 3 size 0x04000
        bank_a[3] <=  ( layer==SCR2  && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */  ||
         ( layer==OBJ   && code[15:9]>=7'h15 /* max=1f*/ ) /* 5400 - 7fff */ ;
        set_used  <= 1'b0;
    end
6'hb: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h23) /* 8000 - 8fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h24 && code[15:9]<=7'h2f) /* 9000 - bfff */  ||
         ( layer==SCR1  && code[15:10]>=6'h30 && code[15:10]<=6'h35) /* c000 - d7ff */  ||
         ( layer==SCR3  && code[13:7]>=7'h36 && code[13:7]<=7'h3f && code[15:14]==2'b00 ) /* d800 - ffff */ ;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h4: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */  ||
         ( layer==SCR2  /* max=1f*/ ) /* 0 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_a[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */  ||
         ( layer==SCR1  && code[15:10]>=6'h20 /* max=3f*/ ) /* 8000 - ffff */  ||
         ( layer==SCR2  && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */  ||
         ( layer==SCR3  && code[13:7]>=7'h20 && code[13:7]<=7'h3f && code[15:14]==2'b00 ) /* 8000 - ffff */ ;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'hd: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */  ||
         ( layer==SCR2  /* max=1f*/ ) /* 0 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer==SCR1  && code[15:10]>=6'h20 && code[15:10]<=6'h27) /* 8000 - 9fff */  ||
         ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h33) /* 8000 - cfff */  ||
         ( layer==SCR2  && code[15:9]>=7'h20 && code[15:9]<=7'h33) /* 8000 - cfff */  ||
         ( layer==SCR3  && code[13:7]>=7'h34 && code[13:7]<=7'h3f && code[15:14]==2'b00 ) /* d000 - ffff */ ;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h16: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'hb) /* 0 - 2fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h1c /* max=1f*/ ) /* 7000 - 7fff */  ||
         ( layer==SCR3  && code[13:7]>=7'hc && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 3000 - 3fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h10 && code[15:9]<=7'h1b) /* 4000 - 6fff */ ;
        bank_a[1] <= 1'b0;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h1f: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ ;
        // Bank 2 size 0x08000
        bank_b[2] <=  ( layer==OBJ   && code[15:9]>=7'h40 && code[15:9]<=7'h47) /* 10000 - 11fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h8 && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 2000 - 3fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h10 && code[15:10]<=6'h13) /* 4000 - 4fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h14 /* max=1f*/ ) /* 5000 - 7fff */ ;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h28: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */ 
        ||  ( layer==SCR2  /* max=1f*/ ) /* 0 - 7fff */ 
        ||  ( layer==SCR1  /* max=1f*/ ) /* 0 - 7fff */ 
        ||  ( layer==SCR3  /* max=1f*/  && code[15:14]==2'b00 ) /* 0 - 7fff */ ;
        bank_a[1] <= 1'b0;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h27: begin
        // Bank 0 size 0x04000
        bank_b[0] <=  ( layer==OBJ   && code[15:9]<=7'hf) /* 0 - 3fff */ 
        ||  ( layer==SCR2  && code[15:9]<=7'hf) /* 0 - 3fff */ 
        ||  ( layer==SCR1  && code[15:10]<=6'hf) /* 0 - 3fff */ 
        ||  ( layer==SCR3  && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 0 - 3fff */ ;
        // Bank 1 size 0x04000
        bank_b[1] <=  ( layer==OBJ   && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */ 
        ||  ( layer==SCR1  && code[15:10]>=6'h10 /* max=1f*/ ) /* 4000 - 7fff */ 
        ||  ( layer==SCR3  && code[13:7]>=7'h10 /* max=1f*/  && code[15:14]==2'b00 ) /* 4000 - 7fff */ ;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h18: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'h1b) /* 0 - 6fff */ 
        ||  ( layer==SCR2  && code[15:9]<=7'h1b) /* 0 - 6fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h1c && code[13:7]<=7'h1d && code[15:14]==2'b00 ) /* 7000 - 77ff */  ||
         ( layer==SCR1  && code[15:10]>=6'h1e /* max=1f*/ ) /* 7800 - 7fff */ ;
        bank_a[1] <= 1'b0;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h25: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */ 
        ||  ( layer==SCR2  /* max=1f*/ ) /* 0 - 7fff */ 
        ||  ( layer==SCR1  /* max=1f*/ ) /* 0 - 7fff */ 
        ||  ( layer==SCR3  /* max=1f*/  && code[15:14]==2'b00 ) /* 0 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ 
        ||  ( layer==SCR1  && code[15:10]>=6'h20 /* max=3f*/ ) /* 8000 - ffff */ 
        ||  ( layer==SCR3  && code[13:7]>=7'h20 && code[13:7]<=7'h3f && code[15:14]==2'b00 ) /* 8000 - ffff */ ;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h5: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==SCR1  && code[15:10]<=6'h3) /* 0 - fff */  ||
         ( layer==OBJ   && code[15:9]>=7'h4 /* max=1f*/ ) /* 1000 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h37) /* 8000 - dfff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h20 && code[15:9]<=7'h37) /* 8000 - dfff */  ||
         ( layer==SCR3  && code[13:7]>=7'h38 && code[13:7]<=7'h3f && code[15:14]==2'b00 ) /* e000 - ffff */ ;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h17: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==SCR1  && code[15:10]<=6'h3) /* 0 - fff */  ||
         ( layer==OBJ   && code[15:9]>=7'h4 /* max=1f*/ ) /* 1000 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h36) /* 8000 - dbff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h20 && code[15:9]<=7'h36) /* 8000 - dbff */  ||
         ( layer==SCR3  && code[13:7]>=7'h37 && code[13:7]<=7'h3f && code[15:14]==2'b00 ) /* dc00 - ffff */ ;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h10: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==SCR1  && code[15:10]<=6'h3) /* 0 - fff */  ||
         ( layer==OBJ   && code[15:9]>=7'h4 /* max=1f*/ ) /* 1000 - 7fff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h4 /* max=1f*/ ) /* 1000 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_a[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ ;
        // Bank 2 size 0x08000
        bank_a[2] <=  ( layer==OBJ   && code[15:9]>=7'h40 && code[15:9]<=7'h59) /* 10000 - 167ff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h40 && code[15:9]<=7'h59) /* 10000 - 167ff */  ||
         ( layer==SCR3  && code[13:7]>=7'h5a && code[13:7]<=7'h5f && code[15:14]==2'b00 ) /* 16800 - 17fff */ ;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h20: begin
        // Bank 0 size 0x20000
        bank_a[0] <=  ( layer==OBJ   /* max=7f*/ ) /* 0 - 1ffff */ 
        ||  ( layer==SCR2  /* max=7f*/ ) /* 0 - 1ffff */ 
        ||  ( layer==SCR1  /* max=7f*/ ) /* 0 - 1ffff */ 
        ||  ( layer==SCR3  /* max=7f*/  && code[15:14]==2'b00 ) /* 0 - 1ffff */ ;
        bank_a[1] <= 1'b0;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h1a: begin
        // Bank 0 size 0x04000
        bank_a[0] <=  ( layer==OBJ   && code[15:9]<=7'hf) /* 0 - 3fff */  ||
         ( layer==SCR1  && code[15:10]<=6'hf) /* 0 - 3fff */  ||
         ( layer==SCR2  && code[15:9]<=7'hf) /* 0 - 3fff */  ||
         ( layer==SCR3  && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 0 - 3fff */ ;
        bank_a[1] <= 1'b0;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h19: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==SCR1  && code[15:10]<=6'h1) /* 0 - 7ff */  ||
         ( layer==SCR3  && code[13:7]>=7'h2 && code[13:7]<=7'h7 && code[15:14]==2'b00 ) /* 800 - 1fff */  ||
         ( layer==OBJ   && code[15:9]>=7'h8 /* max=1f*/ ) /* 2000 - 7fff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h8 /* max=1f*/ ) /* 2000 - 7fff */ ;
        bank_b[1] <= 1'b0;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h26: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==SCR1  && code[15:10]<=6'h3) /* 0 - fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h4 && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 1000 - 3fff */  ||
         ( layer==OBJ   && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_a[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ ;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h1b: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */ 
        ||  ( layer==SCR2  /* max=1f*/ ) /* 0 - 7fff */ 
        ||  ( layer==SCR1  /* max=1f*/ ) /* 0 - 7fff */ 
        ||  ( layer==SCR3  /* max=1f*/  && code[15:14]==2'b00 ) /* 0 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_b[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ 
        ||  ( layer==SCR1  && code[15:10]>=6'h20 /* max=3f*/ ) /* 8000 - ffff */ 
        ||  ( layer==SCR3  && code[13:7]>=7'h20 && code[13:7]<=7'h3f && code[15:14]==2'b00 ) /* 8000 - ffff */ ;
        // Bank 2 size 0x08000
        bank_b[2] <=  ( layer==OBJ   && code[15:9]>=7'h40 && code[15:9]<=7'h5f) /* 10000 - 17fff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h40 && code[15:9]<=7'h5f) /* 10000 - 17fff */ 
        ||  ( layer==SCR3  && code[13:7]>=7'h40 && code[13:7]<=7'h5f && code[15:14]==2'b00 ) /* 10000 - 17fff */ ;
        // Bank 3 size 0x08000
        bank_b[3] <=  ( layer==OBJ   && code[15:9]>=7'h60 /* max=7f*/ ) /* 18000 - 1ffff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h60 /* max=7f*/ ) /* 18000 - 1ffff */ 
        ||  ( layer==SCR3  && code[13:7]>=7'h60 /* max=7f*/  && code[15:14]==2'b00 ) /* 18000 - 1ffff */ ;
        set_used  <= 1'b1;
    end
6'h15: begin
        // Bank 0 size 0x08000
        bank_b[0] <=  ( layer==SCR1  && code[15:10]<=6'h3) /* 0 - fff */  ||
         ( layer==OBJ   && code[15:9]>=7'h4 && code[15:9]<=7'h17) /* 1000 - 5fff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h4 && code[15:9]<=7'h17) /* 1000 - 5fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h18 /* max=1f*/  && code[15:14]==2'b00 ) /* 6000 - 7fff */ ;
        bank_b[1] <= 1'b0;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'h14: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */ 
        ||  ( layer==SCR2  /* max=1f*/ ) /* 0 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_a[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h27) /* 8000 - 9fff */ 
        ||  ( layer==SCR2  && code[15:9]>=7'h20 && code[15:9]<=7'h27) /* 8000 - 9fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h28 && code[15:10]<=6'h2f) /* a000 - bfff */  ||
         ( layer==SCR3  && code[13:7]>=7'h30 && code[13:7]<=7'h3f && code[15:14]==2'b00 ) /* c000 - ffff */ ;
        bank_a[2] <= 1'b0;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end
6'h7: begin
        // Bank 1 size 0x20000
        bank_b[1] <=  ( layer==SCR2  /* max=7f*/ ) /* 0 - 1ffff */ 
        ||  ( layer==SCR1  /* max=7f*/ ) /* 0 - 1ffff */ 
        ||  ( layer==SCR3  /* max=7f*/  && code[15:14]==2'b00 ) /* 0 - 1ffff */ ;
        bank_b[0] <= 1'b0;
        bank_b[2] <= 1'b0;
        bank_b[3] <= 1'b0;
        set_used  <= 1'b1;
    end
6'hc: begin
        // Bank 0 size 0x08000
        bank_a[0] <=  ( layer==OBJ   /* max=1f*/ ) /* 0 - 7fff */ ;
        // Bank 1 size 0x08000
        bank_a[1] <=  ( layer==OBJ   && code[15:9]>=7'h20 && code[15:9]<=7'h3f) /* 8000 - ffff */ ;
        // Bank 2 size 0x08000
        bank_a[2] <=  ( layer==OBJ   && code[15:9]>=7'h40 && code[15:9]<=7'h5f) /* 10000 - 17fff */  ||
         ( layer==SCR2  && code[15:9]>=7'h10 /* max=1f*/ ) /* 4000 - 7fff */  ||
         ( layer==SCR1  && code[15:10]>=6'h4 && code[15:10]<=6'h7) /* 1000 - 1fff */  ||
         ( layer==SCR3  && code[13:7]>=7'h8 && code[13:7]<=7'hf && code[15:14]==2'b00 ) /* 2000 - 3fff */ ;
        bank_a[3] <= 1'b0;
        set_used  <= 1'b0;
    end

                /* verilator lint_on CMPCONST */
                /* verilator lint_on WIDTH */
            `endif
        endcase
    end
end


endmodule
