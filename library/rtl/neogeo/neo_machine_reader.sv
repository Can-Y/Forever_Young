// Single-clock AXI read master. Each client holds req until completion and
// releases it for at least one clock between reads. Data persists after ack.
// Reset is permitted only after AXI is drained or with the whole interconnect.
module neo_machine_reader(
 input wire clk,reset,stop,
 input wire sx_req,input wire [31:0] sx_addr,output reg [63:0] sx_data,output reg sx_done,
 input wire c_req,input wire [31:0] c_addr,output reg [63:0] c_data,output reg c_done,
 input wire [3:0] req,input wire [127:0] byte_addr,
 output reg [3:0] done,output reg [15:0] cpu_word,output reg [7:0] m1,va,vb,
 output wire idle,output reg fault,
 output wire [3:0] errors, output wire [2:0] client, output wire [31:0] error_addr,
 output reg [31:0] araddr,output reg arvalid,input wire arready,
 input wire [63:0] rdata,input wire rvalid,rlast,input wire [1:0] rresp,output reg rready
);
 reg [1:0] cursor,owner;reg [2:0] lane;
 reg c_owner,sx_owner;
 wire want_sx=(sx_req===1'b1) && !sx_done;
 wire held=sx_owner ? sx_req : c_owner ? c_req : req[owner];
 // Read-only 68K line store. req[0] and its physical byte address stay
 // stable through done[0]. Soft bank switches therefore need no invalidation.
 // The controller requires reset between cartridge publications. Sweep all
 // valid bits after reset, hold off program requests until sweep completion.
 (* ram_style="block" *) reg [81:0] lines[0:4095];
 reg [81:0] line;
 reg [12:0] sweep;
 reg lookup;
 wire [31:0] pc_addr=byte_addr[31:0];
 wire [11:0] index68=pc_addr[14:3];
 wire match68=line[81:64]=={1'b1,pc_addr[31:15]};
 wire query68=lookup && req[0] && !done[0];
 wire hit68=query68 && !pc_addr[0] && match68;
 wire fill68=rready && rvalid && rlast && !fault && rresp==0 && held &&
             !sx_owner && !c_owner && owner==0;
 wire [11:0] put_index=sweep[12] ? araddr[14:3] : sweep[11:0];
 wire [81:0] put_value=sweep[12] ? {1'b1,araddr[31:15],rdata} : 82'b0;
 always @(posedge clk)begin
  if(reset)begin sweep<=0;lookup<=0;end
  else begin
   if(!sweep[12])sweep<=sweep+1'b1;
   lookup<=sweep[12] && req[0];
  end
  line<=lines[index68];
  if(!sweep[12] || fill68)lines[put_index]<=put_value;
 end
 wire [3:0] pending={req[3:1] & ~done[3:1],query68 && !hit68};
 wire [31:0] selected=byte_addr[cursor*32 +: 32];
 wire [63:0] shifted=rdata >> {lane,3'b000};
 wire misaligned=idle && !stop && !fault && !(c_req && !c_done) &&
                 cursor==0 && pending[0] && selected[0];
 assign errors={rready && rvalid && !rlast,rready && rvalid && rresp!=0,!idle && !held,misaligned};
 assign client=sx_owner ? 3'd5 : misaligned ? 3'd0 : c_owner ? 3'd4 : {1'b0,owner};
 assign error_addr=misaligned ? selected : araddr;
 assign idle=!arvalid && !rready;
 always @(posedge clk)begin
  if(reset)begin
   cursor<=0;owner<=0;lane<=0;arvalid<=0;araddr<=0;rready<=0;
   sx_owner<=0;sx_done<=0;sx_data<=0;c_owner<=0;c_data<=0;c_done<=0;
   fault<=0;done<=0;cpu_word<=0;m1<=0;va<=8'h80;vb<=8'h80;
  end else begin
   done<=done & req;
   if(hit68 && !stop && !fault)begin
    cpu_word<=line[pc_addr[2:1]*16 +: 16];
    done[0]<=1;
   end
   sx_done<=sx_done && sx_req;
   c_done<=c_done && c_req;
   if(idle && !stop && !fault)begin
    // Only arbitrate at transaction boundaries. Keep the selected
    // address stable during AR backpressure and drain through RLAST.
    sx_owner<=want_sx;
    c_owner<=!want_sx && c_req && !c_done;
    if(want_sx)begin araddr<=sx_addr;arvalid<=1;end
    else if(c_req && !c_done)begin
     araddr<=c_addr;arvalid<=1;
    end else cursor<=cursor+1'b1;
    if(!want_sx && !(c_req && !c_done) && pending[cursor])begin
     if(cursor==0 && selected[0])fault<=1;
     else begin
      owner<=cursor;lane<=selected[2:0];araddr<={selected[31:3],3'b0};arvalid<=1;
     end
    end
   end
   if(arvalid && arready)begin arvalid<=0;rready<=1;end
   if(!idle && !held)fault<=1;
   if(rready && rvalid)begin
    if(rlast)rready<=0;
    if(!rlast || rresp!=0 || !held)fault<=1;
    else if(!fault && sx_owner)begin sx_data<=rdata;sx_done<=1;end
    else if(!fault && c_owner)begin c_done<=1;c_data<=rdata;end
    else if(!fault)begin
     done[owner]<=1;
     case(owner)
      0:cpu_word<=shifted[15:0];
      1:m1<=shifted[7:0];
      2:va<=shifted[7:0];
      3:vb<=shifted[7:0];
     endcase
    end
   end
  end
 end
endmodule
