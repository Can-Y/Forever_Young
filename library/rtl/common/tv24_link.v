// Coalesce updates while pix_clk is unavailable. Replay after PLL relock.
// The XPM four-phase handshake holds all 50 bits stable until acknowledgement.
module tv24_link(
 input wire clk,resetn,pix_clk,pix_ok,commit,
 input wire [49:0] snapshot,
 output reg [49:0] pending=0,output wire clear
);
 wire ack,valid;
 wire [49:0] value;
 reg [49:0] hold=0;
 reg sending=0,dirty=1;
 // Replay even after a stopped pixel clock. No PLL status feeds AXI logic.
 reg [15:0] refresh=0;
 reg [3:0] startup=0;
 always @(posedge clk)begin
   if(!resetn)startup<=0;
   else if(!(&startup))startup<=startup+1'b1;
   refresh<=refresh+1'b1;
   if(sending&&ack)sending<=0;
   if(!sending&&!ack&&dirty&&resetn&&(&startup))begin
     hold<=snapshot;sending<=1;dirty<=0;
   end
   if(commit||!resetn||(&refresh))dirty<=1;
 end
 xpm_cdc_handshake #(.WIDTH(50),.DEST_SYNC_FF(3),.SRC_SYNC_FF(3),
   .DEST_EXT_HSK(0),.INIT_SYNC_FF(1),.SIM_ASSERT_CHK(1)) bundle
   (.src_clk(clk),.src_in(hold),.src_send(sending),.src_rcv(ack),
    .dest_clk(pix_clk),.dest_out(value),.dest_req(valid),.dest_ack(1'b0));
 wire bus_reset,loss;
 xpm_cdc_async_rst #(.DEST_SYNC_FF(3),.RST_ACTIVE_HIGH(1),.INIT_SYNC_FF(1)) pixel_reset
   (.src_arst(!resetn),.dest_clk(pix_clk),.dest_arst(bus_reset));
 xpm_cdc_async_rst #(.DEST_SYNC_FF(3),.RST_ACTIVE_HIGH(1),.INIT_SYNC_FF(1)) pll_reset
   (.src_arst(!pix_ok),.dest_clk(pix_clk),.dest_arst(loss));
 assign clear=bus_reset||loss;
 always @(posedge pix_clk)begin
  if(clear)pending<=0;
  else if(valid)pending<=value;
 end
endmodule
