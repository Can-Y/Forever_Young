// Two independent status levels; source fault is sticky. Source idle is
// meaningful only when the owner has stopped issuing writes, and destination
// must also require the independently verified VDMA completion condition.
module sms_write_status_cdc(input wire clk,reset,idle_in,fault_in,output wire idle_out,fault_out);
 (* ASYNC_REG="TRUE" *) reg [1:0] idle_sync=0,fault_sync=0;
 always @(posedge clk)begin
  if(reset)begin idle_sync<=0;fault_sync<=0;end
  else begin idle_sync<={idle_sync[0],idle_in};fault_sync<={fault_sync[0],fault_in};end
 end
 assign idle_out=idle_sync[1];assign fault_out=fault_sync[1];
endmodule
