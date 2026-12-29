// Registered elasticity at the frame token boundary. An asynchronous FIFO
// reset or almost-full transition can no longer gate frame RAM reads.
module ws_output (
 input wire clk, reset, abort_req,
 input wire [25:0] din, input wire push, output wire ready,
 output wire [25:0] dout, output wire valid, input wire take
);
 reg [25:0] first, second;
 reg [1:0] count=0;
 assign ready=count!=2;
 assign valid=count!=0;
 assign dout=first;
 always @(posedge clk) begin
   if(reset || abort_req) count<=0;
   else case ({push && ready, take && valid})
     2'b01: begin first<=second;count<=count-1'b1;end
     2'b10: begin
       if(valid)second<=din;else first<=din;
       count<=count+1'b1;
     end
     2'b11: first<=din;
     default: ;
   endcase
 end
endmodule
