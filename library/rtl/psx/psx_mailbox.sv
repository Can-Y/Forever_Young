`timescale 1ns/1ps
// Core-side endpoint for the TV11 async mailbox (clk1x domain).
// Coordinates safe halt/quiesce of both AXI3 HP bridges and the video capture
// path, configures BIOS base/size and PSX runtime flags, and carries pad state.
module psx_mailbox #(
   parameter [31:0] BIOS_BASE_ADDR = 32'h0860_0000,
   parameter [31:0] BIOS_BYTES     = 32'h0008_0000,
   parameter integer BIOS_SLOTS    = 4
) (
   input  wire         clk,
   input  wire         reset,
   input  wire         cmd_valid,
   output wire         cmd_ready,
   input  wire [15:0]  cmd_seq,
   input  wire [7:0]   cmd_opcode,
   input  wire [31:0]  cmd_addr,
   input  wire [31:0]  cmd_data,
   input  wire [3:0]   cmd_strb,
   output reg          rsp_valid,
   input  wire         rsp_ready,
   output reg  [15:0]  rsp_seq,
   output reg  [7:0]   rsp_code,
   output reg  [31:0]  rsp_data,

   input  wire         halted,
   input  wire         running,
   input  wire [31:0]  video_counts, video_size, video_health, captured_size,
   input  wire         cd_req, card_dirty,
   input  wire [31:0]  cd_lba,
   output reg          cd_ack, toc_write, pause_req,
   output reg [1:0]    cards,
   output reg [8:0]    toc_addr,
   output reg [31:0]   toc_data,
   output wire         cd_write,
   output wire [15:0]  cd_data,
   input  wire         ram_fault,
   input  wire         vram_fault,
   input  wire         video_fault,
   input  wire         fatal_fault,
   input  wire         ram_drained,
   input  wire         vram_drained,
   input  wire [3:0]   ram_fcode,
   input  wire [3:0]   vram_fcode,

   output reg          halt,
   output reg          soft_reset_pulse,
   output reg  [1:0]   bios_region,
   output reg          has_cd,
   output reg          fastboot,
   output reg          spu_on,
   output reg          is_pal,
   output reg          load_exe,
   output reg          pad_ds1,
   output reg  [127:0] pads
);
   localparam [31:0] MAX_BIOS_END = BIOS_BASE_ADDR + (BIOS_BYTES * BIOS_SLOTS);
   reg waiting, configured, clean, retired;
   reg [3:0] latched;
   wire [3:0] errors = latched | {fatal_fault, video_fault, vram_fault, ram_fault};
   wire failed = |errors;
   // All media signals are synchronous to clk1x. A sector is 294 groups
   // of four little-endian halfwords. Hold ACK until the final write.
   reg [8:0] groups_left;
   reg [2:0] halves;
   reg [63:0] payload;
   assign cd_write = halves != 0;
   assign cd_data = payload[15:0];
   assign cmd_ready = !reset && !rsp_valid && !waiting && !cd_write;

   always @(posedge clk) begin
      if (reset) begin
         retired          <= 1'b0;
         latched          <= 4'd0;
         cd_ack <= 0;
         halves <= 0;
         groups_left <= 0;
         toc_write <= 0;
         cards <= 0;
         pause_req <= 0;
         rsp_valid        <= 1'b0;
         waiting          <= 1'b0;
         halt             <= 1'b1;
         soft_reset_pulse <= 1'b0;
         configured       <= 1'b0;
         clean            <= 1'b0;
         bios_region      <= 2'd0;
         has_cd           <= 1'b0;
         fastboot         <= 1'b0;
         spu_on           <= 1'b1;
         is_pal           <= 1'b0;
         load_exe         <= 1'b0;
         pad_ds1          <= 1'b0;
         pads             <= 128'd0;
         rsp_code         <= 8'd0;
         rsp_data         <= 32'd0;
         rsp_seq          <= 16'd0;
      end else begin
         soft_reset_pulse <= 1'b0;
         latched <= errors;
         toc_write <= 0;
         if (halt || soft_reset_pulse || failed) begin
            cd_ack <= 0;
            halves <= 0;
            groups_left <= 0;
            pause_req <= 0;
         end else if (cd_write) begin
            payload <= payload >> 16;
            halves <= halves - 1'b1;
            if (halves == 1 && groups_left == 0) cd_ack <= 0;
         end
         if (rsp_valid && rsp_ready) rsp_valid <= 1'b0;
         if (waiting && halted) begin
            waiting   <= 1'b0;
            rsp_valid <= 1'b1;
         end
         if (cmd_ready && cmd_valid) begin
            rsp_seq   <= cmd_seq;
            rsp_code  <= 8'd0;
            rsp_data  <= 32'd0;
            rsp_valid <= 1'b1;
            case (cmd_opcode)
               // Status query
               8'd1: rsp_data <= {20'd0, has_cd, bios_region, errors, clean, running, configured, halted};
               // Halt and wait for HP1+HP2 drain + video abort_ack
               8'd2: begin
                  halt       <= 1'b1;
                  // Halt after start is terminal. A new lease reloads the PL.
                  if (!halt) retired <= 1;
                  waiting    <= 1'b1;
                  rsp_valid  <= 1'b0;
                  pads       <= 128'd0;
                  clean      <= 1'b0;
                  configured <= 1'b0;
               end
               // Configure BIOS slot (base=0x08600000 + slot*512KiB, len=512KiB)
               8'd3: if (halted && halt && !failed && cmd_strb == 4'hF &&
                         cmd_data == BIOS_BYTES &&
                         cmd_addr >= BIOS_BASE_ADDR && cmd_addr < MAX_BIOS_END &&
                         (cmd_addr[18:0] == 19'd0)) begin
                  bios_region <= cmd_addr[20:19];
                  configured  <= 1'b1;
                  clean       <= 1'b0;
               end else begin
                  configured <= 1'b0;
                  clean      <= 1'b0;
                  rsp_code   <= 8'd1;
               end
               // Mark staged memory clean before releasing core
               8'd4: if (halted && halt && !failed && configured) clean <= 1'b1;
                     else rsp_code <= 8'd1;
               // Start / resume PSX core (triggers savestates reset-only sequence)
               8'd5: if (halted && halt && !retired && !failed && clean && configured) halt <= 1'b0;
                     else rsp_code <= 8'd1;
               // Runtime control flags (must be halted)
               8'd6: if (halted && halt && !failed && cmd_strb == 4'hF &&
                         (!configured || cmd_data[2:1] == bios_region)) begin
                  cards       <= cmd_data[9:8];
                  has_cd      <= cmd_data[0];
                  bios_region <= cmd_data[2:1];
                  fastboot    <= cmd_data[3];
                  spu_on      <= cmd_data[4];
                  is_pal      <= cmd_data[5];
                  load_exe    <= cmd_data[6];
                  pad_ds1     <= cmd_data[7];
               end else rsp_code <= 8'd1;
               // Soft reset pulse while running
               8'd7: if (!halt && !failed) soft_reset_pulse <= 1'b1;
                     else rsp_code <= 8'd1;
               // Pad words (16=P1 buttons, 17=P1 DualShock analog, 18=P2 buttons, 19=reserved)
               8'd16, 8'd17, 8'd18, 8'd19: if (!failed && cmd_strb == 4'hF)
                  pads[cmd_opcode[1:0] * 32 +: 32] <= cmd_data;
               else
                  rsp_code <= 8'd1;
               // Extended fault / drain telemetry
               8'd32: rsp_data <= {16'd0, ram_drained, vram_drained, 2'd0, errors, vram_fcode, ram_fcode};
               8'd33: if (!halt && !failed) pause_req <= cmd_data[0];
                      else rsp_code <= 1;
               8'd40: rsp_data <= {cd_req, cd_ack, card_dirty, 10'd0, cd_lba[18:0]};
               8'd41: if (!halt && !failed && has_cd && cd_req && !cd_ack &&
                          cmd_addr == cd_lba && cmd_data == 2352) begin
                  cd_ack <= 1;
                  groups_left <= 294;
               end else rsp_code <= 1;
               8'd42: if (!halt && !failed && cd_ack && groups_left != 0 && cmd_strb == 15) begin
                  payload <= {cmd_data,cmd_addr};
                  halves <= 4;
                  groups_left <= groups_left - 1'b1;
               end else rsp_code <= 1;
               8'd43: if (halted && halt && !failed && cmd_strb == 15 && cmd_addr < 512) begin
                  toc_write <= 1;
                  toc_addr <= cmd_addr[8:0];
                  toc_data <= cmd_data;
               end else rsp_code <= 1;
               8'd48: rsp_data <= video_counts;
               8'd49: rsp_data <= video_size;
               8'd50: rsp_data <= video_health;
               8'd52: rsp_data <= captured_size; // last accepted capture, before rearm
               default: rsp_code <= 8'd2;
            endcase
         end
         if (failed) begin
            halt       <= 1'b1;
            clean      <= 1'b0;
            configured <= 1'b0;
         end
      end
   end
endmodule
