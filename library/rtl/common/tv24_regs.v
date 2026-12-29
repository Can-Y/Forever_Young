// 0x41240000 AXI-Lite window. Only 0x40..0x4f are consumed locally.
// Existing gauge/PCM accesses are forwarded exactly once, including FIFO POP.
module tv24_regs(
 input wire clk,resetn,
 input wire [8:0] s_awaddr,s_araddr, output wire [8:0] m_awaddr,m_araddr,
 input wire [31:0] s_wdata,m_rdata, output wire [31:0] m_wdata,s_rdata,
 input wire [3:0] s_wstrb,output wire [3:0] m_wstrb,
 input wire [1:0] m_bresp,m_rresp,output wire [1:0] s_bresp,s_rresp,
 input wire s_awvalid,s_wvalid,s_bready,s_arvalid,s_rready,
 output wire s_awready,s_wready,s_bvalid,s_arready,s_rvalid,
 output wire m_awvalid,m_wvalid,m_bready,m_arvalid,m_rready,
 input wire m_awready,m_wready,m_bvalid,m_arready,m_rvalid,
 output reg [49:0] snapshot,output reg commit
);
 localparam [31:0] MAGIC=32'h4f534431;
 reg [31:0] rates;
 reg [15:0] temp;
 reg [8:0] aw;
 reg [31:0] wd;
 reg [3:0] st;
 reg have_aw,have_w,pass_w,send_aw,send_w,local_b;
 reg [1:0] write_error;
 reg pass_r,local_r;
 reg [31:0] rd;
 reg [1:0] read_error;
 wire idle_w=!pass_w&&!local_b;
 assign s_awready=resetn&&idle_w&&!have_aw;
 assign s_wready=resetn&&idle_w&&!have_w;
 assign m_awvalid=send_aw;
 assign m_wvalid=send_w;
 assign m_awaddr=aw;
 assign m_wdata=wd;
 assign m_wstrb=st;
 assign m_bready=pass_w&&s_bready;
 assign s_bvalid=local_b||(pass_w&&m_bvalid);
 assign s_bresp=local_b?write_error:m_bresp;
 integer i;
 always @(posedge clk) begin
  if(!resetn)begin
   have_aw<=0;have_w<=0;pass_w<=0;send_aw<=0;send_w<=0;local_b<=0;
   aw<=0;wd<=0;st<=0;commit<=0;write_error<=0;
   rates<=32'haaaa_aaaa;temp<=16'haaaa;snapshot<={2'b00,48'haaaa_aaaa_aaaa};
  end else begin
   commit<=0;
   if(s_awvalid&&s_awready)begin aw<=s_awaddr;have_aw<=1;end
   if(s_wvalid&&s_wready)begin wd<=s_wdata;st<=s_wstrb;have_w<=1;end
   if(have_aw&&have_w)begin
    have_aw<=0;have_w<=0;
    if(aw[8:4]==5'h04)begin
     local_b<=1;write_error<=0;
     case(aw[3:0])
      4'h4: for(i=0;i<4;i=i+1)if(st[i])rates[8*i+:8]<=wd[8*i+:8];
      4'h8: begin
       if(st[0])temp[7:0]<=wd[7:0];
       if(st[1])temp[15:8]<=wd[15:8];
      end
      4'hc: if(st[0])begin snapshot<={wd[1:0],temp,rates};commit<=1;end
      default:write_error<=2'b10;
     endcase
    end else begin pass_w<=1;send_aw<=1;send_w<=1;end
   end
   if(m_awvalid&&m_awready)send_aw<=0;
   if(m_wvalid&&m_wready)send_w<=0;
   if(s_bvalid&&s_bready)begin local_b<=0;pass_w<=0;end
  end
 end
 wire local_addr=s_araddr[8:4]==5'h04;
 wire idle_r=resetn&&!pass_r&&!local_r;
 assign m_araddr=s_araddr;
 assign m_arvalid=idle_r&&!local_addr&&s_arvalid;
 assign s_arready=idle_r&&(local_addr||m_arready);
 assign s_rvalid=local_r||(pass_r&&m_rvalid);
 assign m_rready=pass_r&&s_rready;
 assign s_rdata=local_r?rd:m_rdata;
 assign s_rresp=local_r?read_error:m_rresp;
 always @(posedge clk)begin
  if(!resetn)begin pass_r<=0;local_r<=0;rd<=0;read_error<=0;end
  else if(s_arvalid&&s_arready)begin
   if(local_addr)begin
    local_r<=1;read_error<=0;
    case(s_araddr[3:0])
     4'h0:rd<=MAGIC;
     4'h4:rd<=rates;
     4'h8:rd<={16'b0,temp};
     4'hc:rd<={30'b0,snapshot[49:48]};
     default:begin rd<=0;read_error<=2'b10;end
    endcase
   end else pass_r<=1;
  end else if(s_rvalid&&s_rready)begin local_r<=0;pass_r<=0;end
 end
endmodule
