// AX7020 multi-mapper platform adaptation of the MiSTer NES cart_top interface.
// Derived from MiSTer NES cart.sv and generic.sv; GPL-3.0-or-later.
// Original source and notices: ../NES_MiSTer_route/COPYING and rtl/cart.sv.
module cart_top (
	input             clk,
	input             ce,             // M2
	input             cpu_ce,         // CPU Phi1 clock (several mappers use m2 inverted)
	input             paused,         // This indicates the core is paused so anything using the master clock won't get messed up
	input             reset,
	input             vs_mode,        // Vs. motherboard memory configuration
	input      [63:0] flags,          // Misc flags from ines header {prg_size(3), chr_size(3), mapper(8)}
	input      [15:0] prg_ain,        // Better known as "CPU Address in"
	output reg [24:0] prg_aout,       // PRG Input / Output Address Lines ([25:22] extended Lines [Misc ROM])
	input             prg_read,       // PRG Read / write signals
	input             prg_write,
	input       [7:0] prg_din,        // CPU Data In
	output reg  [7:0] prg_dout,       // CPU Data Out
	input       [7:0] prg_from_ram,   // PRG Data from RAM
	output reg        prg_allow,      // PRG Allow write access
	output reg        prg_bus_write,  // PRG Data Driven
	output reg        prg_conflict,   // PRG Data is ROM & prg_din
	output reg        has_savestate,  // mapper supports savestates
	output reg        prg_conflict_d0,   // PRG Data is ROM & (prg_din | 1)
	output reg        has_flashsaves, // Homebrew mapper that saves to PRG-ROM in flash memory
	input       [9:0] prg_mask,       // PRG Mask for SDRAM translation
	input       [9:0] chr_mask,       // CHR Mask for SDRAM translation
	input             chr_ex,         // chr_addr is from an extra sprite read if high
	input             chr_read,       // Read from CHR
	input             chr_write,      // Write to CHR
	input       [7:0] chr_din,        // PPU Data In
	input      [13:0] chr_ain_orig,   // Better known as "PPU Address in"
	input      [13:0] chr_ain_ex,     // Address for extra sprite fetches
	output reg [21:0] chr_aout,       // CHR Input / Output Address Lines
	output reg  [7:0] chr_dout,       // Value to override CHR data with
	output reg        has_chr_dout,   // True if CHR data should be overridden
	output reg        chr_allow,      // CHR Allow write
	output reg        vram_a10,       // CHR Value for A10 address line
	output reg        vram_ce,        // CHR True if the address should be routed to the internal 2kB VRAM.
	output reg [17:0] mapper_addr,
	input       [7:0] mapper_data_in,
	output reg  [7:0] mapper_data_out,
	output reg        mapper_prg_write,
	output reg        mapper_ovr,
	output reg        irq,
	input      [15:0] audio_in,
	output reg [15:0] audio,          // External Audio
	output reg  [1:0] diskside,
	input             fds_busy,       // FDS Disk Swap Busy
	input             fds_eject,      // FDS Disk Swap Pause
	input             fds_auto_eject, // FDS Auto Swap Enabled
	input       [1:0] max_diskside,   // FDS disk side count
	input             fds_fast,       // FDS disk access speed
	// savestates              
	input       [63:0]  SaveStateBus_Din,
	input       [ 9:0]  SaveStateBus_Adr,
	input               SaveStateBus_wren,
	input               SaveStateBus_rst,
	input               SaveStateBus_load,
	output      [63:0]  SaveStateBus_Dout,
	
	input         Savestate_MAPRAMactive,     
	input  [12:0] Savestate_MAPRAMAddr,     
	input         Savestate_MAPRAMRdEn,    
	input         Savestate_MAPRAMWrEn,    
	input  [7:0]  Savestate_MAPRAMWriteData,
	output [7:0]  Savestate_MAPRAMReadData
);

wire [13:0] chr_ain=chr_ex?chr_ain_ex:chr_ain_orig;
wire [21:0] pa1,pa2,pa4,ca1,ca2,ca4;wire [7:0] pd1,pd2,pd4,cd2;wire allow1,allow2,allow4,caw1,caw2,caw4,v10_1,v10_2,v10_4,vc1,vc2,vc4,irq1,irq2,irq4;wire [15:0] ao1,ao2,ao4,fo1,fo2,fo4;wire [63:0] ss1,ss2,ss4;
// Decode once for both the synchronous mapper reset and the bus mux.
reg select_discrete, select_mmc3;
always @* begin
 select_discrete = 0;
 select_mmc3 = 0;
 case (flags[7:0])
  2,3,7,11,30,34,66,70,78,87,94,97,140,152,180: select_discrete = 1;
  4,33,48,76,88,95,118,206: select_mmc3 = 1;
  default: ;
 endcase
end
wire en1=(flags[7:0]==1)&&!reset, en2=select_discrete&&!reset, en4=select_mmc3&&!reset;
wire [21:0] pa18,ca18;wire [7:0] pd18;wire allow18,caw18,v10_18,vc18,irq18;wire [15:0] ao18,fo18;wire [63:0] ss18;
wire en18=(flags[7:0]==18)&&!reset;
Mapper18 u_mapper18(.clk(clk),.ce(ce),.enable(en18),.flags(flags[31:0]),.prg_ain(prg_ain),.prg_aout_b(pa18),.prg_read(prg_read),.prg_write(prg_write),.prg_din(prg_din),.prg_dout_b(pd18),.prg_allow_b(allow18),.chr_ain(chr_ain),.chr_aout_b(ca18),.chr_read(chr_read),.chr_allow_b(caw18),.vram_a10_b(v10_18),.vram_ce_b(vc18),.irq_b(irq18),.audio_in(audio_in),.audio_b(ao18),.flags_out_b(fo18),.SaveStateBus_Din(SaveStateBus_Din),.SaveStateBus_Adr(SaveStateBus_Adr),.SaveStateBus_wren(SaveStateBus_wren),.SaveStateBus_rst(SaveStateBus_rst),.SaveStateBus_load(SaveStateBus_load),.SaveStateBus_Dout(ss18));
MMC1 u_mmc1(.clk(clk),.ce(ce),.enable(en1),.flags(flags),.prg_ain(prg_ain),.prg_aout_b(pa1),.prg_read(prg_read),.prg_write(prg_write),.prg_din(prg_din),.prg_dout_b(pd1),.prg_allow_b(allow1),.chr_ain(chr_ain),.chr_aout_b(ca1),.chr_read(chr_read),.chr_allow_b(caw1),.vram_a10_b(v10_1),.vram_ce_b(vc1),.irq_b(irq1),.audio_in(audio_in),.audio_b(ao1),.flags_out_b(fo1),.SaveStateBus_Din(SaveStateBus_Din),.SaveStateBus_Adr(SaveStateBus_Adr),.SaveStateBus_wren(SaveStateBus_wren),.SaveStateBus_rst(SaveStateBus_rst),.SaveStateBus_load(SaveStateBus_load),.SaveStateBus_Dout(ss1));
Mapper28 u_mapper2(.clk(clk),.ce(ce),.enable(en2),.flags(flags),.prg_ain(prg_ain),.prg_aout_b(pa2),.prg_read(prg_read),.prg_write(prg_write),.prg_din(prg_din),.prg_dout_b(pd2),.prg_allow_b(allow2),.chr_ain(chr_ain),.chr_aout_b(ca2),.chr_dout_b(cd2),.chr_read(chr_read),.chr_allow_b(caw2),.vram_a10_b(v10_2),.vram_ce_b(vc2),.irq_b(irq2),.audio_in(audio_in),.audio_b(ao2),.flags_out_b(fo2),.SaveStateBus_Din(SaveStateBus_Din),.SaveStateBus_Adr(SaveStateBus_Adr),.SaveStateBus_wren(SaveStateBus_wren),.SaveStateBus_rst(SaveStateBus_rst),.SaveStateBus_load(SaveStateBus_load),.SaveStateBus_Dout(ss2));
// Namco 108 variants have bank registers only. Ignore MMC3 RAM/IRQ writes.
wire namco_banks_only = flags[7:0]==76 || flags[7:0]==88 || flags[7:0]==95;
wire mmc3_write = prg_write && (!namco_banks_only || prg_ain[15:13]==3'b100);
MMC3 u_mmc3(.clk(clk),.ce(ce),.enable(en4),.flags(flags[31:0]),.prg_ain(prg_ain),.prg_aout_b(pa4),.prg_read(prg_read),.prg_write(mmc3_write),.prg_din(prg_din),.prg_dout_b(pd4),.prg_allow_b(allow4),.chr_ain(chr_ain),.chr_read(chr_read),.chr_aout_b(ca4),.chr_allow_b(caw4),.vram_a10_b(v10_4),.vram_ce_b(vc4),.irq_b(irq4),.audio_in(audio_in),.audio_b(ao4),.flags_out_b(fo4),.chr_ain_o(chr_ain_orig),.m2_inv(cpu_ce),.paused(paused),.SaveStateBus_Din(SaveStateBus_Din),.SaveStateBus_Adr(SaveStateBus_Adr),.SaveStateBus_wren(SaveStateBus_wren),.SaveStateBus_rst(SaveStateBus_rst),.SaveStateBus_load(SaveStateBus_load),.SaveStateBus_Dout(ss4));
assign SaveStateBus_Dout=ss1|ss2|ss4|ss18;assign Savestate_MAPRAMReadData=0;
reg [21:0] p,c;reg [15:0] fo;
always @* begin
 p={7'b0,prg_ain[14:0]};c={9'b100000000,chr_ain[12:0]};prg_allow=prg_ain[15]&&!prg_write;chr_allow=flags[15];vram_ce=chr_ain[13];vram_a10=flags[14]?chr_ain[10]:chr_ain[11];prg_dout=8'hff;chr_dout=0;irq=0;audio={1'b0,audio_in[15:1]};fo=0;
 case (1'b1)
  (flags[7:0]==1): begin p=pa1;c=ca1;prg_allow=allow1;chr_allow=caw1;vram_a10=v10_1;vram_ce=vc1;prg_dout=pd1;irq=irq1;audio=ao1;fo=fo1;end
  select_discrete: begin p=pa2;c=ca2;prg_allow=allow2;chr_allow=caw2;vram_a10=v10_2;vram_ce=vc2;prg_dout=pd2;chr_dout=cd2;irq=irq2;audio=ao2;fo=fo2;end
  select_mmc3: begin p=pa4;c=ca4;prg_allow=allow4;chr_allow=caw4;vram_a10=v10_4;vram_ce=vc4;prg_dout=pd4;irq=irq4;audio=ao4;fo=fo4;
    if(flags[7:0]==206 && flags[23] && prg_ain[15])p={7'b0,prg_ain[14:0]};end
  (flags[7:0]==18): begin p=pa18;c=ca18;prg_allow=allow18;chr_allow=caw18;vram_a10=v10_18;vram_ce=vc18;prg_dout=pd18;irq=irq18;audio=ao18;fo=fo18;end
  default: if(prg_ain[15:13]==3'b011)begin p=22'h3c0000|{9'b0,prg_ain[12:0]};prg_allow=1;end
 endcase
 prg_aout={3'b0,p};chr_aout=c;
 if(!p[21])prg_aout[20:11]=p[20:11]&prg_mask;
 if(c[21:20]==2'b10)chr_aout[19:11]=c[19:11]&chr_mask[8:0];
 if(vram_ce)chr_aout={11'b11101000000,vram_a10,chr_ain[9:0]};
 if(prg_ain<16'h2000)begin prg_aout={3'b0,11'b11100000000,prg_ain[10:0]};prg_allow=1;end
 has_chr_dout=fo[0];prg_bus_write=fo[1];prg_conflict=fo[2];has_savestate=fo[3];prg_conflict_d0=fo[4];has_flashsaves=fo[5];
 mapper_addr=0;mapper_data_out=0;mapper_prg_write=0;mapper_ovr=0;diskside=0;
end
endmodule
