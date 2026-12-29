module test_reader;
reg clk=0,reset=1,stop=0;
always #5 clk=~clk;
reg [3:0] req=0;
reg [127:0] addr=0;
wire [3:0] done; wire [15:0] cpu_word;wire [7:0] m1,va,vb;
wire [31:0] araddr;wire arvalid,rready,fault,idle;
reg arready=0,rvalid=0;
reg [63:0] data=0;
reg [1:0] resp=0;
reg [15:0] change=0;
integer reads=0;
neo_machine_reader dut(.clk(clk),.reset(reset),.stop(stop),.req(req),.byte_addr(addr),.done(done),.cpu_word(cpu_word),
 .m1(m1),.va(va),.vb(vb),.sx_req(1'b0),.sx_addr(32'b0),.c_req(1'b0),.c_addr(32'b0),
 .idle(idle),.fault(fault),.araddr(araddr),.arvalid(arvalid),.arready(arready),.rdata(data),
 .rvalid(rvalid),.rlast(1'b1),.rresp(resp),.rready(rready));
function [15:0] val(input [31:0] a);
 val=(a[15:0]^a[31:16]^change);
endfunction
always @(negedge clk)begin
 arready<=!arready;
 if(arvalid && !arready)begin
  data<={val(araddr+6),val(araddr+4),val(araddr+2),val(araddr)};
  reads<=reads+1;
 end
 rvalid<=rready && !rvalid && $urandom_range(2)==0;
end
task fetch(input [31:0] a,input integer expect_reads);
 integer prev,lat;
 begin
  prev=reads;lat=0;addr[31:0]=a;req[0]=1;
  while(!done[0])begin
   @(negedge clk);lat=lat+1;
   if(fault || lat>4500)$fatal(1,"fault or timeout");
  end
  if(cpu_word!==val(a))$fatal(1,"wrong data %h %h at %h",cpu_word,val(a),a);
  if(expect_reads>=0 && reads-prev!=expect_reads)$fatal(1,"transaction count at %h",a);
  if(expect_reads==0 && lat!=2)$fatal(1,"hit latency %d",lat);
  repeat(3)begin @(negedge clk);if(!done[0]||cpu_word!==val(a))$fatal(1,"unstable ack");end
  req[0]=0;@(negedge clk);
 end
endtask
integer j;
initial begin
 repeat(3)@(negedge clk);reset=0;
 fetch(32'h38000000,1);fetch(32'h38000002,0);fetch(32'h38000004,0);fetch(32'h38000006,0);
 fetch(32'h38008004,1);fetch(32'h38000006,1);fetch(32'h48000006,1);
 req[3:1]=7;addr[127:32]={32'h40000007,32'h40000003,32'h40000000};
 fetch(32'h48000006,-1);wait(done[3:1]==7);@(negedge clk);
 if(m1!==0||va!==8'h40||vb!==8'h40)$fatal(1,"other clients");
 req=0;@(negedge clk);
 for(j=0;j<500;j=j+1)fetch($urandom & 32'hfffffffe,-1);
 fetch(32'h12340006,-1);reset=1;change=16'h8765;repeat(3)@(negedge clk);reset=0;
 fetch(32'h12340006,1);fetch(32'h12340000,0);
 addr[31:0]=32'h12340001;req=1;repeat(10)@(negedge clk);
 if(!fault||done[0])$fatal(1,"alignment");
 req=0;reset=1;repeat(3)@(negedge clk);reset=0;
 addr[31:0]=32'h12340000;req=1;resp=2;repeat(4200)@(negedge clk);
 if(!fault||done[0])$fatal(1,"AXI error");
 $display("PASS fills, four lanes, hits, alias, clients, 500 random reads, reset invalidation, alignment and AXI error");$finish;
end
initial #500000 $fatal(1,"timeout");
endmodule
