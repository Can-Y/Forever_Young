`timescale 1ns/1ps
// Capture admission only. The PS must establish the image identity, DDR
// ownership and both VDMA states before writing the one-shot grant.
module ps_capture_owner(
 input wire clk,reset,grant,healthy,idle,request,arm,local_fault,
 input wire frozen,stopped,display_safe,core_idle,video_idle,control_idle,cart_drained,
 input wire cap_seen,cap_frame,cap_abort,cap_active,cap_fault,core_fault,platform_fault,ack_rejected,
 output wire blocked,output reg fault,output reg enabled,output wire admitted_arm
);
 reg consumed=0;
 reg closed;
 // Retire the one-shot only after the terminal drain. The closed latch
 // still rejects all arms and grants until a separate PS reset.
 wire retired=frozen&&stopped&&display_safe&&core_idle&&video_idle&&control_idle&&
              cart_drained&&healthy&&idle&&request&&enabled&&closed&&
              !(cap_seen||cap_frame||cap_abort||cap_active||cap_fault||arm)&&
              !(reset||fault||local_fault||core_fault||platform_fault||ack_rejected)&&!grant;
 always @(posedge clk)begin
  if(retired)consumed<=0;
  if(reset)begin enabled<=0;closed<=0;fault<=consumed;end
  else begin
   if(request)closed<=1;
   if(grant)begin
    if(consumed||closed||request||arm||!idle||!healthy||local_fault||fault)fault<=1;
    else begin consumed<=1;enabled<=1;end
   end
   if(enabled && (!healthy||local_fault))fault<=1;
   if((closed&&!request)||(arm&&(!enabled||request||closed)))fault<=1;
  end
 end
 assign blocked=reset||!enabled||fault||local_fault||!healthy;
 assign admitted_arm=arm&&!blocked&&!request&&!closed;
endmodule
