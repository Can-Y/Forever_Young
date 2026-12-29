// NeoGeo logic definition
// Copyright (C) 2018 Sean Gonsalves
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

// Z80 CPU plug into TV80 core

module cpu_z80(
	input CLK,
	input CLK4P_EN,
	input CLK4N_EN,
	input nRESET,
	input [7:0] SDD_IN,
	output [7:0] SDD_OUT,
	output [15:0] SDA,
	output wire nIORQ,
	output nMREQ,
	output wire nRD, nWR,
	input nBUSRQ,
	output nBUSAK,
	input nINT, nNMI, nWAIT
);

	wire RFSH_n, MREQ_n;
	assign nMREQ = MREQ_n | ~RFSH_n;

	// T80pa Mode=0. VHDL defaults are explicit on the Verilog boundary.
    neo_t80pa cpu(
		.out0(1'b0), .r800_mode(1'b0), .dirset(1'b0), .dir(212'b0),
        .reset_n(nRESET),
		.clk(CLK),
		.cen_p(CLK4P_EN),
		.cen_n(CLK4N_EN),
		.wait_n(nWAIT),
		.int_n(nINT),
		.nmi_n(nNMI),
		.mreq_n(MREQ_n),
		.iorq_n(nIORQ),
		.rd_n(nRD),
		.wr_n(nWR),
		.rfsh_n(RFSH_n),
		.busrq_n(nBUSRQ),
		.busak_n(nBUSAK),
		.a(SDA),
		.di(SDD_IN),
		.dout(SDD_OUT)
	);

endmodule
