// Native clock, cartridge configuration. Bases are byte addresses. The host
// holds them and masks stable from publication through drain. Program words
// are little-endian on AXI. V masks of zero select absent sample ROMs.
module neo_machine_ddr(
 input wire clk,reset,images_valid,input wire [31:0] buttons32,input wire [7:0] button_control,
 input wire [31:0] bios_base,p_base,m_base,va_base,vb_base,
 input wire [31:0] c_base,
 input wire [18:0] m_mask,input wire [24:0] va_mask,input wire [23:0] vb_mask,
 input wire load_begin,load_write,load_finish,load_verified,
 input wire [16:0] load_index,input wire [15:0] load_data,
 input wire stop,output wire [607:0] diagnostics,
 output wire fix_ready,output wire fault,idle,
 output wire published,output wire [15:0] pad_status,output wire [15:0] cpu_status,output wire memory_fault,
 output wire [23:0] axis_data,output wire axis_valid,axis_sof,axis_last,input wire axis_ready,output wire video_fault,
 output wire [23:0] rgb,output wire pixel_en,hs,vs,hblank,vblank,
 output wire signed [15:0] left,right,output wire sample_level,
 output wire [7:0] sound_reply,output wire reply_valid,
 output wire [31:0] araddr,output wire arvalid,input wire arready,
 input wire [63:0] rdata,input wire rvalid,rlast,input wire [1:0] rresp,output wire rready
);
 wire [23:0] addr,vb;wire [18:0] ma;wire [24:0] va;
 wire rd,mrd,bios,va_n,vb_n,rf,mf;
 wire [15:0] word68;wire [7:0] bytez,da,db;wire [3:0] done;
 wire [31:0] pa=(bios ? bios_base : p_base)+{8'b0,addr};
 wire [31:0] pm=m_base+{13'b0,ma&m_mask};
 reg [24:0] va_q;reg [23:0] vb_q;
 wire [31:0] aa=va_base+{7'b0,va_q&va_mask};
 wire [31:0] ab=vb_base+{8'b0,vb_q&vb_mask};
 wire [15:0] lo_addr,fix_addr;wire [7:0] lo_data;
 wire fix_begin,fix_write,fix_finish,load_fault;
 neo_machine_assets assets(.clk(clk),.reset(reset),.begin_load(load_begin),.write(load_write),.finish(load_finish),
  .verified(load_verified),.index(load_index),.data(load_data),.lo_addr(lo_addr),.lo_data(lo_data),
  .fix_begin(fix_begin),.fix_write(fix_write),.fix_finish(fix_finish),.fix_addr(fix_addr),
  .fix_ready(fix_ready),.published(published),.fault(load_fault));
 // JT10 OE can be a one-clock pulse, independent of the AXI response.
 // Capture each falling edge and retain the request through retirement.
 reg ra,rb,old_a,old_b;
 always @(posedge clk)begin
  if(reset || !images_valid || !published)begin
   ra<=0;rb<=0;old_a<=1;old_b<=1;va_q<=0;vb_q<=0;
  end else begin
   old_a<=va_n;old_b<=vb_n;
   if(done[2])ra<=0;
   else if(!ra && old_a && !va_n && |va_mask)begin ra<=1;va_q<=va;end
   if(done[3])rb<=0;
   else if(!rb && old_b && !vb_n && |vb_mask)begin rb<=1;vb_q<=vb;end
  end
 end
 wire c_fetch,c_done,c_load;
 wire [22:0] c_row;
 wire [63:0] c_data;
 // The large profile has its own aligned 64 MiB reservation.
 wire kof98=c_base[31:3]==29'h6000000;
 wire [2:0] cart=kof98 ? c_base[2:0] : 0;
 // 512 KiB CMC50 FIX in reserved DDR, 2048 eight-byte lines. A miss
 // freezes only the game domain until the matching word is available.
 wire [17:0] sx;
 wire sx_enabled=(cart==2 || cart==5) && images_valid && published;
 wire sx_done;
 wire [63:0] sx_fill;
 reg [17:0] sx_q;
 reg [69:0] sx_mem[0:2047],sx_line;
 initial for(integer j=0;j<2048;j=j+1)sx_mem[j]=0;
 reg sx_live;
 wire waiting;
 wire sx_miss=sx_live && sx_line[69:64]!={1'b1,sx_q[17:13]};
 wire [15:0] sx_word=sx_line[sx_q[1:0]*16 +: 16];
 always @(posedge clk)begin
  if(reset)sx_live<=0;
  else if(sx_miss)begin
   if(sx_done)begin
    sx_mem[sx_q[12:2]]<={1'b1,sx_q[17:13],sx_fill};
    sx_line<={1'b1,sx_q[17:13],sx_fill};
   end
  end else if(!stop && !waiting)begin
   sx_q<=sx;sx_live<=sx_enabled;
   sx_line<=sx_mem[sx[12:2]];
  end
 end
 wire [31:0] row_address=kof98 ? {c_base[31:26],c_row,3'b000} :
                                {c_base[31:22],c_row[18:0],3'b000};
 reg c_req,c_overrun;
 reg [31:0] c_addr;
 // Only the game clock waits. The reader, AXI, scaler and control port
 // continue to run. A completed C row remains stable until another reply.
 wire [3:0] errors;
 wire [2:0] client;
 wire [31:0] error_addr;
 wire launch=!sx_miss && !stop && c_fetch && |c_base && published && images_valid && !fault;
 assign waiting=c_load && c_req && !c_done;
 wire overlap=launch && (c_req || c_done);
 reg [15:0] age,peak,last_age,first_age;
 reg [31:0] requests,returns,late,stalls,first_row,first_error,first_detail;
 reg [31:0] cpu_reads,cart_reads,other_reads;
 reg [7:0] causes;
 reg waited;
 wire [7:0] events={video_fault,mf || load_fault,overlap,!stop && c_req && !c_done && &age,errors};
 wire game_clk;
 wire advance=reset || (!stop && !waiting && !sx_miss);
`ifdef SYNTHESIS
 // The link script connects the buffer input directly to the same PLL
 // as the always-running clk BUFG, avoiding cascaded clock buffers.
 BUFGCE game_clock_buffer(.I(clk),.CE(advance),.O(game_clk));
`else
 reg pass_clock=1;
 always @(negedge clk)pass_clock<=advance;
 assign game_clk=clk && pass_clock;
`endif
 always @(posedge clk)begin
  if(reset)begin
   c_req<=0;c_addr<=0;c_overrun<=0;age<=0;peak<=0;last_age<=0;
   first_age<=0;requests<=0;returns<=0;late<=0;stalls<=0;first_row<=0;
   first_error<=0;first_detail<=0;causes<=0;waited<=0;
   cpu_reads<=0;cart_reads<=0;other_reads<=0;
  end else begin
   if(rready && rvalid && rlast)begin
    if(client==0)begin
     cpu_reads<=cpu_reads+1;
     if(araddr>=p_base && araddr<p_base+(kof98 ? 32'h500000 : 32'h100000))cart_reads<=cart_reads+1;
    end else if(client!=4)other_reads<=other_reads+1;
   end
   causes<=causes|events;
   if(!(|causes) && |events)begin
    first_error<=|errors ? error_addr : c_addr;
    first_detail<={age,2'b0,client,rresp,rlast,events};
   end
   if(overlap || events[4])c_overrun<=1;
   if(launch && !c_req && !c_done)begin
    c_req<=1;c_addr<=row_address;
    requests<=requests+1;age<=1;waited<=0;
   end
   if(c_req && !c_done && !(&age))age<=age+1'b1;
   if(c_req && c_done)begin
    c_req<=0;returns<=returns+1;last_age<=age;
    if(age>peak)peak<=age;
   end
   if(stop)c_req<=0;
   if(!stop && waiting)begin
    stalls<=stalls+1;
    if(!waited)begin
     waited<=1;late<=late+1;
     if(late==0)begin first_row<=c_addr;first_age<=age;end
    end
   end
  end
 end
 // AXI-Lite 0x84..0xc0, least significant word first.
 wire [31:0] hits,misses,prefetches;
 assign diagnostics={prefetches,misses,hits,{8'b0,addr},other_reads,cart_reads,cpu_reads,
                     {first_age,age},first_row,{peak,last_age},stalls,late,returns,requests,
                     first_detail,first_error,{24'b0,causes},c_addr,32'h4e440104};
 assign fault=rf || mf || load_fault || video_fault || c_overrun;
 reg pixel_q,hb_q,vblank_q;
 always @(posedge clk)begin
  pixel_q<=pixel_en && advance;
  if(pixel_en)begin hb_q<=hblank;vblank_q<=vblank;end
 end
 neo_native_axis scaler(.clk(clk),.reset(reset || !published || !images_valid),.ce(pixel_q),
  .hblank(hb_q),.vblank(vblank_q),.rgb(rgb),.data(axis_data),.valid(axis_valid),
  .sof(axis_sof),.last(axis_last),.ready(axis_ready),.fault(video_fault));
 wire mem_req,mem_done;
 wire [31:0] mem_addr;
 wire [63:0] mem_data;
 neo_c_cache rows(.clk(clk),.reset(reset),.stop(stop || fault),
  .launch(launch),.addr(row_address),.data(c_data),.done(c_done),
  .mem_req(mem_req),.mem_addr(mem_addr),.mem_done(mem_done),.mem_data(mem_data),
  .hits(hits),.misses(misses),.prefetches(prefetches));
 neo_machine_reader reader(.clk(clk),.reset(reset),.stop(stop || !images_valid || mf || c_overrun),.req({rb,ra,mrd,rd}),
  .errors(errors),.client(client),.error_addr(error_addr),
  .sx_req(sx_miss),.sx_addr({13'h134,sx_q[17:2],3'b0}),.sx_done(sx_done),.sx_data(sx_fill),
  .c_req(mem_req),.c_addr(mem_addr),.c_data(mem_data),.c_done(mem_done),
  .byte_addr({ab,aa,pm,pa}),.done(done),.cpu_word(word68),.m1(bytez),.va(da),.vb(db),.idle(idle),.fault(rf),
  .araddr(araddr),.arvalid(arvalid),.arready(arready),.rdata(rdata),.rvalid(rvalid),.rlast(rlast),.rresp(rresp),.rready(rready));
 wire [15:0] joystick,joystick2;
 assign pad_status=joystick;
 assign cpu_status=addr[15:0];
 assign memory_fault=rf || c_overrun;
 neogeo_usb_abi32 pad(.clk(clk),.reset(reset),.buttons(buttons32),.control(button_control),.joystick(joystick));
 neogeo_usb_abi32 pad2(.clk(clk),.reset(reset),.buttons({16'd0,buttons32[31:16]}),.control(button_control),.joystick(joystick2));
 neo_machine core(.joystick2(joystick2),.clk(game_clk),.reset(reset),.joystick(joystick),.images_valid(images_valid && published && !rf),
  .cart(cart),.sx(sx),.sx_data(sx_word),.kof98(kof98),.c_enable(|c_base),.c_fetch(c_fetch),.c_row(c_row),.c_load(c_load),
  .c_data((c_req && !c_done) || c_overrun ? 64'd0 : c_data),
  .fix_begin(fix_begin),.fix_write(fix_write),.fix_finish(fix_finish),.fix_verified(load_verified),
  .fix_addr(fix_addr),.fix_data(load_data),.fix_ready(fix_ready),.fault(mf),
  .rom_read(rd),.bios(bios),.rom_addr(addr),.rom_data(word68),.rom_ready(done[0]),.lo_addr(lo_addr),.lo_data(lo_data),
  .m1_addr(ma),.m1_data(bytez),.m1_read(mrd),.m1_ready(done[1]),
  .va(va),.vb(vb),.va_n(va_n),.vb_n(vb_n),.va_data(|va_mask ? da : 8'h80),.vb_data(|vb_mask ? db : 8'h80),
  .v_ready((!ra || done[2]) && (!rb || done[3])),.rgb(rgb),.pixel_en(pixel_en),.hs(hs),.vs(vs),
  .hblank(hblank),.vblank(vblank),.left(left),.right(right),.sample_level(sample_level),
  .sound_reply(sound_reply),.reply_valid(reply_valid));
endmodule


// Immutable 4 or 64 MiB aperture per PL load. Synchronous read and independent
// fill port. A speculative miss never blocks a demand cache lookup.
module neo_c_cache(
 input wire clk,reset,stop,launch,input wire [31:0] addr,
 output reg [63:0] data,output reg done,
 output reg mem_req,output reg [31:0] mem_addr,
 input wire mem_done,input wire [63:0] mem_data,
 output reg [31:0] hits,misses,prefetches
);
 function automatic [12:0] slot(input [31:0] a);
  slot=a[15:3] ^ {a[25:16],a[25:23]};
 endfunction
 (* ram_style="block" *) reg [74:0] ram[0:8191];
 reg [74:0] line;
 reg [13:0] sweep;
 reg [31:0] demand,predicted;
 reg lookup,predict,probe,pending,speculative,bypass,collision;
 wire fill=mem_req && mem_done;
 wire [31:0] key=launch ? addr : predicted;
 wire [31:0] checked=lookup ? demand : predicted;
 wire hit=bypass || (!collision && line[74:64]=={1'b1,checked[25:16]});
 // The asset loader always takes at least 98304 clocks before launch.
 wire [12:0] write_index=sweep[13] ? slot(mem_addr) : sweep[12:0];
 wire [74:0] write_line=sweep[13] ? {1'b1,mem_addr[25:16],mem_data} : 75'b0;
 wire [12:0] read_index=slot(key);
 always @(posedge clk)begin
  if(!sweep[13] || fill)ram[write_index]<=write_line;
  line<=ram[read_index];
 end
 always @(posedge clk)begin
  if(reset)begin
   sweep<=0;lookup<=0;predict<=0;probe<=0;pending<=0;speculative<=0;
   mem_req<=0;mem_addr<=0;done<=0;data<=0;hits<=0;misses<=0;prefetches<=0;
   demand<=0;predicted<=0;bypass<=0;
  end else begin
   if(!sweep[13])sweep<=sweep+1'b1;
   collision<=fill && slot(key)==slot(mem_addr);
   bypass<=fill && key==mem_addr;
   done<=0;lookup<=launch;probe<=0;
   if(fill)begin
    mem_req<=0;
    if(speculative)prefetches<=prefetches+1;
   end
   if(launch)begin demand<=addr;predict<=0;end
   if(lookup)begin
    predicted<=demand+32'd8;
    predict<=demand[6:3]!=15;
    if(hit)begin
     data<=bypass ? mem_data : line[63:0];done<=1;hits<=hits+1;
    end else begin
     misses<=misses+1;
     pending<=1;
    end
   end
   if(fill && (pending || (lookup && !hit)) && mem_addr==demand)begin
    data<=mem_data;done<=1;pending<=0;
   end
   if(!stop && !mem_req && !mem_done && !launch)begin
    if(pending || (lookup && !hit))begin
     mem_req<=1;mem_addr<=demand;speculative<=0;
    end else if(predict)begin predict<=0;probe<=1;end
    else if(probe && !hit)begin
     mem_req<=1;mem_addr<=predicted;speculative<=1;
    end
   end
  end
 end
endmodule
