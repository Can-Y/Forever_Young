`timescale 1ns/1ps
// Experimental PS-side AXI-Lite register front end. All signals use clk.
// enabled gates new commands only; do not reset or isolate the mailbox while
// a command or response is pending. System-level reset must drain both domains.
module gba_full_mailbox_regs_flash(
 input wire clk,reset,enabled,
 input wire [7:0] s_awaddr,input wire s_awvalid,output wire s_awready,
 input wire [31:0] s_wdata,input wire [3:0] s_wstrb,input wire s_wvalid,output wire s_wready,
 output reg [1:0] s_bresp,output reg s_bvalid,input wire s_bready,
 input wire [7:0] s_araddr,input wire s_arvalid,output wire s_arready,
 output reg [31:0] s_rdata,output reg [1:0] s_rresp,output reg s_rvalid,input wire s_rready,
 output reg m_cmd_valid,input wire m_cmd_ready,output reg [7:0] m_cmd_opcode,
 output reg [31:0] m_cmd_addr,m_cmd_data,output reg [3:0] m_cmd_strb,
 input wire m_rsp_valid,output wire m_rsp_ready,input wire [15:0] m_rsp_seq,
 input wire [7:0] m_rsp_code,input wire [31:0] m_rsp_data,
 input wire m_busy,m_timeout,m_fault,output reg m_timeout_clear,
 input wire [31:0] hardware_status,input wire return_pending,output reg return_ack
);
 reg aw_full,w_full;reg [7:0] aw;reg [31:0] wd;reg [3:0] ws;
 reg [31:0] shadow_opcode,shadow_addr,shadow_data,shadow_strb;
 reg [31:0] submit_accepted,submit_rejected;
 reg done;reg [15:0] result_seq;reg [7:0] result_code;reg [31:0] result_data;
 assign s_awready=!reset && !aw_full && !s_bvalid;
 assign s_wready=!reset && !w_full && !s_bvalid;
 assign s_arready=!reset && !s_rvalid;
 assign m_rsp_ready=!reset && !done;
 function automatic [31:0] merge(input [31:0] old_value,input [31:0] new_value,input [3:0] be);
  integer i;begin for(i=0;i<4;i=i+1) merge[i*8+:8]=be[i]?new_value[i*8+:8]:old_value[i*8+:8];end
 endfunction
 always @(posedge clk) begin
  if(reset) begin
   aw_full<=0;w_full<=0;aw<=0;wd<=0;ws<=0;s_bresp<=0;s_bvalid<=0;s_rdata<=0;s_rresp<=0;s_rvalid<=0;
   shadow_opcode<=0;shadow_addr<=0;shadow_data<=0;shadow_strb<=0;submit_accepted<=0;submit_rejected<=0;m_cmd_valid<=0;
   m_cmd_opcode<=0;m_cmd_addr<=0;m_cmd_data<=0;m_cmd_strb<=0;done<=0;result_seq<=0;result_code<=0;result_data<=0;m_timeout_clear<=0;return_ack<=0;
  end else begin
   m_timeout_clear<=0;return_ack<=0;
   if(s_awvalid && s_awready) begin aw<=s_awaddr;aw_full<=1;end
   if(s_wvalid && s_wready) begin wd<=s_wdata;ws<=s_wstrb;w_full<=1;end
   if(s_bvalid && s_bready) s_bvalid<=0;
   if(aw_full && w_full && !s_bvalid) begin
    aw_full<=0;w_full<=0;s_bvalid<=1;s_bresp<=0;
    case(aw)
     8'h10: if(ws[0] && wd==1 && return_pending) return_ack<=1; else s_bresp<=2'b10;
     8'h20: shadow_opcode<=merge(shadow_opcode,wd,ws);
     8'h24: shadow_addr<=merge(shadow_addr,wd,ws);
     8'h28: shadow_data<=merge(shadow_data,wd,ws);
     8'h3c: shadow_strb<=merge(shadow_strb,wd,ws);
     8'h2c: if(!ws[0] || !wd[0] || (wd & 32'hfffffffe)!=0 ||
                !enabled || m_cmd_valid || m_busy || done || m_timeout || m_fault || !m_cmd_ready ||
                shadow_opcode[31:8]!=0 || shadow_strb[31:4]!=0) begin s_bresp<=2'b10;submit_rejected<=submit_rejected+1'b1;end
             else begin m_cmd_opcode<=shadow_opcode[7:0];m_cmd_addr<=shadow_addr;
                  m_cmd_data<=shadow_data;m_cmd_strb<=shadow_strb[3:0];m_cmd_valid<=1;submit_accepted<=submit_accepted+1'b1;end
     8'h30: if(ws[0] && wd==1 && done) done<=0;
             else if(ws[0] && wd==2 && !done && !m_busy && !m_cmd_valid && m_timeout && !m_fault) m_timeout_clear<=1;
             else s_bresp<=2'b10;
     default: s_bresp<=2'b10;
    endcase
   end
   if(m_cmd_valid && m_cmd_ready) m_cmd_valid<=0;
   if(m_rsp_valid && m_rsp_ready) begin done<=1;result_seq<=m_rsp_seq;result_code<=m_rsp_code;result_data<=m_rsp_data;end
   if(s_rvalid && s_rready) s_rvalid<=0;
   if(s_arvalid && s_arready) begin
    s_rvalid<=1;s_rresp<=0;
    case(s_araddr)
     8'h00:s_rdata<=32'h47424120; // GBA core identity
     8'h04:s_rdata<=32'h47420004; // candidate ABI revision
     8'h08:s_rdata<=hardware_status;
     8'h0c:s_rdata<={31'b0,return_pending};
     8'h20:s_rdata<=shadow_opcode; 8'h24:s_rdata<=shadow_addr;
     8'h28:s_rdata<=shadow_data; 8'h3c:s_rdata<=shadow_strb;
     8'h30:s_rdata<={result_seq,result_code,4'b0,m_fault,m_timeout,done,(m_busy||m_cmd_valid)};
     8'h34:s_rdata<=result_data;
     8'h50:s_rdata<=submit_accepted; 8'h54:s_rdata<=submit_rejected;
     default:begin s_rdata<=0;s_rresp<=2'b10;end
    endcase
   end
  end
 end
endmodule
