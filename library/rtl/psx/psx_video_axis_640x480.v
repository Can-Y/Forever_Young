`timescale 1ns/1ps
// PSX fields -> 640x480 RGB24. Each active source line owns a RAM bank
// until the final read of its final scaled output row. clkvid never stalls.
// A descriptor and its data are published together (no independent CDC bits).
module psx_video_axis_640x480 (
   input wire clkvid, clk1x, reset_vid, reset_1x, abort_req,
   input wire video_ce, hblank, vblank, odd_v,
   input wire [7:0] video_r, video_g, video_b,
   input wire [10:0] disp_w,
   input wire [9:0] disp_h,
   output wire [23:0] m_data,
   output reg m_valid, m_sof, m_eol,
   input wire m_ready,
   output wire [31:0] video_counts, video_size, video_health
);
   // Hold the completed line until the *next* active pixel or vblank, so
   // the last descriptor carries an unambiguous end-of-field marker.
   reg pending, in_line, dropping, primed;
   reg [3:0] bank;
   reg [9:0] width;
   reg [8:0] rows, previous_rows, field_rows;
   reg [15:0] field_id; reg [1:0] field_tag,last_tag; wire [1:0] tag;
   reg [7:0] overruns;
   wire full, near_full, wr_busy, rd_busy, empty;
   wire active = video_ce && !hblank && !vblank;
   wire begin_line = active && !in_line;
   // Sixteen banks, threshold ten. Leave space for the pending row,
   // FIFO flag latency and FWFT prefetch.
   // When stalled, mark the last intact row and discard through vblank.
   wire no_room = near_full || full || wr_busy;
   wire enqueue = !reset_vid && pending && (begin_line || vblank) && !wr_busy && !full;
   wire last_line = vblank || no_room;
   wire [3:0] write_bank = bank + {3'b0,!in_line};
   wire store = active && primed && !dropping && !reset_vid && !wr_busy &&
                (in_line ? width != 1023 : !no_room);
   wire [9:0] reported = disp_h>314 ? {1'b0,disp_h[9:1]} : disp_h;
   // The video generator latches its range during vertical sync. Do not
   // inherit the previous field's transient row count across mode changes.
   wire [8:0] field_h = (reported>=160 && reported<=314) ? reported[8:0] : previous_rows;
   always @(posedge clkvid) begin
      if(reset_vid) begin
         in_line<=0; pending<=0; dropping<=0; primed<=0;
         bank<=15; width<=0; rows<=0; field_rows<=240; previous_rows<=240;
         field_id<=0; overruns<=0; field_tag<=0;
      end else if(vblank) begin
         in_line<=0; pending<=0; dropping<=0; rows<=0;
         if(rows!=0) begin
            field_id<=field_id+1'b1;
            if(rows>=160 && rows<=314) begin
               previous_rows<=rows;
               primed<=1;
            end
         end
      end else if(hblank) begin
         in_line<=0;
      end else if(begin_line) begin
         in_line<=1; width<=1;
         if(rows!=511) rows<=rows+1'b1;
         if(rows==0) begin
            field_rows<=field_h; field_tag<={disp_w[10],odd_v};
         end
         if(primed && !dropping) begin
            if(no_room) begin
               pending<=0; dropping<=1; overruns<=overruns+1'b1;
            end else begin
               pending<=1; bank<=write_bank;
            end
         end
      end else if(active && width!=1023) width<=width+1'b1;
   end

   // Write-side prefix: sequence, queue overflow count, measured row number,
   // expected rows in this field, measured pixels, bank and end flag.
   wire [58:0] descriptor;
   wire [15:0] seq;
   wire [7:0] lost;
   wire [8:0] row_id, height;
   wire [9:0] pixels;
   wire [3:0] slot;
   wire final_row;
   assign {tag,seq,lost,row_id,height,pixels,slot,final_row}=descriptor;
   wire available=!empty && !rd_busy;
   wire pop;
   xpm_fifo_async #(
      .FIFO_MEMORY_TYPE("distributed"), .FIFO_WRITE_DEPTH(16),
      .WRITE_DATA_WIDTH(59), .READ_DATA_WIDTH(59), .READ_MODE("fwft"),
      .FIFO_READ_LATENCY(0), .CDC_SYNC_STAGES(2), .USE_ADV_FEATURES("0002"),
      .PROG_FULL_THRESH(10), .PROG_EMPTY_THRESH(10), .SIM_ASSERT_CHK(1)
   ) descriptors (
      .rst(reset_vid), .sleep(1'b0), .wr_clk(clkvid), .rd_clk(clk1x),
      .din({field_tag,field_id,overruns,rows,field_rows,width,bank,last_line}),
      .wr_en(enqueue), .full(full), .prog_full(near_full), .wr_rst_busy(wr_busy),
      .dout(descriptor), .empty(empty), .rd_en(pop), .rd_rst_busy(rd_busy),
      .injectsbiterr(1'b0), .injectdbiterr(1'b0)
   );

   // Nearest centre sampling: floor((out + 1/2) * in_size / out_size).
   // Fractional steps cover 256/320/368/512/640 and nonstandard active
   // ranges. 480i supplies one field at a time, expanded like 240p.
   reg [9:0] x, sx, phase_x;
   reg [8:0] y, phase_y;
   reg emitting, last_pixel;
   wire advance=!m_valid || m_ready;
   wire sof_line=(row_id==1);
   wire issue=available && advance && (emitting || sof_line) && !abort_req && !reset_1x;
   wire [10:0] tx={1'b0,(x==0 ? (pixels>>1) : phase_x)}+{1'b0,pixels};
   wire [9:0] ty={1'b0,(y==0 ? (height>>1) : phase_y)}+{1'b0,height};
   wire row_end=(x==639);
   wire frame_end=row_end && (y==479);
   wire release_line=row_end && (frame_end || (!final_row && ty>=480));
   assign pop=available && !reset_1x &&
              (abort_req || (!emitting && !sof_line) || (issue && release_line));

   // The synchronous BRAM output is the AXI data register. Freeze its
   // address enable, VALID, SOF and EOL together while the consumer stalls.
   xpm_memory_sdpram #(
      .ADDR_WIDTH_A(14), .ADDR_WIDTH_B(14), .AUTO_SLEEP_TIME(0),
      .BYTE_WRITE_WIDTH_A(24), .CLOCKING_MODE("independent_clock"),
      .ECC_MODE("no_ecc"), .MEMORY_INIT_FILE("none"), .MEMORY_INIT_PARAM("0"),
      .MEMORY_PRIMITIVE("block"), .MEMORY_SIZE(393216), .MESSAGE_CONTROL(0),
      .READ_DATA_WIDTH_B(24), .READ_LATENCY_B(1), .READ_RESET_VALUE_B("0"),
      .RST_MODE_B("SYNC"), .SIM_ASSERT_CHK(0), .USE_EMBEDDED_CONSTRAINT(0),
      .USE_MEM_INIT(0), .WAKEUP_TIME("disable_sleep"),
      .WRITE_DATA_WIDTH_A(24), .WRITE_MODE_B("read_first")
   ) u_linebuf (
      .clka(clkvid), .ena(store), .wea(store),
      .addra({write_bank,(in_line ? width : 10'd0)}), .dina({video_r,video_g,video_b}),
      .injectsbiterra(1'b0), .injectdbiterra(1'b0),
      .clkb(clk1x), .enb(issue), .rstb(1'b0), .regceb(1'b1),
      .addrb({slot,sx}), .doutb(m_data), .sleep(1'b0), .sbiterrb(), .dbiterrb()
   );

   reg [15:0] received, sent;
   reg [7:0] lost_seen, mismatches;
   reg [15:0] held;
   reg [9:0] last_width;
   reg [8:0] last_rows, last_height;
   assign video_counts={received,sent};
   assign video_size={last_tag,received[1:0],last_height,last_rows,last_width};
   assign video_health={lost_seen,mismatches,held};

   always @(posedge clk1x) begin
      if(reset_1x || abort_req) begin
         m_valid<=0; m_sof<=0; m_eol<=0; last_pixel<=0;
         x<=0; sx<=0; y<=0; phase_x<=0; phase_y<=0; emitting<=0;
         if(reset_1x) begin
            sent<=0; received<=0; lost_seen<=0; mismatches<=0; held<=0;
            last_tag<=0; last_width<=0; last_rows<=0; last_height<=0;
         end
      end else begin
         if(m_valid && !m_ready) held<=held+1'b1;
         if(m_valid && m_ready && last_pixel) sent<=sent+1'b1;
         if(advance) begin
            m_valid<=issue;
            m_sof<=issue && x==0 && y==0;
            m_eol<=issue && row_end;
            last_pixel<=issue && frame_end;
         end
         if(issue) begin
            emitting<=!frame_end;
            if(row_end) begin
               x<=0; sx<=0;
               y<=frame_end ? 0 : y+1'b1;
               phase_y<=ty>=480 ? ty-480 : ty;
               if(frame_end) begin
                  last_tag<=tag; received<=seq; lost_seen<=lost; last_width<=pixels;
                  last_rows<=row_id; last_height<=height;
                  if(!final_row || row_id!=height) mismatches<=mismatches+1'b1;
               end
            end else begin
               x<=x+1'b1;
               if(tx>=1280) begin phase_x<=tx-1280; sx<=sx+2'd2; end
               else if(tx>=640) begin phase_x<=tx-640; sx<=sx+1'b1; end
               else phase_x<=tx;
            end
         end
      end
   end
endmodule
