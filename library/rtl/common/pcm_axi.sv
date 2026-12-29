// TV11: preserve the version GPIO's read-only timestamp at offset zero.
// Every read response is held until accepted. POP consumes just one word.
// The game core never waits on Linux or the Ethernet listener.
module v9_pcm_axi #(parameter integer HZ=21477272, CORE=1, SHIFT=9)(
 input wire sample_clk, input wire [15:0] left,right,
 input wire [31:0] gpio_io_i,
 input wire s_axi_aclk,s_axi_aresetn,
 input wire [8:0] s_axi_awaddr,s_axi_araddr,
 input wire s_axi_awvalid,s_axi_wvalid,s_axi_bready,s_axi_arvalid,s_axi_rready,
 input wire [31:0] s_axi_wdata,input wire [3:0] s_axi_wstrb,
 output wire s_axi_arready,s_axi_awready,s_axi_wready,
 output reg s_axi_rvalid,s_axi_bvalid,output reg [31:0] s_axi_rdata,
 output wire [1:0] s_axi_rresp,s_axi_bresp
);
 wire reset;
 xpm_cdc_async_rst #(.DEST_SYNC_FF(3),.INIT_SYNC_FF(1),.RST_ACTIVE_HIGH(1)) reset_sync
  (.src_arst(!s_axi_aresetn),.dest_clk(sample_clk),.dest_arst(reset));
 reg [27:0] phase;
 reg signed [28:0] acc_l,acc_r;
 reg signed [15:0] lin,rin;
 reg [31:0] word;
 reg push;
 wire boundary=phase>=HZ-48000;
 wire signed [28:0] sum_l=acc_l+lin,sum_r=acc_r+rin;
 always @(posedge sample_clk)begin
   lin<=left;rin<=right;
   if(reset)begin phase<=0;acc_l<=0;acc_r<=0;push<=0;word<=0;end
   else begin
     phase<=boundary?phase-(HZ-48000):phase+48000;
     push<=boundary;
     if(boundary)begin
       word<={sum_r[SHIFT+:16],sum_l[SHIFT+:16]};
       acc_l<=0;acc_r<=0;
     end else begin acc_l<=sum_l;acc_r<=sum_r;end
   end
 end
 wire full,empty,wr_busy,rd_busy;
 wire [11:0] avail;
 wire [31:0] dout;
 reg [23:0] lost;
 wire [23:0] lost_ps;
 always @(posedge sample_clk)
    if(reset)lost<=0;else if(push && full && !wr_busy)lost<=lost+1'b1;
 xpm_cdc_gray #(.WIDTH(24),.DEST_SYNC_FF(3),.REG_OUTPUT(1)) drops
    (.src_clk(sample_clk),.src_in_bin(lost),.dest_clk(s_axi_aclk),.dest_out_bin(lost_ps));
 wire read=s_axi_arvalid && s_axi_arready;
 wire pop=read && s_axi_araddr==9'h18 && !rd_busy && !empty;
 xpm_fifo_async #(.FIFO_MEMORY_TYPE("block"),.FIFO_WRITE_DEPTH(2048),
   .READ_DATA_WIDTH(32),.WRITE_DATA_WIDTH(32),.READ_MODE("fwft"),.FIFO_READ_LATENCY(0),
   .WR_DATA_COUNT_WIDTH(12),.RD_DATA_COUNT_WIDTH(12),.CDC_SYNC_STAGES(3),
   .USE_ADV_FEATURES("0404")) fifo(
   .rst(reset),.wr_clk(sample_clk),.rd_clk(s_axi_aclk),.din(word),.dout(dout),
   .wr_en(push && !full && !wr_busy),.rd_en(pop),.full(full),.empty(empty),
   .rd_data_count(avail),.wr_rst_busy(wr_busy),.rd_rst_busy(rd_busy),
   .sleep(1'b0),.injectsbiterr(1'b0),.injectdbiterr(1'b0));
 assign s_axi_arready=s_axi_aresetn && !s_axi_rvalid;
 assign s_axi_rresp=0;
 assign s_axi_bresp=0;
 reg aw_seen,w_seen;
 assign s_axi_awready=s_axi_aresetn && !aw_seen && !s_axi_bvalid;
 assign s_axi_wready=s_axi_aresetn && !w_seen && !s_axi_bvalid;
 always @(posedge s_axi_aclk)begin
   if(!s_axi_aresetn)begin
     s_axi_rvalid<=0;s_axi_rdata<=0;s_axi_bvalid<=0;aw_seen<=0;w_seen<=0;
   end else begin
     if(s_axi_awready && s_axi_awvalid)aw_seen<=1;
     if(s_axi_wready && s_axi_wvalid)w_seen<=1;
     if(aw_seen && w_seen)begin aw_seen<=0;w_seen<=0;s_axi_bvalid<=1;end
     else if(s_axi_bready)s_axi_bvalid<=0;
     if(read)begin
       s_axi_rvalid<=1;
       case(s_axi_araddr)
         0:s_axi_rdata<=gpio_io_i;
         4:s_axi_rdata<=32'hffffffff;
         9'h10:s_axi_rdata<=32'h41553900 | CORE;
         9'h14:s_axi_rdata<=rd_busy || empty ? 0 : {20'd0,avail};
         9'h18:s_axi_rdata<=pop ? dout : 0;
         9'h1c:s_axi_rdata<={8'd0,lost_ps};
         default:s_axi_rdata<=0;
       endcase
     end else if(s_axi_rready)s_axi_rvalid<=0;
   end
 end
endmodule
