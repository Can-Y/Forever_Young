// Single-clock AXI-Lite loader. Configuration freezes on publication.
// The upstream clock converter must deliver all channels in the native domain.
module neo_machine_ctrl(
 input wire clk,reset,
 input wire [607:0] diagnostics,output reg stop,
 input wire [31:0] awaddr,input wire awvalid,output wire awready,
 input wire [31:0] wdata,input wire [3:0] wstrb,input wire wvalid,output wire wready,
 output reg [1:0] bresp,output reg bvalid,input wire bready,
 input wire [31:0] araddr,input wire arvalid,output wire arready,
 output reg [31:0] rdata,output reg [1:0] rresp,output reg rvalid,input wire rready,
 input wire published,fault,idle,input wire [31:0] frames,
 input wire [31:0] pcm,input wire sample_level,
 output reg [31:0] bios_base,p_base,m_base,va_base,vb_base,
 output reg [31:0] c_base,
 output reg [18:0] m_mask,output reg [24:0] va_mask,output reg [23:0] vb_mask,
 output reg start,load_begin,load_write,load_finish,
 output reg [16:0] load_index,output reg [15:0] load_data
);
 reg [7:0] offset;
 reg have_addr,loading;
 reg [16:0] count;
 reg [7:0] configured;
 // A read reserves one stereo pair when AR is accepted. RDATA then owns
 // the sample until RREADY. Drop new samples on overflow, never stall JT10.
 reg [31:0] samples[0:1023];
 reg [9:0] head,tail;
 reg [10:0] used;
 reg previous_sample;
 reg [31:0] dropped;
 wire pop=arvalid && arready && araddr[7:0]==8'h78 && used!=0;
 // JT10's multiplier and mixer delays clock through reset. Discard the
 // first 16 sample edges, including the machine's 512-chip-tick warmup.
 reg [4:0] primed;
 wire edge_pcm=start && !fault && sample_level && !previous_sample;
 always @(posedge clk)
  if(reset || !start)primed<=0;
  else if(edge_pcm && !primed[4])primed<=primed+1'b1;
 wire push=edge_pcm && primed[4];
 wire store_pcm=push && used<1024;
 always @(posedge clk)begin
  if(reset)begin head<=0;tail<=0;used<=0;previous_sample<=0;dropped<=0;end
  else begin
   previous_sample<=sample_level;
   if(store_pcm)begin samples[tail]<=pcm;tail<=tail+1'b1;end
   else if(push && !(&dropped))dropped<=dropped+1'b1;
   if(pop)head<=head+1'b1;
   if(store_pcm && !pop)used<=used+1'b1;
   if(pop && !store_pcm)used<=used-1'b1;
  end
 end
 assign awready=!reset && !have_addr && !bvalid;
 assign wready=!reset && have_addr && !bvalid;
 assign arready=!reset && !rvalid;
 always @(posedge clk)begin
  if(reset)begin
   stop<=0;start<=0;loading<=0;count<=0;load_begin<=0;load_write<=0;load_finish<=0;
   bvalid<=0;rvalid<=0;have_addr<=0;configured<=0;
   bios_base<=0;p_base<=0;m_base<=0;va_base<=0;vb_base<=0;c_base<=0;m_mask<=0;va_mask<=0;vb_mask<=0;
   bresp<=0;rresp<=0;rdata<=0;load_data<=0;load_index<=0;
  end else begin
   load_begin<=0;load_write<=0;load_finish<=0;
   if(bready)bvalid<=0;
   if(rready)rvalid<=0;
   if(awvalid && awready)begin have_addr<=1;offset<=awaddr[7:0];end
   if(wready && wvalid)begin
    have_addr<=0;bvalid<=1;bresp<=2'b10;
    if(offset==8'hc4 && start && wstrb==15 && wdata==32'h53544f50)begin
     stop<=1;bresp<=0;
    end else if(!start && !fault && wstrb==15)begin
     if(offset>=8'h40 && offset<=8'h5c && offset[1:0]==0 && !loading && !published)begin
      if((offset<8'h54 && wdata[2:0]==0) ||
         (offset>=8'h54 && (wdata & (wdata+1'b1))==0 &&
          ((offset==8'h54 && wdata>=32767 && wdata<=524287) ||
           (offset==8'h58 && wdata<=33554431) || (offset==8'h5c && wdata<=16777215))))begin
       configured[offset[4:2]]<=1;bresp<=0;
       case(offset[4:2])
        0:bios_base<=wdata;1:p_base<=wdata;2:m_base<=wdata;3:va_base<=wdata;4:vb_base<=wdata;
        5:m_mask<=wdata[18:0];6:va_mask<=wdata[24:0];7:vb_mask<=wdata[23:0];
       endcase
      end
     end else case(offset)
      // Optional 4 MiB sprite aperture. Zero keeps FIX-only diagnostics.
      8'h80:if(!loading && !published && (wdata[21:0]==0 || (wdata[31:3]==29'h6000000 && wdata[2:0]<=5)))begin c_base<=wdata;bresp<=0;end
      8'h60:if(wdata==1 && &configured && !loading && !published && idle)begin
       loading<=1;load_begin<=1;count<=0;bresp<=0;
      end else if(wdata==2 && loading && count==98304)begin
       load_finish<=1;loading<=0;bresp<=0;
      end else if(wdata==4 && published && !loading && idle)begin start<=1;bresp<=0;end
      8'h64:if(loading && count<98304 && !wdata[31:16])begin
       load_data<=wdata[15:0];load_index<=count;count<=count+1'b1;load_write<=1;bresp<=0;
      end
      default:bresp<=2'b10;
     endcase
    end
   end
   if(arvalid && arready)begin
    rvalid<=1;rresp<=0;
    case(araddr[7:0])
     0:rdata<=32'h4e454f02;
     8'h68:rdata<={27'd0,idle,fault,start,published,loading};
     8'h6c:rdata<={15'b0,count};
     8'h70:rdata<=frames;
     8'h74:rdata<={21'd0,used};
     8'h78:if(pop)rdata<=samples[head];else begin rdata<=0;rresp<=2'b10;end
     8'h7c:rdata<=dropped;
     8'hc4:rdata<={30'd0,stop && idle,stop};
     8'hc8:rdata<=diagnostics[543:512];
     8'hcc:rdata<=diagnostics[575:544];
     8'hd0:rdata<=diagnostics[607:576];
     8'h84:rdata<=diagnostics[0 +: 32];
     8'h88:rdata<=diagnostics[32 +: 32];
     8'h8c:rdata<=diagnostics[64 +: 32];
     8'h90:rdata<=diagnostics[96 +: 32];
     8'h94:rdata<=diagnostics[128 +: 32];
     8'h98:rdata<=diagnostics[160 +: 32];
     8'h9c:rdata<=diagnostics[192 +: 32];
     8'ha0:rdata<=diagnostics[224 +: 32];
     8'ha4:rdata<=diagnostics[256 +: 32];
     8'ha8:rdata<=diagnostics[288 +: 32];
     8'hac:rdata<=diagnostics[320 +: 32];
     8'hb0:rdata<=diagnostics[352 +: 32];
     8'hb4:rdata<=diagnostics[384 +: 32];
     8'hb8:rdata<=diagnostics[416 +: 32];
     8'hbc:rdata<=diagnostics[448 +: 32];
     8'hc0:rdata<=diagnostics[480 +: 32];
     default:begin rdata<=0;rresp<=2'b10;end
    endcase
   end
  end
 end
endmodule
